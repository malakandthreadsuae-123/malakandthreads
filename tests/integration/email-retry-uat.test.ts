import { afterEach, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { prisma } from "@/lib/db";
import { _resetEmailTransport, retryEmail, retryFailedEmails, sendEmail } from "@/lib/email/mailer";
import { createOrder, loadOrderEmailData } from "@/lib/services/orders";
import { orderStatusEmail } from "@/lib/email/templates";
import { TRACKING_EMAIL_TEMPLATES } from "@/lib/email/retry-guard";
import { baseSeed, checkoutInput, makeProduct } from "../helpers/fixtures";

// Mocked SMTP — no real email is ever sent from tests. No Century request is made.
const { sendMail } = vi.hoisted(() => ({ sendMail: vi.fn() }));
vi.mock("nodemailer", () => ({ default: { createTransport: () => ({ sendMail }) } }));

const smtp = (on: boolean) => {
  process.env.SMTP_HOST = on ? "smtp.example.test" : "";
  process.env.SMTP_USER = on ? "store@example.test" : "";
  process.env.SMTP_PASSWORD = on ? "test-password" : "";
  _resetEmailTransport();
};
const goLive = () => {
  vi.stubEnv("CENTURY_API_ENV", "live");
  vi.stubEnv("CENTURY_LIVE_CONFIRMED", "true");
  vi.stubEnv("CENTURY_LIVE_USERNAME", "mock-live-user");
  vi.stubEnv("CENTURY_LIVE_PASSWORD", "mock-live-pass");
};

async function orderWithShipment(env: "uat" | "live" | null) {
  const p = await makeProduct({ price: 15000, stock: 10 });
  const o = await createOrder({ input: checkoutInput({ email: `retry-${Date.now()}-${Math.random().toString(36).slice(2, 6)}@example.test` }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  await prisma.order.update({ where: { id: o.id }, data: { status: "SHIPPED" } }); // a shipped email is only re-sent while the order is really shipped
  const num = String(70_000_000 + Math.floor(Math.random() * 9_999_999));
  if (env !== null) await prisma.shipment.create({ data: { orderId: o.id, provider: "CENTURY", providerEnv: env, bookingStatus: "BOOKED", consignmentNumber: num, courier: "Century Express", trackingNumber: num, bookedAt: new Date() } });
  return { o, num };
}

/** Stores a SHIPPED email exactly as it was composed at that time (store in UAT), then leaves it as FAILED. */
async function failedShippedEmail(orderId: string, note: string | null) {
  smtp(false);
  await prisma.orderStatusHistory.create({ data: { orderId, status: "SHIPPED", note } });
  const msg = orderStatusEmail((await loadOrderEmailData(orderId))!, "SHIPPED", note);
  await sendEmail(msg, { orderId });
  const row = await prisma.emailLog.findFirstOrThrow({ where: { orderId, template: "order_shipped" } });
  await prisma.emailLog.update({ where: { id: row.id }, data: { status: "FAILED", error: "smtp down" } });
  smtp(true);
  return row.id;
}
const sentHtml = () => sendMail.mock.calls.map((c) => String(c[0].html)).join("\n");

beforeAll(async () => {
  await baseSeed();
});
beforeEach(() => {
  sendMail.mockReset();
  sendMail.mockResolvedValue({ messageId: "ok" });
});
afterEach(() => {
  vi.unstubAllEnvs();
  smtp(false);
});

describe("retrying stored emails never resends old UAT courier details", () => {
  it("the email types that carry courier details match the real templates", async () => {
    const { o } = await orderWithShipment(null);
    const data = (await loadOrderEmailData(o.id))!;
    for (const [template, status] of Object.entries(TRACKING_EMAIL_TEMPLATES)) expect(orderStatusEmail(data, status).template).toBe(template);
  });

  it("a SHIPPED email written while the store was in UAT is rebuilt without the test number after switching to LIVE", async () => {
    const { o, num } = await orderWithShipment("uat");
    const id = await failedShippedEmail(o.id, "Handed to the courier today");
    // the stored copy really does contain the UAT number (the store was in UAT when it was written)
    expect((await prisma.emailLog.findUniqueOrThrow({ where: { id } })).html).toContain(num);
    goLive();
    expect(await retryEmail(id)).toBe("SENT");
    expect(sendMail).toHaveBeenCalledTimes(1);
    expect(sentHtml()).not.toContain(num);
    expect(sentHtml()).toContain("Handed to the courier today"); // the admin's note is preserved
    expect(sentHtml()).toContain(o.orderNumber);
  });

  it("the stored copy is refreshed too, so the stale number is gone from the log even if sending fails", async () => {
    const { o, num } = await orderWithShipment("uat");
    const id = await failedShippedEmail(o.id, null);
    goLive();
    sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable"), { responseCode: 550 }));
    expect(await retryEmail(id)).toBe("FAILED");
    const row = await prisma.emailLog.findUniqueOrThrow({ where: { id } });
    expect(row.html).not.toContain(num);
    expect(row.text ?? "").not.toContain(num);
  });

  it("a discarded UAT booking's number is not resent either", async () => {
    const { o, num } = await orderWithShipment("uat");
    const id = await failedShippedEmail(o.id, null);
    await prisma.shipment.update({ where: { orderId: o.id }, data: { provider: null, providerEnv: null, bookingStatus: null, consignmentNumber: null, trackingNumber: null, courier: null } });
    expect(await retryEmail(id)).toBe("SENT");
    expect(sentHtml()).not.toContain(num);
  });

  it("normal retries still work: a LIVE consignment is included, and non-courier emails are re-sent from their stored copy", async () => {
    goLive();
    const { o, num } = await orderWithShipment("live");
    const id = await failedShippedEmail(o.id, null);
    expect(await retryEmail(id)).toBe("SENT");
    expect(sentHtml()).toContain(num);
    expect(await prisma.emailLog.findUniqueOrThrow({ where: { id } })).toMatchObject({ status: "SENT", html: null });

    sendMail.mockClear();
    smtp(false);
    await sendEmail({ to: "someone@example.test", subject: "Plain notice", html: "<p>hello stored copy</p>", text: "hello", template: "contact_reply" }, { orderId: o.id });
    const plain = await prisma.emailLog.findFirstOrThrow({ where: { orderId: o.id, template: "contact_reply" } });
    await prisma.emailLog.update({ where: { id: plain.id }, data: { status: "FAILED" } });
    smtp(true);
    expect(await retryEmail(plain.id)).toBe("SENT");
    expect(sentHtml()).toContain("hello stored copy"); // unchanged: sent exactly as stored
  });

  it("the scheduled retry job goes through the same protection", async () => {
    const { o, num } = await orderWithShipment("uat");
    const id = await failedShippedEmail(o.id, null);
    goLive();
    await retryFailedEmails(5000);
    expect((await prisma.emailLog.findUniqueOrThrow({ where: { id } })).status).toBe("SENT");
    expect(sentHtml()).not.toContain(num);
  });

  it("if the order's details cannot be re-checked, the courier email is NOT sent", async () => {
    smtp(false);
    await sendEmail({ to: "x@example.test", subject: "Shipped", html: "<p>tracking 123456789</p>", text: "tracking 123456789", template: "order_shipped" }); // no orderId: cannot be validated
    const row = await prisma.emailLog.findFirstOrThrow({ where: { template: "order_shipped", orderId: null }, orderBy: { createdAt: "desc" } });
    await prisma.emailLog.update({ where: { id: row.id }, data: { status: "FAILED" } });
    smtp(true);
    expect(await retryEmail(row.id)).toBe("FAILED");
    expect(sendMail).not.toHaveBeenCalled();
    expect(await prisma.emailLog.findUniqueOrThrow({ where: { id: row.id } })).toMatchObject({ status: "FAILED", attempts: 1 });
  });
});
