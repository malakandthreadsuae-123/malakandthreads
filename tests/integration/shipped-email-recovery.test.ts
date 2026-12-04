import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { prisma } from "@/lib/db";
import { _resetEmailTransport, retryEmail } from "@/lib/email/mailer";
import { createOrder, revertShippedToPackingComplete, updateOrderStatus } from "@/lib/services/orders";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";

// Mocked SMTP: no real email is sent. No Century request is made anywhere in this file.
const { sendMail } = vi.hoisted(() => ({ sendMail: vi.fn() }));
vi.mock("nodemailer", () => ({ default: { createTransport: () => ({ sendMail }) } }));

const actor = { id: null, name: "Test admin" };
const smtpOn = () => {
  process.env.SMTP_HOST = "smtp.example.test";
  process.env.SMTP_USER = "store@example.test";
  process.env.SMTP_PASSWORD = "test-password";
  _resetEmailTransport();
};
const smtpOff = () => {
  process.env.SMTP_HOST = "";
  process.env.SMTP_USER = "";
  process.env.SMTP_PASSWORD = "";
  _resetEmailTransport();
};
const refuse = () => sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
const accept = () => sendMail.mockResolvedValue({ messageId: "ok" });

let admin: { id: string };
async function packedOrder() {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `ship-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test` }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "PACKED" } });
  return o;
}
const ship = (id: string) => updateOrderStatus(id, { status: "SHIPPED" }, actor);
const recover = (id: string) => revertShippedToPackingComplete(id, { id: admin.id, name: "Super" }, "Never handed to a courier");
const rows = (orderId: string) => prisma.emailLog.findMany({ where: { orderId, template: "order_shipped" }, orderBy: { createdAt: "asc" } });
const keyOf = (orderId: string, suffix = "") => `order:${orderId}:customer:status:SHIPPED${suffix}`;
const shippedMails = () => sendMail.mock.calls.filter((c) => /shipped|on its way|dispatch/i.test(String(c[0].subject))).length;

beforeAll(async () => {
  await baseSeed();
  admin = await makeUser("super_admin", "Password123x");
});
beforeEach(() => {
  sendMail.mockReset();
  accept();
  smtpOn();
});
afterEach(() => smtpOff());

