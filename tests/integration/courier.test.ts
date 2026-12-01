import { jsonRequest, resetCookies } from "../helpers/request-context";
import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { prisma } from "@/lib/db";
import { createOrder } from "@/lib/services/orders";
import {
  _resetCenturyTokenCache,
  centuryConfig,
  getCenturyToken,
  parseAddConsignmentReply,
  parseConsignmentStatus,
} from "@/lib/courier/century";
import { bookCenturyShipment, linkCenturyConsignment, publicCourierInfo, trackCenturyShipment } from "@/lib/services/courier";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { resetRateLimit } from "@/lib/rate-limit";
import * as cartItems from "@/app/api/cart/items/route";
import * as checkoutRoute from "@/app/api/checkout/route";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";
import * as courierBookRoute from "@/app/api/admin/orders/[id]/courier/route";
import * as courierTrackRoute from "@/app/api/admin/orders/[id]/courier/track/route";
import * as confirmRoute from "@/app/api/admin/orders/[id]/confirm/route";

const BASE = "https://century.invalid/api";
const actor = { id: null, name: "Test admin" };
const input = { weightKg: 1.2, pieces: 1, materialCost: 0, isDomestic: true, city: "Dubai", specialInstruction: "Call before delivery" };

type Call = { url: string; init: RequestInit };
let calls: Call[] = [];
let nextConsignment = 75_000_000 + Math.floor(Math.random() * 999_999);

const json = (b: unknown, status = 200) => new Response(JSON.stringify(b), { status, headers: { "content-type": "application/json" } });
const loginOk = () => json({ token: { access_token: "TOKEN-A", Error: null } });
const statusBody = (num: string, ref: string, status = "Booking") => ({
  ConsignmnentDetails: { consignmentnumber: num, bookingdate: "29-11-2026", bookingtime: "10:00", OriginDepot: "DUBAI", DestinationDepot: "DUBAI", ConsignmentStatus: status, ConsignmentStatusRemark: null, bookingnumber: ref, totalweight: 1.2 },
  StatusList: [{ statusdate: "29-11-2026", statustime: " 10:00AM", consignmentstatus: status, consignmentremark: "", depotname: "DUBAI" }],
});

/** Installs a fake Century API. `handlers.add` decides the AddConsignment reply. */
function fakeCentury(handlers: { add?: (body: Record<string, unknown>) => Response | Promise<Response>; status?: (num: string) => Response } = {}) {
  vi.stubGlobal("fetch", vi.fn(async (url: string, init: RequestInit = {}) => {
    calls.push({ url, init });
    if (url.endsWith("/Login/Login")) return loginOk();
    if (url.includes("/AddConsignmentAPI")) {
      const body = JSON.parse(String(init.body));
      return handlers.add ? handlers.add(body) : json(`true, ${++nextConsignment}`);
    }
    if (url.includes("/getconsignmentstatus")) {
      const num = new URL(url).searchParams.get("ConsignmentNumber")!;
      return handlers.status ? handlers.status(num) : json(statusBody(num, "?"));
    }
    return new Response("not found", { status: 404 });
  }));
}

async function confirmedOrder(over: Record<string, unknown> = {}) {
  const p = await makeProduct({ price: 10000, stock: 20 });
  const o = await createOrder({ input: checkoutInput(over), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "CONFIRMED" } });
  return o;
}

beforeAll(async () => {
  await baseSeed();
});
beforeEach(() => {
  calls = [];
  _resetCenturyTokenCache();
});
afterEach(() => {
  vi.unstubAllGlobals();
});

