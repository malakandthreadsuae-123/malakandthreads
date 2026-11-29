import "../helpers/request-context";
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
import { baseSeed, checkoutInput, makeProduct } from "../helpers/fixtures";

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