describe("SHIPPED notification across a Super Admin recovery", () => {
  it("1. the initial SHIPPED email is sent once, with the original (unchanged) dedupe key", async () => {
    const o = await packedOrder();
    await ship(o.id);
    const r = await rows(o.id);
    expect(r).toHaveLength(1);
    expect(r[0]).toMatchObject({ status: "SENT", dedupeKey: keyOf(o.id) });
    expect(sendMail).toHaveBeenCalledTimes(1);
  });

  it("2. the recovery itself sends nothing and leaves every existing email row untouched", async () => {
    const o = await packedOrder();
    await ship(o.id);
    const before = await prisma.emailLog.findMany({ where: { orderId: o.id }, orderBy: { createdAt: "asc" } });
    sendMail.mockClear();
    await recover(o.id);
    expect(sendMail).not.toHaveBeenCalled();
    expect(await prisma.emailLog.findMany({ where: { orderId: o.id }, orderBy: { createdAt: "asc" } })).toEqual(before);
    expect(await prisma.adminAuditLog.count({ where: { action: "order.revert_to_packing_complete", entityId: o.id } })).toBe(1);
  });

  it("3. a genuine dispatch after the recovery sends a new SHIPPED email under a new key, keeping the old row", async () => {
    const o = await packedOrder();
    await ship(o.id);
    const first = (await rows(o.id))[0];
    await recover(o.id);
    await ship(o.id);
    const r = await rows(o.id);
    expect(r).toHaveLength(2);
    expect(r[0]).toMatchObject({ id: first.id, status: "SENT", dedupeKey: keyOf(o.id) }); // history preserved
    expect(r[1]).toMatchObject({ status: "SENT", dedupeKey: keyOf(o.id, ":r1") });
    expect(sendMail).toHaveBeenCalledTimes(2);
  });

  it("4. repeated or simultaneous SHIPPED updates in the same generation never duplicate the email", async () => {
    const o = await packedOrder();
    const res = await Promise.allSettled([ship(o.id), ship(o.id), ship(o.id)]);
    expect(res.filter((x) => x.status === "fulfilled")).toHaveLength(1);
    await updateOrderStatus(o.id, { status: "SHIPPED", shipment: { courier: "Aramex", trackingNumber: "ARX1" } }, actor); // details-only update
    await ship(o.id).catch(() => null); // same status again
    expect(await rows(o.id)).toHaveLength(1);
    expect(sendMail).toHaveBeenCalledTimes(1);
    // same for a recovered order's second generation
    await prisma.shipment.update({ where: { orderId: o.id }, data: { courier: null, trackingNumber: null, trackingUrl: null } });
    await recover(o.id);
    await Promise.allSettled([ship(o.id), ship(o.id)]);
    await ship(o.id).catch(() => null);
    expect(await rows(o.id)).toHaveLength(2);
    expect(sendMail).toHaveBeenCalledTimes(2);
  });

  it("5. each further recovery gets its own generation key (r1, r2) and its own email", async () => {
    const o = await packedOrder();
    await ship(o.id);
    await recover(o.id);
    await ship(o.id);
    await recover(o.id);
    await ship(o.id);
    expect((await rows(o.id)).map((x) => x.dedupeKey)).toEqual([keyOf(o.id), keyOf(o.id, ":r1"), keyOf(o.id, ":r2")]);
    expect(sendMail).toHaveBeenCalledTimes(3);
  });

  it("6. a failed SHIPPED email is retried and sent exactly once", async () => {
    const o = await packedOrder();
    refuse();
    await ship(o.id);
    const [row] = await rows(o.id);
    expect(row.status).toBe("FAILED");
    accept();
    sendMail.mockClear();
    const [a, b] = await Promise.all([retryEmail(row.id), retryEmail(row.id)]); // two simultaneous retries
    expect([a, b].sort()).toEqual(["DUPLICATE", "SENT"]);
    expect(sendMail).toHaveBeenCalledTimes(1);
    expect(await retryEmail(row.id)).toBe("DUPLICATE"); // already sent
    expect(sendMail).toHaveBeenCalledTimes(1);
  });

  it("7. a failed email from BEFORE a recovery is never sent afterwards, even after the genuine re-dispatch", async () => {
    const o = await packedOrder();
    refuse();
    await ship(o.id);
    const [old] = await rows(o.id);
    expect(old.status).toBe("FAILED");
    await recover(o.id);
    accept();
    sendMail.mockClear();
    expect(await retryEmail(old.id)).toBe("FAILED"); // order is back at Packing Complete: no false dispatch notice
    expect(sendMail).not.toHaveBeenCalled();
    await ship(o.id); // genuine dispatch
    expect(sendMail).toHaveBeenCalledTimes(1);
    expect(await retryEmail(old.id)).toBe("FAILED"); // a newer one was sent: no duplicate
    expect(sendMail).toHaveBeenCalledTimes(1);
    const r = await rows(o.id);
    expect(r).toHaveLength(2); // history kept
    expect(r[0]).toMatchObject({ id: old.id, status: "FAILED" });
    expect(r[1].status).toBe("SENT");
  });

  it("8. simultaneous retry of an old email and the genuine re-dispatch never produce a stale or extra-old email", async () => {
    const o = await packedOrder();
    refuse();
    await ship(o.id);
    const [old] = await rows(o.id);
    await recover(o.id);
    accept();
    sendMail.mockClear();
    await Promise.allSettled([retryEmail(old.id), ship(o.id)]);
    const r = await rows(o.id);
    expect(r.filter((x) => x.dedupeKey === keyOf(o.id, ":r1") && x.status === "SENT")).toHaveLength(1); // the new dispatch was notified once
    expect(sendMail.mock.calls.length).toBeLessThanOrEqual(2); // worst case documented in retry-guard: two accurate emails, never a stale one
    expect(shippedMails()).toBeGreaterThanOrEqual(1);
  });

  it("other emails and never-recovered orders keep the original keys", async () => {
    const o = await packedOrder();
    await ship(o.id);
    await updateOrderStatus(o.id, { status: "DELIVERED" }, actor);
    const keys = (await prisma.emailLog.findMany({ where: { orderId: o.id } })).map((x) => x.dedupeKey);
    expect(keys).toContain(keyOf(o.id));
    expect(keys).toContain(`order:${o.id}:customer:status:DELIVERED`); // no generation suffix on non-SHIPPED emails
    // and after a recovery cycle, DELIVERED still uses its plain key
    const p = await packedOrder();
    await ship(p.id);
    await recover(p.id);
    await ship(p.id);
    await updateOrderStatus(p.id, { status: "DELIVERED" }, actor);
    expect((await prisma.emailLog.findMany({ where: { orderId: p.id } })).map((x) => x.dedupeKey)).toContain(`order:${p.id}:customer:status:DELIVERED`);
  });

  it("a recovery leaves payment, stock and coupon records alone", async () => {
    const o = await packedOrder();
    await ship(o.id);
    const snap = async () => ({ pay: await prisma.payment.findMany({ where: { orderId: o.id }, orderBy: { id: "asc" } }), inv: await prisma.inventoryTransaction.count({ where: { orderId: o.id } }), cu: await prisma.couponUsage.count({ where: { orderId: o.id } }) });
    const before = await snap();
    await recover(o.id);
    await ship(o.id);
    expect(await snap()).toEqual(before);
  });
});