describe("Century Express response parsing", () => {
  it("extracts the consignment number from the documented reply", () => {
    expect(parseAddConsignmentReply("true, 75337954")).toEqual({ ok: true, consignmentNumber: "75337954" });
    expect(parseAddConsignmentReply('"true, 75337954"')).toEqual({ ok: true, consignmentNumber: "75337954" });
    expect(parseAddConsignmentReply("false, Invalid City")).toEqual({ ok: false, message: "Invalid City" });
    expect(parseAddConsignmentReply("<html>error</html>").ok).toBe(false);
  });

  it("reads the (misspelled) ConsignmnentDetails status payload and tolerates missing fields", () => {
    const t = parseConsignmentStatus(statusBody("123", "MT-1"), "123")!;
    expect(t).toMatchObject({ consignmentNumber: "123", status: "Booking", originDepot: "DUBAI", bookingNumber: "MT-1" });
    expect(t.events[0].status).toBe("Booking");
    expect(parseConsignmentStatus({ ConsignmnentDetails: { consignmentnumber: "9" } }, "9")).toMatchObject({ status: null, events: [] });
    expect(parseConsignmentStatus({}, "9")).toBeNull();
  });
});

describe("Century Express configuration and token", () => {
  it("never enables live mode without explicit confirmation", () => {
    const prev = process.env.CENTURY_API_ENV;
    process.env.CENTURY_API_ENV = "live";
    process.env.CENTURY_LIVE_USERNAME = "x";
    process.env.CENTURY_LIVE_PASSWORD = "y";
    try {
      const c = centuryConfig();
      expect(c.ok).toBe(false);
    } finally {
      process.env.CENTURY_API_ENV = prev;
    }
  });

  it("logs in once and caches the token for concurrent callers", async () => {
    fakeCentury();
    const tokens = await Promise.all([getCenturyToken(), getCenturyToken(), getCenturyToken()]);
    expect(new Set(tokens)).toEqual(new Set(["TOKEN-A"]));
    expect(calls.filter((c) => c.url.endsWith("/Login/Login"))).toHaveLength(1);
    const body = JSON.parse(String(calls[0].init.body));
    expect(body).toEqual({ username: "test-user", password: "test-pass" });
  });

  it("reports an invalid login without leaking credentials", async () => {
    vi.stubGlobal("fetch", vi.fn(async () => json({ token: { access_token: "", Error: "INVALID LOGIN" } })));
    const err = await getCenturyToken().catch((e) => e);
    expect(err.code).toBe("AUTH_FAILED");
    expect(err.message).toContain("INVALID LOGIN");
    expect(err.message).not.toContain("test-pass");
  });
});

