import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { createOrder, canTransition, revertShippedToPackingComplete, updateOrderStatus } from "@/lib/services/orders";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { resetRateLimit } from "@/lib/rate-limit";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";
import * as revertRoute from "@/app/api/admin/orders/[id]/revert-packing/route";

// No Century request is made anywhere in this file (nothing here books, tracks or links a consignment).
const ctx = { params: Promise.resolve({}) } as never;
const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
const REASON = "Never handed to a courier";
const actor = { id: null, name: "Test admin" };

async function loginAs(role: string) {
  resetCookies();
  resetRateLimit("admin-login:unknown");
  const a = await makeUser(role, "Password123x");
  expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
  return a;
}
async function order(status: "CONFIRMED" | "PROCESSING" | "PACKED" | "SHIPPED" = "CONFIRMED", over: Record<string, unknown> = {}) {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `rec-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test`, ...over }), items: [{ variantId: p.variants[0].id, quantity: 2 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status } });
  return { o, variantId: p.variants[0].id };
}
const revert = (id: string, body: unknown = { confirm: true, reason: REASON }) => revertRoute.POST(jsonRequest(`/api/admin/orders/${id}/revert-packing`, "POST", body), idCtx(id));
const patch = (id: string, body: unknown) => adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${id}`, "PATCH", body), idCtx(id));
const statusOf = async (id: string) => (await prisma.order.findUniqueOrThrow({ where: { id } })).status;
const code = async (r: Response) => ((await r.json()) as { error: { code: string } }).error.code;

beforeAll(async () => {
  await baseSeed();
});
beforeEach(() => resetRateLimit("order-revert:unknown"));
afterEach(() => vi.unstubAllEnvs());

describe("Century-bound orders cannot skip Packing Complete", () => {
  it("CONFIRMED and PROCESSING cannot go straight to SHIPPED (service and admin API)", async () => {
    for (const from of ["CONFIRMED", "PROCESSING"] as const) {
      const { o } = await order(from);
      await expect(updateOrderStatus(o.id, { status: "SHIPPED" }, actor)).rejects.toMatchObject({ status: 409, code: "PACKING_REQUIRED" });
      expect(await statusOf(o.id)).toBe(from);
      expect(await prisma.shipment.count({ where: { orderId: o.id } })).toBe(0); // nothing half-written
    }
    await loginAs("order_manager");
    const { o } = await order("PROCESSING");
    const r = await patch(o.id, { status: "SHIPPED", notifyCustomer: false });
    expect(r.status).toBe(409);
    expect(await code(r)).toBe("PACKING_REQUIRED");
    expect(await statusOf(o.id)).toBe("PROCESSING");
  });

  it("naming 'Century Express' by hand does not bypass it, and neither does an existing Century shipment", async () => {
    const { o } = await order("CONFIRMED");
    await expect(updateOrderStatus(o.id, { status: "SHIPPED", shipment: { courier: "Century Express", trackingNumber: "123456" } }, actor)).rejects.toMatchObject({ code: "PACKING_REQUIRED" });
    const b = await order("CONFIRMED");
    await prisma.shipment.create({ data: { orderId: b.o.id, provider: "CENTURY", providerEnv: "uat", bookingStatus: "FAILED" } });
    await expect(updateOrderStatus(b.o.id, { status: "SHIPPED", shipment: { courier: "Aramex", trackingNumber: "ZX1" } }, actor)).rejects.toMatchObject({ code: "PACKING_REQUIRED" });
  });

  it("the normal path works: Packing Complete, then Shipped", async () => {
    const { o } = await order("CONFIRMED");
    await updateOrderStatus(o.id, { status: "PACKED", notifyCustomer: false }, actor);
    await updateOrderStatus(o.id, { status: "SHIPPED", notifyCustomer: false }, actor);
    expect(await statusOf(o.id)).toBe("SHIPPED");
  });

  it("manual couriers keep working: another courier named by hand, international orders, and Century not configured", async () => {
    const a = await order("CONFIRMED");
    await updateOrderStatus(a.o.id, { status: "SHIPPED", notifyCustomer: false, shipment: { courier: "Aramex", trackingNumber: "ARX123" } }, actor);
    expect(await statusOf(a.o.id)).toBe("SHIPPED");
    const b = await order("PROCESSING");
    await prisma.order.update({ where: { id: b.o.id }, data: { country: "GB" } });
    await updateOrderStatus(b.o.id, { status: "SHIPPED", notifyCustomer: false }, actor);
    expect(await statusOf(b.o.id)).toBe("SHIPPED");
    vi.stubEnv("CENTURY_API_ENV", "");
    const c = await order("CONFIRMED");
    await updateOrderStatus(c.o.id, { status: "SHIPPED", notifyCustomer: false }, actor);
    expect(await statusOf(c.o.id)).toBe("SHIPPED");
  });

  it("all other transition rules are unchanged (no backward moves)", () => {
    expect(canTransition("PACKED", "SHIPPED")).toBe(true);
    expect(canTransition("PROCESSING", "PACKED")).toBe(true);
    for (const [from, to] of [["SHIPPED", "PACKED"], ["SHIPPED", "CONFIRMED"], ["PACKED", "CONFIRMED"], ["DELIVERED", "SHIPPED"], ["CANCELLED", "PACKED"], ["PENDING", "SHIPPED"]] as const) expect(canTransition(from, to)).toBe(false);
  });
});

describe("Super Admin recovery: Shipped → Packing Complete (never booked)", () => {
  it("only a Super Admin can do it; everyone else (and signed-out users) is refused and nothing changes", async () => {
    const { o } = await order("SHIPPED");
    resetCookies();
    expect((await revert(o.id)).status).toBe(401);
    for (const role of ["order_manager", "manager", "product_manager"]) {
      await loginAs(role);
      const r = await revert(o.id);
      expect(r.status).toBe(403);
      expect(await code(r)).toBe("FORBIDDEN");
    }
    expect(await statusOf(o.id)).toBe("SHIPPED");
    expect(await prisma.adminAuditLog.count({ where: { action: "order.revert_to_packing_complete", entityId: o.id } })).toBe(0);
    await loginAs("super_admin");
    expect((await revert(o.id)).status).toBe(200);
    expect(await statusOf(o.id)).toBe("PACKED");
  });

  it("needs explicit confirmation and a reason", async () => {
    const { o } = await order("SHIPPED");
    await loginAs("super_admin");
    expect((await revert(o.id, {})).status).toBe(422);
    expect((await revert(o.id, { confirm: true })).status).toBe(422);
    expect((await revert(o.id, { confirm: true, reason: "no" })).status).toBe(422);
    expect(await statusOf(o.id)).toBe("SHIPPED");
  });

  it("records history, a note and a full audit entry; sends no email; leaves payment, stock and coupon untouched", async () => {
    const { o, variantId } = await order("SHIPPED");
    const admin = await loginAs("super_admin");
    await prisma.shipment.create({ data: { orderId: o.id, shippedAt: new Date(), courier: "Hand carried", estimatedDelivery: "Tomorrow" } });
    const before = {
      order: await prisma.order.findUniqueOrThrow({ where: { id: o.id } }),
      stock: (await prisma.productVariant.findUniqueOrThrow({ where: { id: variantId } })).stock,
      payments: await prisma.payment.findMany({ where: { orderId: o.id }, orderBy: { id: "asc" } }),
      coupon: await prisma.couponUsage.count({ where: { orderId: o.id } }),
      inventory: await prisma.inventoryTransaction.count({ where: { variantId } }),
      emails: await prisma.emailLog.count({ where: { orderId: o.id } }),
    };
    expect((await revert(o.id)).status).toBe(200);
    const after = await prisma.order.findUniqueOrThrow({ where: { id: o.id } });
    expect(after.status).toBe("PACKED");
    expect({ ...after, status: null, updatedAt: null }).toEqual({ ...before.order, status: null, updatedAt: null }); // nothing but status changed
    expect((await prisma.productVariant.findUniqueOrThrow({ where: { id: variantId } })).stock).toBe(before.stock);
    expect(await prisma.payment.findMany({ where: { orderId: o.id }, orderBy: { id: "asc" } })).toEqual(before.payments);
    expect(await prisma.couponUsage.count({ where: { orderId: o.id } })).toBe(before.coupon);
    expect(await prisma.inventoryTransaction.count({ where: { variantId } })).toBe(before.inventory);
    expect(await prisma.emailLog.count({ where: { orderId: o.id } })).toBe(before.emails); // no customer email
    const h = await prisma.orderStatusHistory.findFirstOrThrow({ where: { orderId: o.id, status: "PACKED" }, orderBy: { createdAt: "desc" } });
    expect(h).toMatchObject({ userId: admin.id });
    expect(h.note).toContain(REASON);
    expect(await prisma.orderNote.count({ where: { orderId: o.id, note: { contains: "Recovery" } } })).toBe(1);
    const log = await prisma.adminAuditLog.findFirstOrThrow({ where: { action: "order.revert_to_packing_complete", entityId: o.id } });
    expect(log.userId).toBe(admin.id);
    expect(log.details).toMatchObject({ from: "SHIPPED", to: "PACKED", reason: REASON, shipment: { courier: "Hand carried", estimatedDelivery: "Tomorrow" } });
    const sh = await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } });
    expect(sh).toMatchObject({ shippedAt: null, courier: null, estimatedDelivery: null, consignmentNumber: null });
  });

  it("works for unbooked orders with no shipment row or a FAILED booking", async () => {
    await loginAs("super_admin");
    const a = await order("SHIPPED");
    expect((await revert(a.o.id)).status).toBe(200);
    const b = await order("SHIPPED");
    await prisma.shipment.create({ data: { orderId: b.o.id, provider: "CENTURY", providerEnv: "uat", bookingStatus: "FAILED", lastError: "rejected" } });
    expect((await revert(b.o.id)).status).toBe(200);
  });

  it("is refused for booked, requesting, uncertain, linked or tracked shipments, and for orders that are not Shipped", async () => {
    await loginAs("super_admin");
    const cases: Array<[string, Record<string, unknown>, string]> = [
      ["booked", { provider: "CENTURY", providerEnv: "uat", bookingStatus: "BOOKED", consignmentNumber: `71${Math.floor(Math.random() * 1e8)}`, bookedAt: new Date() }, "HAS_BOOKING"],
      ["consignment only", { consignmentNumber: `72${Math.floor(Math.random() * 1e8)}` }, "HAS_BOOKING"],
      ["requesting", { provider: "CENTURY", bookingStatus: "REQUESTING", bookingRequestedAt: new Date() }, "BOOKING_UNRESOLVED"],
      ["uncertain", { provider: "CENTURY", bookingStatus: "UNCERTAIN" }, "BOOKING_UNRESOLVED"],
      ["tracking number", { courier: "Aramex", trackingNumber: "ARX1" }, "HAS_TRACKING"],
      ["tracking link", { trackingUrl: "https://track.example/1" }, "HAS_TRACKING"],
    ];
    for (const [label, data, expected] of cases) {
      const { o } = await order("SHIPPED");
      await prisma.shipment.create({ data: { orderId: o.id, ...data } });
      const r = await revert(o.id);
      expect(r.status, label).toBe(409);
      expect(await code(r), label).toBe(expected);
      expect(await statusOf(o.id), label).toBe("SHIPPED");
      expect(await prisma.adminAuditLog.count({ where: { action: "order.revert_to_packing_complete", entityId: o.id } }), label).toBe(0);
    }
    for (const st of ["CONFIRMED", "PACKED"] as const) {
      const { o } = await order(st);
      const r = await revert(o.id);
      expect(r.status).toBe(409);
      expect(await code(r)).toBe("NOT_SHIPPED");
    }
    expect((await revert("does-not-exist")).status).toBe(404);
  });

  it("two simultaneous requests: exactly one succeeds, one history entry and one audit record", async () => {
    const { o } = await order("SHIPPED");
    await loginAs("super_admin");
    const rs = await Promise.all([revert(o.id), revert(o.id), revert(o.id)]);
    expect(rs.filter((r) => r.status === 200)).toHaveLength(1);
    expect(rs.filter((r) => r.status === 409)).toHaveLength(2);
    expect(await prisma.orderStatusHistory.count({ where: { orderId: o.id, status: "PACKED", note: { contains: "Moved back" } } })).toBe(1);
    expect(await prisma.adminAuditLog.count({ where: { action: "order.revert_to_packing_complete", entityId: o.id } })).toBe(1);
  });

  it("if the audit record cannot be written, nothing changes", async () => {
    const { o } = await order("SHIPPED");
    const admin = await makeUser("super_admin", "Password123x");
    const real = prisma.$transaction.bind(prisma);
    const spy = vi.spyOn(prisma, "$transaction").mockImplementation(((fn: (tx: unknown) => unknown, opts?: unknown) =>
      (real as (f: unknown, o?: unknown) => unknown)((tx: Record<string, unknown>) => fn(new Proxy(tx, { get: (t, k) => (k === "adminAuditLog" ? { create: () => Promise.reject(new Error("audit store down")) } : t[k as string]) })), opts)) as never);
    try {
      await expect(revertShippedToPackingComplete(o.id, { id: admin.id, name: "x" }, REASON)).rejects.toThrow("audit store down");
    } finally {
      spy.mockRestore();
    }
    expect(await statusOf(o.id)).toBe("SHIPPED");
    expect(await prisma.orderStatusHistory.count({ where: { orderId: o.id, status: "PACKED" } })).toBe(0);
    expect(await prisma.orderNote.count({ where: { orderId: o.id } })).toBe(0);
  });

  it("afterwards the order is bookable again (PACKED) and can be shipped normally", async () => {
    const { o } = await order("SHIPPED");
    await loginAs("super_admin");
    expect((await revert(o.id)).status).toBe(200);
    await updateOrderStatus(o.id, { status: "SHIPPED", notifyCustomer: false }, actor);
    expect(await statusOf(o.id)).toBe("SHIPPED");
  });
});
