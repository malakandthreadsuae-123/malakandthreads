import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { _resetEmailTransport } from "@/lib/email/mailer";
import { createOrder } from "@/lib/services/orders";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { resetRateLimit } from "@/lib/rate-limit";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";
import * as webhook from "@/app/api/payments/webhooks/stripe/route";

// Everything external is mocked or local: no real Stripe call, no real email. Webhook signatures are checked with the real
// (offline) Stripe signature code and a test secret.
const { refund, retrieve, liveRefund, sendMail, state } = vi.hoisted(() => ({ refund: vi.fn(), retrieve: vi.fn(), liveRefund: vi.fn(), sendMail: vi.fn(), state: { last: null as Record<string, unknown> | null, total: 15000 } }));
vi.mock("@/lib/payments/stripe", async () => {
  const { default: Stripe } = await import("stripe");
  return {
    stripeConfigured: () => true,
    stripe: () => ({ checkout: { sessions: { retrieve } } }),
    refundPaymentIntent: async (...a: unknown[]) => {
      const r = await refund(...a);
      state.last = r;
      return r;
    },
    retrieveRefund: (id: string) => liveRefund(id),
    verifyWebhook: (raw: string, sig: string | null) => Stripe.webhooks.constructEvent(raw, sig ?? "", process.env.STRIPE_WEBHOOK_SECRET!),
  };
});
vi.mock("nodemailer", () => ({ default: { createTransport: () => ({ sendMail }) } }));

const ctx = { params: Promise.resolve({}) } as never;
const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
const PI = "pi_wh_123";
const body = { status: "REFUNDED", refundOnline: true, restock: true };