describe("booking a Century shipment", () => {
  it("maps real order data, saves the consignment number and exposes only safe data to customers", async () => {
    const o = await confirmedOrder({ fullName: "Aisha Khan", phone: "+971 50 123 4567", landmark: "Near park", deliveryInstructions: "Call first" });
    fakeCentury();
    const s = await bookCenturyShipment(o.id, input, actor);
    expect(s.bookingStatus).toBe("BOOKED");
    expect(s.consignmentNumber).toBe(String(nextConsignment));
    expect(s.courier).toBe("Century Express");
    expect(s.providerEnv).toBe("uat");

    const add = calls.find((c) => c.url.includes("/AddConsignmentAPI"))!;
    expect(add.url).toBe(`${BASE}/OperationAPI/AddConsignmentAPI`);
    expect((add.init.headers as Record<string, string>).Authorization).toBe("Bearer TOKEN-A");
    expect(JSON.parse(String(add.init.body))).toEqual({
      BookingRefNo: o.orderNumber,
      ContactName: "Aisha Khan",
      ContactNumber: "971501234567",
      Address: "Building 2, Street 1, Al Barsha, Dubai, Landmark: Near park",
      City: "Dubai",
      Weight: 1.2,
      Isdomestic: true,
      Pieces: 1,
      MaterialCost: 0,
      SplInstruction: "Call before delivery",
      Country: "UNITED ARAB EMIRATES",
    });

    const pub = publicCourierInfo(s);
    expect(pub).toEqual({ provider: "Century Express", consignmentNumber: s.consignmentNumber, status: null, updatedAt: null });
    expect(JSON.stringify(pub)).not.toMatch(/TOKEN|payload|test-pass/);
  });

  it("refuses a second booking for the same order", async () => {
    const o = await confirmedOrder();
    fakeCentury();
    await bookCenturyShipment(o.id, input, actor);
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ code: "ALREADY_BOOKED" });
    expect(calls.filter((c) => c.url.includes("/AddConsignmentAPI"))).toHaveLength(1);
  });

  it("creates only one consignment under simultaneous requests", async () => {
    const o = await confirmedOrder();
    fakeCentury({ add: async () => { await new Promise((r) => setTimeout(r, 150)); return json(`true, ${++nextConsignment}`); } });
    const results = await Promise.allSettled([1, 2, 3, 4].map(() => bookCenturyShipment(o.id, input, actor)));
    expect(results.filter((r) => r.status === "fulfilled")).toHaveLength(1);
    expect(calls.filter((c) => c.url.includes("/AddConsignmentAPI"))).toHaveLength(1);
  });

  it("validates order data and input before calling Century", async () => {
    const o = await confirmedOrder({ phone: "12" });
    fakeCentury();
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ status: 422, code: "ORDER_INCOMPLETE" });
    await expect(bookCenturyShipment(o.id, { ...input, weightKg: 0 }, actor)).rejects.toMatchObject({ name: "ZodError" });
    expect(calls).toHaveLength(0);
  });

  it("does not book unconfirmed or cancelled orders", async () => {
    const p = await makeProduct({ stock: 5 });
    const o = await createOrder({ input: checkoutInput(), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
    fakeCentury();
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ code: "NOT_ELIGIBLE" });
    expect(calls).toHaveLength(0);
  });

  it("marks a rejected booking as FAILED, never as booked, and allows a retry", async () => {
    const o = await confirmedOrder();
    fakeCentury({ add: () => json("false, Invalid City") });
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ code: "COURIER_REJECTED" });
    let s = await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } });
    expect(s).toMatchObject({ bookingStatus: "FAILED", consignmentNumber: null });
    expect(s.lastError).toContain("Invalid City");
    fakeCentury();
    s = await bookCenturyShipment(o.id, input, actor);
    expect(s.bookingStatus).toBe("BOOKED");
    expect(s.bookingAttempts).toBe(2);
  });

  it("treats a timeout as UNCERTAIN and requires explicit confirmation before sending again", async () => {
    const o = await confirmedOrder();
    fakeCentury({ add: () => { const e = new Error("timed out"); e.name = "TimeoutError"; throw e; } });
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ code: "COURIER_TIMEOUT" });
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).bookingStatus).toBe("UNCERTAIN");
    fakeCentury();
    calls = [];
    await expect(bookCenturyShipment(o.id, input, actor)).rejects.toMatchObject({ code: "UNCERTAIN" });
    expect(calls.filter((c) => c.url.includes("/AddConsignmentAPI"))).toHaveLength(0);
    const s = await bookCenturyShipment(o.id, { ...input, confirmRetry: true }, actor);
    expect(s.bookingStatus).toBe("BOOKED");
  });

  it("re-logs in once when Century rejects a cached token (302 to login page)", async () => {
    const o = await confirmedOrder();
    let first = true;
    fakeCentury({ add: () => { if (first) { first = false; return new Response("Object moved", { status: 302, headers: { location: "/Account/Login" } }); } return json(`true, ${++nextConsignment}`); } });
    const s = await bookCenturyShipment(o.id, input, actor);
    expect(s.bookingStatus).toBe("BOOKED");
    expect(calls.filter((c) => c.url.endsWith("/Login/Login"))).toHaveLength(2);
  });
});

