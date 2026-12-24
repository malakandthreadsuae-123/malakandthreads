import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { _resetEmailTransport, retryEmail } from "@/lib/email/mailer";
import { createOrder, revertShippedToPackingComplete, updateOrderStatusDetailed } from "@/lib/services/orders";
import { PREMATURE_SHIPPING_NOTICE } from "@/lib/email/templates";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { resetRateLimit } from "@/lib/rate-limit";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";

// Mocked SMTP: no real email is sent. No Century request is made anywhere in this file.
const { sendMail } = vi.hoisted(() => ({ sendMail: vi.fn() }));
vi.mock("nodemailer", () => ({ default: { createTransport: () => ({ sendMail }) } }));

const ctx = { params: Promise.resolve({}) } as never;
const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
const smtp = (on: boolean) => {
  process.env.SMTP_HOST = on ? "smtp.example.test" : "";
  process.env.SMTP_USER = on ? "store@example.test" : "";
  process.env.SMTP_PASSWORD = on ? "test-password" : "";
  _resetEmailTransport();
};
// the notice contains an apostrophe-free sentence; compare on the escaped-safe first words
const NOTICE_HEAD = PREMATURE_SHIPPING_NOTICE.slice(0, 60);

let adminId: string;
async function login() {
  resetCookies();
  resetRateLimit("admin-login:unknown");
  const a = await makeUser("super_admin", "Password123x");
  adminId = a.id;
  expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
}
async function packedOrder() {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `aud-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test` }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "PACKED" } });
  return o;
}
const patch = (id: string, body: Record<string, unknown>) => adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${id}`, "PATCH", { notifyCustomer: true, ...body }), idCtx(id));
const BLANK = { courier: "", trackingNumber: "", trackingUrl: "", estimatedDelivery: "" };
const audits = (id: string, action: string) => prisma.adminAuditLog.findMany({ where: { entityId: id, action }, orderBy: { createdAt: "asc" } });
const shippedRows = (orderId: string) => prisma.emailLog.findMany({ where: { orderId, template: "order_shipped" }, orderBy: { createdAt: "asc" } });
const htmls = () => sendMail.mock.calls.map((c) => String(c[0].html));

beforeAll(async () => {
  await baseSeed();
});
beforeEach(async () => {
  sendMail.mockReset();
  sendMail.mockResolvedValue({ messageId: "ok" });
  smtp(true);
  await login();
});
afterEach(() => smtp(false));

describe("audit: only real changes are recorded", () => {
  it("a real status change writes one order.status entry with the true previous status", async () => {
    const o = await packedOrder();
    expect((await patch(o.id, { status: "SHIPPED", shipment: BLANK })).status).toBe(200);
    const a = await audits(o.id, "order.status");
    expect(a).toHaveLength(1);
    expect(a[0].details).toMatchObject({ from: "PACKED", to: "SHIPPED" });
    expect(await audits(o.id, "order.shipment_update")).toHaveLength(0); // all-blank details are not a change
  });

  it("re-submitting the same status with the same details adds no audit entries, history or timestamps changes", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier: "Aramex", trackingNumber: "ARX1" } });
    const before = {
      status: (await audits(o.id, "order.status")).length,
      update: (await audits(o.id, "order.shipment_update")).length,
      history: await prisma.orderStatusHistory.count({ where: { orderId: o.id } }),
      shipment: await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } }),
    };
    for (let i = 0; i < 3; i++) expect((await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier: "Aramex", trackingNumber: "ARX1" } })).status).toBe(200);
    expect((await audits(o.id, "order.status")).length).toBe(before.status);
    expect((await audits(o.id, "order.shipment_update")).length).toBe(before.update);
    expect(await prisma.orderStatusHistory.count({ where: { orderId: o.id } })).toBe(before.history);
    const after = await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } });
    expect(after.shippedAt).toEqual(before.shipment.shippedAt); // not reset by a re-save
    expect(sendMail).toHaveBeenCalledTimes(1);
  });

  it("an actual shipment-detail change is audited separately as order.shipment_update (with old and new values), not as a status change", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier: "Aramex", trackingNumber: "ARX1" } });
    const statusBefore = (await audits(o.id, "order.status")).length;
    expect((await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier: "Aramex", trackingNumber: "ARX2", estimatedDelivery: "Friday" } })).status).toBe(200);
    expect((await audits(o.id, "order.status")).length).toBe(statusBefore);
    const u = await audits(o.id, "order.shipment_update");
    expect(u).toHaveLength(2); // the first one came with the initial shipping details
    expect(u[1].details).toMatchObject({ status: "SHIPPED", changes: { trackingNumber: { from: "ARX1", to: "ARX2" }, estimatedDelivery: { from: null, to: "Friday" } } });
    expect((u[1].details as { changes: Record<string, unknown> }).changes).not.toHaveProperty("courier"); // unchanged fields are not listed
    expect(u[1].userId).toBe(adminId);
  });

  it("existing audit entries are preserved", async () => {
    const o = await packedOrder();
    await prisma.adminAuditLog.create({ data: { userId: adminId, action: "order.status", entity: "order", entityId: o.id, details: { from: "PENDING", to: "CONFIRMED" } } });
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    const a = await audits(o.id, "order.status");
    expect(a).toHaveLength(2);
    expect(a[0].details).toMatchObject({ from: "PENDING", to: "CONFIRMED" });
  });

  it("simultaneous identical updates: one status change, one audit entry, one email", async () => {
    const o = await packedOrder();
    const rs = await Promise.all([1, 2, 3].map(() => patch(o.id, { status: "SHIPPED", shipment: BLANK })));
    expect(rs.every((r) => r.status === 200 || r.status === 409)).toBe(true);
    const a = await audits(o.id, "order.status");
    expect(a).toHaveLength(1);
    expect(a[0].details).toMatchObject({ from: "PACKED", to: "SHIPPED" });
    expect(await shippedRows(o.id)).toHaveLength(1);
    expect(sendMail).toHaveBeenCalledTimes(1);
  });

  it("an invalid transition still fails and writes no audit entry", async () => {
    const o = await packedOrder();
    expect((await patch(o.id, { status: "CONFIRMED" })).status).toBe(409);
    expect(await audits(o.id, "order.status")).toHaveLength(0);
  });
});

describe("customer email after a recovery", () => {
  const recover = (id: string) => revertShippedToPackingComplete(id, { id: adminId, name: "Super" }, "Never handed to a courier");

  it("the first shipping notice is normal; recovery sends nothing; the genuine dispatch explains the earlier notice was premature", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    expect(htmls()).toHaveLength(1);
    expect(htmls()[0]).not.toContain(NOTICE_HEAD);
    expect(String(sendMail.mock.calls[0][0].subject)).not.toMatch(/^Update:/);
    const firstRow = (await shippedRows(o.id))[0];

    sendMail.mockClear();
    await recover(o.id);
    expect(sendMail).not.toHaveBeenCalled(); // recovery itself never emails

    expect((await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier: "Aramex", trackingNumber: "ARX9" } })).status).toBe(200);
    expect(sendMail).toHaveBeenCalledTimes(1);
    const html = htmls()[0];
    expect(html).toContain(NOTICE_HEAD);
    expect(html).toContain("ARX9"); // real courier details still included
    expect(html).not.toMatch(/handed over|handed to/i); // never claims a physical handover just because SHIPPED was selected
    expect(html).toContain(o.orderNumber);
    expect(String(sendMail.mock.calls[0][0].subject)).toMatch(/^Update: Your Order Has Been Shipped/);
    const rows = await shippedRows(o.id);
    expect(rows).toHaveLength(2);
    expect(rows[0]).toMatchObject({ id: firstRow.id, status: "SENT", dedupeKey: `order:${o.id}:customer:status:SHIPPED` }); // history untouched
    expect(rows[1].dedupeKey).toBe(`order:${o.id}:customer:status:SHIPPED:r1`);
  });

  it("repeated updates after the recovery never send the correction twice", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    await recover(o.id);
    await Promise.all([1, 2, 3].map(() => patch(o.id, { status: "SHIPPED", shipment: BLANK })));
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    expect(sendMail).toHaveBeenCalledTimes(2); // original + one correction
    expect(htmls().filter((h) => h.includes(NOTICE_HEAD))).toHaveLength(1);
  });

  it("a failed correction email is retried with the same correction wording, exactly once", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    await recover(o.id);
    sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    const failed = (await shippedRows(o.id))[1];
    expect(failed.status).toBe("FAILED");
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    expect(await retryEmail(failed.id)).toBe("SENT");
    expect(sendMail).toHaveBeenCalledTimes(1);
    expect(htmls()[0]).toContain(NOTICE_HEAD);
    expect(await retryEmail(failed.id)).toBe("DUPLICATE");
    expect(sendMail).toHaveBeenCalledTimes(1);
  });

  it("an old failed notice from before the recovery is still never sent (retry guard preserved)", async () => {
    const o = await packedOrder();
    sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    const old = (await shippedRows(o.id))[0];
    await recover(o.id);
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    expect(await retryEmail(old.id)).toBe("FAILED");
    expect(sendMail).not.toHaveBeenCalled();
  });

  it("other status emails are unchanged (no correction wording, plain keys)", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    await recover(o.id);
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    await patch(o.id, { status: "DELIVERED" });
    const delivered = await prisma.emailLog.findFirstOrThrow({ where: { orderId: o.id, template: "order_delivered" } });
    expect(delivered.dedupeKey).toBe(`order:${o.id}:customer:status:DELIVERED`);
    expect(htmls().filter((h) => h.includes(NOTICE_HEAD))).toHaveLength(1);
  });
});

describe("concurrency: conditional, serialised order updates", () => {
  const audited = (id: string) => audits(id, "order.status");

  it("two different simultaneous transitions: one wins, the other gets a clear 409, and the audit shows one true transition", async () => {
    const o = await packedOrder();
    const rs = await Promise.all([
      patch(o.id, { status: "SHIPPED", expectedStatus: "PACKED", shipment: BLANK }),
      patch(o.id, { status: "CANCELLED", expectedStatus: "PACKED" }),
    ]);
    const codes = rs.map((r) => r.status).sort();
    expect(codes).toEqual([200, 409]);
    const loser = rs.find((r) => r.status === 409)!;
    expect(((await loser.json()) as { error: { code: string } }).error.code).toBe("STATUS_CHANGED");
    const a = await audited(o.id);
    expect(a).toHaveLength(1);
    expect(a[0].details).toMatchObject({ from: "PACKED" });
    const final = (await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status;
    expect((a[0].details as { to: string }).to).toBe(final);
    expect(await prisma.orderStatusHistory.count({ where: { orderId: o.id, status: final } })).toBe(1);
  });

  it("without an expected status the updates are serialised, so every audit entry records the true previous status", async () => {
    const o = await packedOrder();
    await Promise.all([patch(o.id, { status: "SHIPPED", shipment: BLANK }), patch(o.id, { status: "CANCELLED" })]);
    const a = await audited(o.id);
    const chain = a.map((x) => x.details as { from: string; to: string });
    expect(chain[0].from).toBe("PACKED");
    for (let i = 1; i < chain.length; i++) expect(chain[i].from).toBe(chain[i - 1].to); // no impossible transition recorded
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe(chain.at(-1)!.to);
  });

  it("an admin whose page is out of date is refused, and nothing is changed", async () => {
    const o = await packedOrder();
    const r = await patch(o.id, { status: "SHIPPED", expectedStatus: "PROCESSING", shipment: BLANK });
    expect(r.status).toBe(409);
    expect(((await r.json()) as { error: { code: string } }).error.code).toBe("STATUS_CHANGED");
    expect((await prisma.order.findUniqueOrThrow({ where: { id: o.id } })).status).toBe("PACKED");
    expect(await audited(o.id)).toHaveLength(0);
    expect(sendMail).not.toHaveBeenCalled();
  });

  it("the conditional update is a second line of defence: if the status moved anyway, nothing is committed", async () => {
    const o = await packedOrder();
    const real = prisma.$transaction.bind(prisma);
    const spy = vi.spyOn(prisma, "$transaction").mockImplementation(((fn: (tx: unknown) => unknown, opts?: unknown) =>
      (real as (f: unknown, o?: unknown) => unknown)((tx: Record<string, unknown>) => fn(new Proxy(tx, { get: (t, k) => (k === "order" ? new Proxy(t.order as object, { get: (ot, ok) => (ok === "updateMany" ? async () => ({ count: 0 }) : (ot as Record<string, unknown>)[ok as string]) }) : t[k as string]) })), opts)) as never);
    try {
      await expect(updateOrderStatusDetailed(o.id, { status: "SHIPPED", shipment: { courier: "Aramex", trackingNumber: "ARX1" } }, { id: adminId })).rejects.toMatchObject({ status: 409, code: "CONFLICT" });
    } finally {
      spy.mockRestore();
    }
    expect(await prisma.shipment.count({ where: { orderId: o.id } })).toBe(0);
    expect(await prisma.orderStatusHistory.count({ where: { orderId: o.id, status: "SHIPPED" } })).toBe(0);
    expect(sendMail).not.toHaveBeenCalled();
  });

  async function shippedWith(courier: string, trackingNumber: string) {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: { ...BLANK, courier, trackingNumber } });
    sendMail.mockClear();
    return o;
  }
  const BASE = { ...BLANK, courier: "Aramex", trackingNumber: "ARX1" };

  it("simultaneous edits of DIFFERENT shipment fields: both are kept (a stale copy never overwrites the other change)", async () => {
    const o = await shippedWith("Aramex", "ARX1");
    const rs = await Promise.all([
      patch(o.id, { status: "SHIPPED", shipmentBase: BASE, shipment: { ...BASE, trackingNumber: "ARX2" } }),
      patch(o.id, { status: "SHIPPED", shipmentBase: BASE, shipment: { ...BASE, estimatedDelivery: "Friday" } }),
    ]);
    expect(rs.map((r) => r.status)).toEqual([200, 200]);
    expect(await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).toMatchObject({ courier: "Aramex", trackingNumber: "ARX2", estimatedDelivery: "Friday" });
    expect(await audits(o.id, "order.shipment_update")).toHaveLength(3); // initial details + two real edits
    expect(sendMail).not.toHaveBeenCalled();
  });

  it("simultaneous edits of the SAME field: one is saved, the other is refused with a clear 409 (nothing silently lost)", async () => {
    const o = await shippedWith("Aramex", "ARX1");
    const rs = await Promise.all([
      patch(o.id, { status: "SHIPPED", shipmentBase: BASE, shipment: { ...BASE, trackingNumber: "ARX2" } }),
      patch(o.id, { status: "SHIPPED", shipmentBase: BASE, shipment: { ...BASE, trackingNumber: "ARX3" } }),
    ]);
    expect(rs.map((r) => r.status).sort()).toEqual([200, 409]);
    const loser = rs.find((r) => r.status === 409)!;
    expect(((await loser.json()) as { error: { code: string } }).error.code).toBe("SHIPMENT_CHANGED");
    const winner = rs.findIndex((r) => r.status === 200) === 0 ? "ARX2" : "ARX3";
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).trackingNumber).toBe(winner);
  });

  it("without a baseline (older callers) the provided fields are written as before", async () => {
    const o = await shippedWith("Aramex", "ARX1");
    expect((await patch(o.id, { status: "SHIPPED", shipment: { ...BASE, trackingNumber: "ARX5" } })).status).toBe(200);
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).trackingNumber).toBe("ARX5");
  });
});

describe("correction email is sent only when the earlier shipping notice really reached the customer", () => {
  const recover = (id: string) => revertShippedToPackingComplete(id, { id: adminId, name: "Super" }, "Never handed to a courier");
  async function secondDispatchHtml(setup: "sent" | "failed" | "pending" | "absent") {
    const o = await packedOrder();
    if (setup === "failed") sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
    await patch(o.id, { status: "SHIPPED", notifyCustomer: setup !== "absent", shipment: BLANK });
    if (setup === "pending") await prisma.emailLog.updateMany({ where: { orderId: o.id, template: "order_shipped" }, data: { status: "PENDING" } });
    await recover(o.id);
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    return { o, calls: sendMail.mock.calls.map((c) => ({ subject: String(c[0].subject), html: String(c[0].html) })) };
  }

  it("earlier notice SENT: neutral correction, no handover claim", async () => {
    const { calls } = await secondDispatchHtml("sent");
    expect(calls).toHaveLength(1);
    expect(calls[0].html).toContain(NOTICE_HEAD);
    expect(calls[0].subject).toMatch(/^Update:/);
    expect(calls[0].html).not.toMatch(/handed over|handed to|genuinely/i);
  });

  for (const setup of ["failed", "pending", "absent"] as const) {
    it(`earlier notice ${setup.toUpperCase()}: a normal shipping email with no correction, still under the recovery-generation key`, async () => {
      const { o, calls } = await secondDispatchHtml(setup);
      expect(calls).toHaveLength(1);
      expect(calls[0].html).not.toContain(NOTICE_HEAD);
      expect(calls[0].subject).not.toMatch(/^Update:/);
      expect((await shippedRows(o.id)).at(-1)!.dedupeKey).toBe(`order:${o.id}:customer:status:SHIPPED:r1`);
    });
  }

  it("retrying a failed correction keeps the correction only while the earlier notice is still SENT", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    await recover(o.id);
    sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    const failed = (await shippedRows(o.id))[1];
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    expect(await retryEmail(failed.id)).toBe("SENT");
    expect(htmls()[0]).toContain(NOTICE_HEAD);
  });

  it("historical email rows are never modified by a correction", async () => {
    const o = await packedOrder();
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    const before = (await shippedRows(o.id))[0];
    await recover(o.id);
    await patch(o.id, { status: "SHIPPED", shipment: BLANK });
    expect((await shippedRows(o.id))[0]).toEqual(before);
  });
});