async function login() {
  resetCookies();
  resetRateLimit("admin-login:unknown");
  const a = await makeUser("super_admin", "Password123x");
  expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
}
async function order() {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `wh-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test` }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "DELIVERED", paymentMethod: "STRIPE", paymentStatus: "PAID" } });
  await prisma.payment.create({ data: { orderId: o.id, provider: "STRIPE", providerRef: `cs_test_${Math.random().toString(36).slice(2, 10)}`, amount: o.total, status: "PAID" } });
  state.total = o.total;
  return { o, variantId: p.variants[0].id };
}
const patch = (id: string, b: Record<string, unknown>) => adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${id}`, "PATCH", { notifyCustomer: false, ...b }), idCtx(id));
const err = async (r: Response) => {
  const j = (await r.json()) as { error: { code: string; message: string } };
  return { status: r.status, code: j.error.code, message: j.error.message };
};
let evt = 0;
async function chargeRefunded(orderId: string, amount: number, total: number, eventId = `evt_wh_${Date.now()}_${++evt}`) {
  const payload = JSON.stringify({ id: eventId, object: "event", type: "charge.refunded", data: { object: { object: "charge", metadata: { orderId }, amount: total, amount_refunded: amount } } });
  const sig = (await import("stripe")).default.webhooks.generateTestHeaderString({ payload, secret: process.env.STRIPE_WEBHOOK_SECRET! });
  return webhook.POST(new Request("http://localhost:3000/api/payments/webhooks/stripe", { method: "POST", headers: { "stripe-signature": sig }, body: payload }));
}
const snap = async (id: string) => {
  const o = await prisma.order.findUniqueOrThrow({ where: { id } });
  const p = await prisma.payment.findFirstOrThrow({ where: { orderId: id, provider: "STRIPE" } });
  return { status: o.status, paymentStatus: o.paymentStatus, payment: p.status, refundedAmount: p.refundedAmount };
};
const stripeAudits = (id: string) => prisma.adminAuditLog.findMany({ where: { entityId: id, action: { startsWith: "order.stripe_refund" } } });
const notes = (id: string) => prisma.orderNote.findMany({ where: { orderId: id, note: { startsWith: "Stripe refund" } } });
const stock = async (variantId: string) => (await prisma.productVariant.findUniqueOrThrow({ where: { id: variantId } })).stock;
const succeeded = (total: number, over: Record<string, unknown> = {}) => liveRefund.mockImplementation(async () => ({ id: "re_wh", status: "succeeded", failure_reason: null, amount: total, currency: "aed", payment_intent: PI, ...over }));

beforeAll(async () => {
  await baseSeed();
});
beforeEach(async () => {
  refund.mockReset();
  refund.mockResolvedValue({ id: "re_wh", status: "succeeded", failure_reason: null });
  retrieve.mockReset();
  retrieve.mockResolvedValue({ payment_intent: PI });
  liveRefund.mockReset();
  state.last = null;
  sendMail.mockReset();
  sendMail.mockResolvedValue({ messageId: "ok" });
  process.env.SMTP_HOST = "";
  _resetEmailTransport();
  await login();
});
afterEach(() => vi.restoreAllMocks());

describe("Stripe refund webhook vs admin completion (all mocked; nothing real is refunded)", () => {
  it("webhook first: the payment is already REFUNDED, the admin completes the order once — one Stripe refund call, stock restored once", async () => {
    const { o, variantId } = await order();
    expect((await chargeRefunded(o.id, o.total, o.total)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "DELIVERED", paymentStatus: "REFUNDED", payment: "REFUNDED" });
    succeeded(o.total);
    expect((await patch(o.id, body)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "REFUNDED", paymentStatus: "REFUNDED", payment: "REFUNDED", refundedAmount: o.total });
    expect(refund).toHaveBeenCalledTimes(1);
    expect(await stripeAudits(o.id)).toHaveLength(1);
    expect(await notes(o.id)).toHaveLength(1);
    expect(await stock(variantId)).toBe(10); // 10 - 1 ordered + 1 restored, exactly once
  });

  it("webhook arrives DURING the admin refund (while the Stripe call is in flight): consistent final state", async () => {
    const { o, variantId } = await order();
    refund.mockImplementation(async () => {
      expect((await chargeRefunded(o.id, o.total, o.total)).status).toBe(200);
      return { id: "re_wh", status: "succeeded", failure_reason: null };
    });
    succeeded(o.total);
    expect((await patch(o.id, body)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "REFUNDED", paymentStatus: "REFUNDED", payment: "REFUNDED" });
    expect(await stripeAudits(o.id)).toHaveLength(1);
    expect(await stock(variantId)).toBe(10);
  });

  it("webhook after admin completion (even an older partial event): nothing is lowered or duplicated", async () => {
    const { o } = await order();
    succeeded(o.total);
    expect((await patch(o.id, body)).status).toBe(200);
    const audits = (await stripeAudits(o.id)).length;
    expect((await chargeRefunded(o.id, 5000, o.total)).status).toBe(200); // late partial event
    expect((await chargeRefunded(o.id, o.total, o.total)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "REFUNDED", paymentStatus: "REFUNDED", payment: "REFUNDED", refundedAmount: o.total });
    expect(await stripeAudits(o.id)).toHaveLength(audits);
  });

  it("crash between recording the outcome and updating the order, then the webhook, then a retry: completes with no second refund, audit or note", async () => {
    const { o, variantId } = await order();
    succeeded(o.total);
    const orig = prisma.$transaction.bind(prisma);
    const spy = vi.spyOn(prisma, "$transaction").mockImplementation(((fn: unknown, ...rest: unknown[]) => {
      if (typeof fn === "function" && fn.toString().includes("shipmentChanges")) return Promise.reject(new Error("process died"));
      return (orig as (...a: unknown[]) => unknown)(fn, ...rest);
    }) as never);
    expect((await patch(o.id, body)).status).toBe(500);
    spy.mockRestore();
    expect(await stripeAudits(o.id)).toHaveLength(1); // outcome was recorded
    expect((await snap(o.id)).status).toBe("DELIVERED");
    expect((await chargeRefunded(o.id, o.total, o.total)).status).toBe(200); // webhook lands while the order is still unfinished
    expect((await patch(o.id, body)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "REFUNDED", paymentStatus: "REFUNDED" });
    expect(new Set(refund.mock.calls.map((c) => c[2]))).toEqual(new Set([`order-refund:${o.id}:${PI}`]));
    expect(await stripeAudits(o.id)).toHaveLength(1);
    expect(await notes(o.id)).toHaveLength(1);
    expect(await stock(variantId)).toBe(10);
  });

  it("partial refund: never a full Refunded — manual confirmation is refused, an online refund that does not cover the total is refused, one that completes it is accepted", async () => {
    const { o } = await order();
    expect((await chargeRefunded(o.id, 5000, o.total)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ paymentStatus: "PARTIALLY_REFUNDED", payment: "PARTIALLY_REFUNDED", refundedAmount: 5000 });
    const manual = await err(await patch(o.id, { status: "REFUNDED", refundOnline: false, restock: false }));
    expect([manual.status, manual.code]).toEqual([409, "PARTIAL_REFUND_ONLY"]);
    expect((await snap(o.id)).status).toBe("DELIVERED");
    succeeded(1000); // a refund that leaves the order only partly refunded
    const small = await err(await patch(o.id, body));
    expect([small.status, small.code]).toEqual([409, "REFUND_AMOUNT_MISMATCH"]);
    expect((await snap(o.id)).status).toBe("DELIVERED");
    refund.mockResolvedValue({ id: "re_wh2", status: "succeeded", failure_reason: null });
    succeeded(o.total - 5000, { id: "re_wh2" }); // the remainder
    expect((await patch(o.id, body)).status).toBe(200);
    expect(await snap(o.id)).toMatchObject({ status: "REFUNDED", paymentStatus: "REFUNDED", payment: "REFUNDED", refundedAmount: o.total });
  });

  it("a refund for a different payment intent, refund id or currency is rejected safely and records nothing", async () => {
    for (const over of [{ payment_intent: "pi_someone_else" }, { id: "re_other" }, { currency: "usd" }]) {
      const { o, variantId } = await order();
      succeeded(o.total, over);
      const e = await err(await patch(o.id, body));
      expect([e.status, e.code]).toEqual([409, "REFUND_MISMATCH"]);
      expect((await snap(o.id)).status).toBe("DELIVERED");
      expect(await stripeAudits(o.id)).toHaveLength(0);
      expect(await notes(o.id)).toHaveLength(0);
      expect(await stock(variantId)).toBe(9);
    }
  });

  it("duplicate webhook events change nothing and add no audit entries or notes; coupon usage is untouched by a refund", async () => {
    const { o } = await order();
    const coupon = await prisma.coupon.create({ data: { code: `WH${Date.now()}${Math.floor(Math.random() * 1000)}`, type: "FIXED", value: 500, usedCount: 1 } });
    await prisma.couponUsage.create({ data: { couponId: coupon.id, orderId: o.id, email: o.email, discount: 500 } });
    const auditsBefore = await prisma.adminAuditLog.count({ where: { entityId: o.id } });
    const notesBefore = await prisma.orderNote.count({ where: { orderId: o.id } });
    for (let i = 0; i < 3; i++) expect((await chargeRefunded(o.id, o.total, o.total, "evt_wh_dup_fixed_" + o.id)).status).toBe(200);
    expect(await prisma.paymentEvent.count({ where: { eventId: "evt_wh_dup_fixed_" + o.id } })).toBe(1);
    expect(await prisma.adminAuditLog.count({ where: { entityId: o.id } })).toBe(auditsBefore);
    expect(await prisma.orderNote.count({ where: { orderId: o.id } })).toBe(notesBefore);
    succeeded(o.total);
    expect((await patch(o.id, body)).status).toBe(200);
    expect(await prisma.couponUsage.count({ where: { orderId: o.id } })).toBe(1);
    expect((await prisma.coupon.findUniqueOrThrow({ where: { id: coupon.id } })).usedCount).toBe(1);
  });

  it("manual confirmation after the webhook reported a full refund keeps the manual marker and calls Stripe not at all", async () => {
    const { o } = await order();
    expect((await chargeRefunded(o.id, o.total, o.total)).status).toBe(200);
    expect((await patch(o.id, { status: "REFUNDED", refundOnline: false, restock: false })).status).toBe(200);
    expect(refund).not.toHaveBeenCalled();
    expect(liveRefund).not.toHaveBeenCalled();
    const [a] = await prisma.adminAuditLog.findMany({ where: { entityId: o.id, action: "order.status" } });
    expect(a.details).toMatchObject({ manualRefund: true, refundVerifiedByApp: false });
  });
});