describe("tracking and linking", () => {
  it("stores the latest status exactly as Century reports it", async () => {
    const o = await confirmedOrder();
    fakeCentury({ status: (num) => json(statusBody(num, o.orderNumber, "Out For Delivery")) });
    await bookCenturyShipment(o.id, input, actor);
    const s = await trackCenturyShipment(o.id);
    expect(s.courierStatus).toBe("Out For Delivery");
    expect(s.lastTrackedAt).toBeInstanceOf(Date);
    const q = new URL(calls.at(-1)!.url).searchParams;
    expect(q.get("ConsignmentNumber")).toBe(s.consignmentNumber);
    expect(publicCourierInfo(s)?.status).toBe("Out For Delivery");
  });

  it("refuses to track orders without a consignment", async () => {
    const o = await confirmedOrder();
    await expect(trackCenturyShipment(o.id)).rejects.toMatchObject({ code: "NOT_BOOKED" });
  });

  it("records tracking failures without losing the consignment", async () => {
    const o = await confirmedOrder();
    fakeCentury({ status: () => new Response("oops", { status: 500 }) });
    const booked = await bookCenturyShipment(o.id, input, actor);
    await expect(trackCenturyShipment(o.id)).rejects.toMatchObject({ code: "COURIER_BAD_RESPONSE" });
    const s = await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } });
    expect(s.consignmentNumber).toBe(booked.consignmentNumber);
    expect(s.lastError).toContain("Tracking");
  });

  it("links an existing consignment only when Century confirms it belongs to the order", async () => {
    const o = await confirmedOrder();
    const num = String(++nextConsignment);
    fakeCentury({ status: (n) => json(statusBody(n, "SOMEONE-ELSE")) });
    await expect(linkCenturyConsignment(o.id, num, actor)).rejects.toMatchObject({ code: "REF_MISMATCH" });
    fakeCentury({ status: (n) => json(statusBody(n, o.orderNumber)) });
    const s = await linkCenturyConsignment(o.id, num, actor);
    expect(s).toMatchObject({ bookingStatus: "BOOKED", consignmentNumber: num, courierStatus: "Booking" });
  });
});

/** Exact structure of a real Century UAT getconsignmentstatus reply (captured read-only for the documented
 *  example consignment 75337954; personal values replaced). Extra keys must be ignored safely. */
const realUatStatusReply = {
  ConsignmnentDetails: {
    consignmentid: 3023682, consignmentnumber: "75337954", callby: null, bookingdate: "09-08-2025", bookingtime: "13:26",
    checkedindate: null, CustomerName: null, ServiceType: "CREDIT", Pieces: null, totalweight: 0.0, declaredweight: null,
    OriginDepot: "DUBAI", DestinationDepot: "DUBAI", Receiver: "Test Receiver", ReceiverPhoneNumber: "0500000000",
    ConsignmentStatus: "Booking", ConsignmentStatusRemark: null, bookingnumber: "123456", BookingRef_No: null,
    RecName: "Test Receiver", Deliverydate: null, OutForDeliveryDate: null, materialcost: 100,
  },
  StatusList: [
    { Index: 0, statusdate: "09-08-2025", statustime: "  1:26PM", createddate: "09-08-2025", createdtime: "  1:26PM", consignmentstatusid: 1, consignmentstatus: "Booking", consignmentremark: "", branchcode: null, user: "0000", role: "Customer", depotname: "DUBAI" },
  ],
  ConsignmentData: null,
};

describe("Century Express — real reply shape", () => {
  it("parses the exact status reply format Century UAT returns", () => {
    const t = parseConsignmentStatus(realUatStatusReply, "75337954")!;
    expect(t).toMatchObject({
      consignmentNumber: "75337954",
      status: "Booking",
      statusRemark: null,
      bookingDate: "09-08-2025",
      bookingTime: "13:26",
      bookingNumber: "123456", // Century stores our BookingRefNo (the order number) here
      originDepot: "DUBAI",
      destinationDepot: "DUBAI",
      totalWeight: 0,
      receiver: "Test Receiver",
    });
    expect(t.events).toEqual([{ date: "09-08-2025", time: "1:26PM", status: "Booking", remark: null, depot: "DUBAI" }]);
  });
});

