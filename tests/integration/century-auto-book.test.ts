import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { createOrder } from "@/lib/services/orders";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { resetRateLimit } from "@/lib/rate-limit";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";

// The courier call is mocked: nothing is ever sent to Century Express.
const { add } = vi.hoisted(() => ({ add: vi.fn() }));
vi.mock("@/lib/courier/century", async (original) => ({ ...(await original<typeof import("@/lib/courier/century")>()), addCenturyConsignment: add }));

const ctx = { params: Promise.resolve({}) } as never;
let n = 0;
async function order() {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `auto-${Date.now()}-${++n}@example.test` }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "CONFIRMED" } });
  return o;
}
const pack = async (id: string) => {
  const r = await adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${id}`, "PATCH", { status: "PACKED", notifyCustomer: false }), { params: Promise.resolve({ id }) } as never);
  expect(r.status).toBe(200);
  return JSON.stringify(await r.json());
};
const row = (orderId: string) => prisma.shipment.findUnique({ where: { orderId } });

beforeAll(async () => {
  await baseSeed();
});
beforeEach(async () => {
  add.mockReset();
  add.mockImplementation(async () => ({ consignmentNumber: `T${Date.now()}${++n}`, env: "uat", raw: "true" }));
  resetCookies();
  resetRateLimit("admin-login:unknown");
  const a = await makeUser("super_admin", "Password123x");
  await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx);
});
afterEach(() => {
  delete process.env.CENTURY_AUTO_BOOK;
  delete process.env.CENTURY_DEFAULT_WEIGHT_KG;
});

describe("automatic Century booking on Packing Complete", () => {
  it("does nothing when switched off", async () => {
    const o = await order();
    await pack(o.id);
    expect(add).not.toHaveBeenCalled();
  });

  it("sends the order once, with the COD amount, and saves the consignment number", async () => {
    process.env.CENTURY_AUTO_BOOK = "true";
    process.env.CENTURY_DEFAULT_WEIGHT_KG = "1";
    const o = await order();
    const body = await pack(o.id);
    expect(add).toHaveBeenCalledTimes(1);
    expect(add.mock.calls[0][0]).toMatchObject({ BookingRefNo: o.orderNumber, Weight: 1, Pieces: 1, MaterialCost: o.total / 100 });
    const s = await row(o.id);
    expect(s?.bookingStatus).toBe("BOOKED");
    expect(body).toContain(s!.consignmentNumber!);
  });

  it("does not guess a weight", async () => {
    process.env.CENTURY_AUTO_BOOK = "true";
    const o = await order();
    expect(await pack(o.id)).toMatch(/weight is unknown/);
    expect(add).not.toHaveBeenCalled();
  });

  it("a courier failure keeps the order packed and tells the admin", async () => {
    process.env.CENTURY_AUTO_BOOK = "true";
    process.env.CENTURY_DEFAULT_WEIGHT_KG = "1";
    add.mockRejectedValue(new Error("Could not connect"));
    const o = await order();
    expect(await pack(o.id)).toMatch(/NOT sent to Century Express/);
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe("PACKED");
    expect((await row(o.id))?.bookingStatus).toBe("FAILED");
  });
});