describe("Century Express — full flow through the real API routes", () => {
  const ctx = { params: Promise.resolve({}) } as never;
  const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
  const body = async (r: Response) => (await r.json()) as { ok: boolean; data: Record<string, unknown>; error?: { code: string; message: string } };
  async function loginAdmin() {
    const a = await makeUser("super_admin", "Password123x");
    expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
  }
  beforeEach(() => {
    resetCookies();
    for (const k of ["checkout", "cart", "admin-login", "courier-book", "courier-track"]) resetRateLimit(`${k}:unknown`);
  });

  it("customer order → admin confirms → books once → tracks → shipped email carries the consignment number", async () => {
    // 1. customer places a COD order through the real checkout
    const p = await makeProduct({ price: 18000, stock: 5 });
    await cartItems.POST(jsonRequest("/api/cart/items", "POST", { variantId: p.variants[0].id, quantity: 1 }), ctx);
    const placed = await checkoutRoute.POST(jsonRequest("/api/checkout", "POST", checkoutInput({ email: `flow-${Date.now()}@example.test`, fullName: "Mariam Ali", phone: "050 765 4321", landmark: "Opposite mall" })), ctx);
    expect(placed.status).toBe(201);
    const order = await prisma.order.findUniqueOrThrow({ where: { orderNumber: String((await body(placed)).data.orderNumber) } });

    // 2. booking requires an admin session, and a confirmed order
    fakeCentury({ status: (num) => json({ ...realUatStatusReply, ConsignmnentDetails: { ...realUatStatusReply.ConsignmnentDetails, consignmentnumber: num, bookingnumber: order.orderNumber, ConsignmentStatus: "Out For Delivery" } }) });
    expect((await courierBookRoute.POST(jsonRequest(`/api/admin/orders/${order.id}/courier`, "POST", input), idCtx(order.id))).status).toBe(401);
    await loginAdmin();
    const early = await courierBookRoute.POST(jsonRequest(`/api/admin/orders/${order.id}/courier`, "POST", input), idCtx(order.id));
    expect(early.status).toBe(409);
    expect(calls.some((c) => c.url.includes("/AddConsignmentAPI"))).toBe(false);
    expect((await adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${order.id}`, "PATCH", { status: "CONFIRMED", notifyCustomer: false }), idCtx(order.id))).status).toBe(200);

    // 3. book → 201 with the number Century returned, persisted on the order
    const booked = await courierBookRoute.POST(jsonRequest(`/api/admin/orders/${order.id}/courier`, "POST", input), idCtx(order.id));
    expect(booked.status).toBe(201);
    const num = String((await body(booked)).data.consignmentNumber);
    expect(num).toBe(String(nextConsignment));
    const sent = JSON.parse(String(calls.find((c) => c.url.includes("/AddConsignmentAPI"))!.init.body));
    expect(sent).toMatchObject({ BookingRefNo: order.orderNumber, ContactName: "Mariam Ali", Country: "UNITED ARAB EMIRATES", Isdomestic: true });
    expect(sent.ContactNumber).toBe(order.phone.replace(/[^0-9]/g, ""));
    expect(sent.Address).toBe("Building 2, Street 1, Al Barsha, Dubai, Landmark: Opposite mall");
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: order.id } })).toMatchObject({ provider: "CENTURY", bookingStatus: "BOOKED", consignmentNumber: num, trackingNumber: num, courier: "Century Express", providerEnv: "uat" });

    // 4. a second click never books again
    const again = await courierBookRoute.POST(jsonRequest(`/api/admin/orders/${order.id}/courier`, "POST", input), idCtx(order.id));
    expect(again.status).toBe(409);
    expect((await body(again)).error?.code).toBe("ALREADY_BOOKED");
    expect(calls.filter((c) => c.url.includes("/AddConsignmentAPI"))).toHaveLength(1);

    // 5. track → latest status stored exactly as Century reports it
    const tracked = await courierTrackRoute.POST(jsonRequest(`/api/admin/orders/${order.id}/courier/track`, "POST", {}), idCtx(order.id));
    expect(tracked.status).toBe(200);
    expect((await body(tracked)).data.status).toBe("Out For Delivery");
    const sh = await prisma.shipment.findUniqueOrThrow({ where: { orderId: order.id } });
    expect(sh.courierStatus).toBe("Out For Delivery");
    expect(sh.lastTrackedAt).not.toBeNull();
    expect(calls.find((c) => c.url.includes("/getconsignmentstatus"))!.url).toContain(`ConsignmentNumber=${num}`);

    // 6. booking/tracking never change the order status by themselves; the admin marks it shipped
    expect((await prisma.order.findUniqueOrThrow({ where: { id: order.id } })).status).toBe("CONFIRMED");
    expect((await adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${order.id}`, "PATCH", { status: "SHIPPED" }), idCtx(order.id))).status).toBe(200);
    const shippedMail = await prisma.emailLog.findFirstOrThrow({ where: { orderId: order.id, template: "order_shipped" } });
    expect(shippedMail.html).toContain("Century Express");
    expect(shippedMail.html).toContain(num);
  });

  it("a rejected booking returns an error (never a success) and saves no consignment number", async () => {
    await loginAdmin();
    const o = await confirmedOrder();
    fakeCentury({ add: () => json("false, Invalid city") });
    const r = await courierBookRoute.POST(jsonRequest(`/api/admin/orders/${o.id}/courier`, "POST", input), idCtx(o.id));
    expect(r.status).toBe(502);
    const b = await body(r);
    expect(b.ok).toBe(false);
    expect(b.error?.message).toContain("Invalid city");
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).toMatchObject({ bookingStatus: "FAILED", consignmentNumber: null });
  });
});

describe("Confirm order → automatic Century Express booking", () => {
  const ctx = { params: Promise.resolve({}) } as never;
  const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
  type Res = { ok: boolean; data: { confirmed: boolean; alreadyConfirmed: boolean; booking: { status: string; consignmentNumber?: string; message?: string; alreadyBooked?: boolean } }; error?: { code: string } };
  const courier = { weightKg: 1.5, pieces: 1, materialCost: 0, isDomestic: true, city: "Dubai", specialInstruction: "TEST" };
  const confirm = async (id: string, body: Record<string, unknown> = { courier }) => {
    const r = await confirmRoute.POST(jsonRequest(`/api/admin/orders/${id}/confirm`, "POST", body), idCtx(id));
    return { status: r.status, body: (await r.json()) as Res };
  };
  const adds = () => calls.filter((c) => c.url.includes("/AddConsignmentAPI")).length;
  async function loginAs(role: string) {
    const a = await makeUser(role, "Password123x");
    expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
  }
  async function pendingOrder(over: Record<string, unknown> = {}) {
    const p = await makeProduct({ price: 15000, stock: 10 });
    return createOrder({ input: checkoutInput({ email: `confirm-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test`, ...over }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  }
  beforeEach(async () => {
    resetCookies();
    for (const k of ["admin-login", "order-confirm"]) resetRateLimit(`${k}:unknown`);
    await loginAs("order_manager");
  });

  it("one click confirms the order AND books exactly one consignment, saved on the order; the customer email still goes out", async () => {
    const o = await pendingOrder();
    fakeCentury();
    const r = await confirm(o.id);
    expect(r.status).toBe(200);
    expect(r.body.data).toMatchObject({ confirmed: true, alreadyConfirmed: false, booking: { status: "BOOKED", alreadyBooked: false } });
    expect(adds()).toBe(1);
    const num = r.body.data.booking.consignmentNumber!;
    expect(num).toBe(String(nextConsignment));
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe("CONFIRMED");
    const sh = await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } });
    expect(sh).toMatchObject({ bookingStatus: "BOOKED", consignmentNumber: num, trackingNumber: num, providerEnv: "uat", bookingAttempts: 1 });
    expect(sh.bookedAt).not.toBeNull();
    expect(JSON.parse(String(calls.find((c) => c.url.includes("/AddConsignmentAPI"))!.init.body))).toMatchObject({ BookingRefNo: o.orderNumber, Weight: 1.5, Pieces: 1, City: "Dubai" });
    expect(await prisma.emailLog.count({ where: { orderId: o.id, template: "order_confirmed" } })).toBe(1);
    // tracking still works on the auto-booked consignment
    fakeCentury({ status: (n) => json(statusBody(n, o.orderNumber, "In Transit")) });
    expect((await trackCenturyShipment(o.id)).courierStatus).toBe("In Transit");
  });

  it("repeated confirmations, double clicks and refreshes never create a second consignment", async () => {
    const o = await pendingOrder();
    fakeCentury({ add: async () => { await new Promise((res) => setTimeout(res, 120)); return json(`true, ${++nextConsignment}`); } });
    const both = await Promise.all([confirm(o.id), confirm(o.id)]); // double click
    expect(adds()).toBe(1);
    expect(both.map((b) => b.status)).toEqual([200, 200]);
    const again = await confirm(o.id); // later repeat / refresh
    expect(again.body.data).toMatchObject({ alreadyConfirmed: true, booking: { status: "BOOKED", alreadyBooked: true } });
    expect(adds()).toBe(1);
    expect(await prisma.emailLog.count({ where: { orderId: o.id, template: "order_confirmed" } })).toBe(1);
  });

  it("a failed booking keeps the order Confirmed, reports Century's reason and stores it; a known failure may be retried", async () => {
    const o = await pendingOrder();
    fakeCentury({ add: () => json("false, Invalid city") });
    const r = await confirm(o.id);
    expect(r.body.data.booking.status).toBe("FAILED");
    expect(r.body.data.booking.message).toContain("Invalid city");
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe("CONFIRMED");
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).toMatchObject({ bookingStatus: "FAILED", consignmentNumber: null });
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).not.toBe("SHIPPED");
    fakeCentury();
    calls = [];
    const retry = await confirm(o.id);
    expect(retry.body.data.booking.status).toBe("BOOKED");
    expect(adds()).toBe(1);
  });

  it("a timeout is 'outcome unknown' and is never retried automatically", async () => {
    const o = await pendingOrder();
    fakeCentury({ add: () => { const e = new Error("timed out"); e.name = "TimeoutError"; throw e; } });
    const r = await confirm(o.id);
    expect(r.body.data.booking.status).toBe("UNKNOWN");
    expect(adds()).toBe(1);
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).bookingStatus).toBe("UNCERTAIN");
    fakeCentury();
    calls = [];
    const again = await confirm(o.id);
    expect(again.body.data.booking.status).toBe("UNKNOWN");
    expect(adds()).toBe(0);
  });

  it("an incomplete address is not sent to Century; the order is confirmed and the reason is recorded", async () => {
    const o = await pendingOrder();
    await prisma.order.update({ where: { id: o.id }, data: { building: " " } });
    fakeCentury();
    const r = await confirm(o.id);
    expect(r.body.data.booking.status).toBe("FAILED");
    expect(adds()).toBe(0);
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).toMatchObject({ bookingStatus: "FAILED", consignmentNumber: null });
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).lastError).toContain("Not sent to Century");
  });

  it("international orders are confirmed without a Century booking", async () => {
    const o = await pendingOrder({ country: "GB", emirate: null, region: "Greater Manchester", postalCode: "M1 1AA", city: "Manchester", area: "", phone: "+44 7700 900123", paymentMethod: "INVOICE" });
    fakeCentury();
    const r = await confirm(o.id, { courier: null });
    expect(r.body.data).toMatchObject({ confirmed: true, booking: { status: "SKIPPED" } });
    expect(adds()).toBe(0);
  });

  it("requires an admin with order-edit permission, and leaves other orders' shipments untouched", async () => {
    const other = await confirmedOrder();
    fakeCentury();
    await bookCenturyShipment(other.id, input, actor);
    const before = await prisma.shipment.findUniqueOrThrow({ where: { orderId: other.id } });
    const o = await pendingOrder();
    calls = [];
    resetCookies();
    expect((await confirm(o.id)).status).toBe(401);
    await loginAs("product_manager");
    expect((await confirm(o.id)).status).toBe(403);
    expect(adds()).toBe(0);
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe("PENDING");
    await loginAs("order_manager");
    await confirm(o.id);
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: other.id } })).toEqual(before);
  });
});
