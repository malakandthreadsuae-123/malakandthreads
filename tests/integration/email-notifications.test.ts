import { afterAll, beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { resetRateLimit } from "@/lib/rate-limit";
import { createOrder, markOrderPaid, sendOrderPlacedEmails, setInternationalShippingFee, updateOrderStatus } from "@/lib/services/orders";
import { _resetEmailTransport, retryEmail, sendEmail } from "@/lib/email/mailer";
import * as cartItems from "@/app/api/cart/items/route";
import * as checkoutRoute from "@/app/api/checkout/route";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as adminOrderRoute from "@/app/api/admin/orders/[id]/route";
import * as adminPaymentRoute from "@/app/api/admin/orders/[id]/payment/route";
import * as adminNotesRoute from "@/app/api/admin/orders/[id]/notes/route";
import * as adminEmailRetryRoute from "@/app/api/admin/emails/[id]/retry/route";
import * as registerRoute from "@/app/api/auth/register/route";
import * as verifyEmailRoute from "@/app/api/auth/verify-email/route";
import * as resetPasswordRoute from "@/app/api/auth/reset-password/route";
import { consumeToken, sendPasswordReset, sendVerification } from "@/lib/services/auth";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";

const ctx = { params: Promise.resolve({}) } as never;
const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;
async function loginAdmin() {
  const a = await makeUser("super_admin", "Password123x");
  const r = await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx);
  expect(r.status).toBe(200);
}

// Mocked SMTP — no real email is ever sent from tests.
const { sendMail } = vi.hoisted(() => ({ sendMail: vi.fn() }));
vi.mock("nodemailer", () => ({ default: { createTransport: () => ({ sendMail }) } }));

const RUN = Date.now().toString(36);
// Production admin inbox — safe here because SMTP is mocked (nothing is really sent).
const ADMIN = "contact@malakandthreadsuae.com";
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
const sentTo = (to: string) => sendMail.mock.calls.map((c) => c[0]).filter((m) => m.to === to);
const logs = (orderId: string) => prisma.emailLog.findMany({ where: { orderId }, orderBy: { createdAt: "asc" } });

async function codOrder(email: string) {
  const p = await makeProduct({ price: 15000, stock: 10 });
  return createOrder({ input: checkoutInput({ email }), items: [{ variantId: p.variants[0].id, quantity: 2 }], userId: null, ip: null });
}

beforeAll(async () => {
  await baseSeed();
  process.env.ADMIN_NOTIFICATION_EMAIL = ADMIN;
});
beforeEach(() => {
  smtpOn();
  sendMail.mockReset();
  sendMail.mockResolvedValue({ messageId: "test" });
  resetCookies();
  for (const k of ["checkout", "cart", "admin-login", "register", "verify", "reset"]) resetRateLimit(`${k}:unknown`);
});
afterAll(() => {
  smtpOff();
  delete process.env.ADMIN_NOTIFICATION_EMAIL;
});

describe("new order emails", () => {
  it("checkout sends one admin alert and one 'order received' email to the customer", async () => {
    const customer = `buyer-${RUN}-1@example.test`;
    const p = await makeProduct({ price: 12000, stock: 5 });
    await cartItems.POST(jsonRequest("/api/cart/items", "POST", { variantId: p.variants[0].id, quantity: 1 }), undefined as never);
    const res = await checkoutRoute.POST(jsonRequest("/api/checkout", "POST", checkoutInput({ email: customer })), undefined as never);
    expect(res.status).toBe(201);
    const order = await prisma.order.findUniqueOrThrow({ where: { orderNumber: (await res.json()).data.orderNumber } });

    const [admin] = sentTo(ADMIN);
    expect(sentTo(ADMIN)).toHaveLength(1);
    expect(admin.subject).toContain(`New Order ${order.orderNumber}`);
    for (const part of [order.orderNumber, order.id, customer, order.phone, "Al Barsha", "Subtotal", "Delivery", "Total (AED)", "Cash on Delivery", "Unpaid", `/admin/orders/${order.id}`, p.name]) expect(admin.html).toContain(part);

    const [mine] = sentTo(customer);
    expect(sentTo(customer)).toHaveLength(1);
    expect(mine.subject).toBe("We Have Received Your Order – Malakand Threads");
    expect(mine.html).toContain("We have successfully received your order. Our team will review and confirm your order shortly.");
    expect(mine.html).toContain(order.orderNumber);
    expect(mine.html).toContain("Pending"); // current status — received, not yet confirmed

    expect((await logs(order.id)).map((l) => l.status)).toEqual(["SENT", "SENT"]);
  });

  it("no admin alert is sent to any default address when ADMIN_NOTIFICATION_EMAIL is not set", async () => {
    delete process.env.ADMIN_NOTIFICATION_EMAIL;
    try {
      const o = await codOrder(`buyer-${RUN}-0@example.test`);
      await sendOrderPlacedEmails(o.id);
      expect(sendMail.mock.calls.map((c) => c[0].to)).toEqual([o.email]); // only the customer
    } finally {
      process.env.ADMIN_NOTIFICATION_EMAIL = ADMIN;
    }
  });

  it("emails link to the official domain https://malakandthreadsuae.com", async () => {
    vi.stubEnv("NEXT_PUBLIC_SITE_URL", "https://malakandthreadsuae.com");
    try {
      const o = await codOrder(`buyer-${RUN}-d@example.test`);
      await sendOrderPlacedEmails(o.id);
      for (const m of sendMail.mock.calls.map((c) => c[0])) {
        expect(m.html).toContain("https://malakandthreadsuae.com/brand/logo-white.png");
        expect(m.html).toContain("contact@malakandthreadsuae.com");
        expect(m.html).not.toMatch(/malakandtradesuae|localhost/);
      }
    } finally {
      vi.unstubAllEnvs();
    }
  });

  it("placing-order emails are never sent twice for the same order", async () => {
    const o = await codOrder(`buyer-${RUN}-2@example.test`);
    await sendOrderPlacedEmails(o.id);
    await sendOrderPlacedEmails(o.id); // e.g. a retried request
    expect(sentTo(ADMIN).filter((m) => m.subject.includes(o.orderNumber))).toHaveLength(1);
    expect(sentTo(o.email)).toHaveLength(1);
  });
});

describe("status update emails", () => {
  it("confirmed, processing, shipped (with real tracking) and delivered each send the matching email", async () => {
    const o = await codOrder(`buyer-${RUN}-3@example.test`);
    await updateOrderStatus(o.id, { status: "CONFIRMED" }, { id: null });
    await updateOrderStatus(o.id, { status: "PROCESSING" }, { id: null });
    await updateOrderStatus(o.id, { status: "PACKED", notifyCustomer: false }, { id: null });
    await updateOrderStatus(o.id, { status: "SHIPPED", shipment: { courier: "Century Express", trackingNumber: "75337954", trackingUrl: null } }, { id: null });
    await updateOrderStatus(o.id, { status: "DELIVERED" }, { id: null });
    const mails = sentTo(o.email);
    expect(mails.map((m) => m.subject)).toEqual([
      "Your Order Has Been Confirmed – Malakand Threads",
      "Your Order Is Being Prepared – Malakand Threads",
      "Your Order Has Been Shipped – Malakand Threads",
      "Your Order Has Been Delivered – Malakand Threads",
    ]);
    expect(mails[2].html).toContain("Century Express");
    expect(mails[2].html).toContain("75337954");
    expect(mails[2].html).toContain(o.orderNumber);
    expect(sentTo(ADMIN)).toHaveLength(0); // the admin is only notified about NEW orders
  });

  it("a shipped email without courier details shows no invented tracking", async () => {
    const o = await codOrder(`buyer-${RUN}-4@example.test`);
    await updateOrderStatus(o.id, { status: "CONFIRMED", notifyCustomer: false }, { id: null });
    await updateOrderStatus(o.id, { status: "PACKED", notifyCustomer: false }, { id: null });
    await updateOrderStatus(o.id, { status: "SHIPPED" }, { id: null });
    const [m] = sentTo(o.email);
    expect(m.subject).toBe("Your Order Has Been Shipped – Malakand Threads");
    expect(m.html).not.toContain("Tracking number / AWB");
  });

  it("cancelled sends the cancellation email without claiming a refund for an unpaid order", async () => {
    const o = await codOrder(`buyer-${RUN}-5@example.test`);
    await updateOrderStatus(o.id, { status: "CANCELLED" }, { id: null });
    const [m] = sentTo(o.email);
    expect(m.subject).toBe("Your Order Has Been Cancelled – Malakand Threads");
    expect(m.html.toLowerCase()).not.toContain("refund");
  });

  it("the same status notification is never sent twice; 'notify customer' off sends nothing", async () => {
    const o = await codOrder(`buyer-${RUN}-6@example.test`);
    await updateOrderStatus(o.id, { status: "CONFIRMED" }, { id: null });
    await updateOrderStatus(o.id, { status: "CONFIRMED", shipment: { courier: "Century Express" } }, { id: null }); // details-only save
    const { orderStatusEmail } = await import("@/lib/email/templates");
    const { loadOrderEmailData } = await import("@/lib/services/orders");
    const data = (await loadOrderEmailData(o.id))!;
    expect(await sendEmail(orderStatusEmail(data, "CONFIRMED"), { orderId: o.id, dedupeKey: `order:${o.id}:customer:status:CONFIRMED` })).toBe("DUPLICATE");
    await updateOrderStatus(o.id, { status: "PROCESSING", notifyCustomer: false }, { id: null });
    expect(sentTo(o.email).map((m) => m.subject)).toEqual(["Your Order Has Been Confirmed – Malakand Threads"]);
  });
});

describe("online payment (Stripe webhook)", () => {
  it("duplicate payment webhooks send the payment email and the admin alert only once", async () => {
    const email = `buyer-${RUN}-7@example.test`;
    const p = await makeProduct({ price: 20000, stock: 3 });
    const o = await createOrder({ input: checkoutInput({ email, paymentMethod: "STRIPE" }), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
    expect(await markOrderPaid({ orderId: o.id, providerRef: `cs_${RUN}`, amount: o.total, currency: "aed" })).toBe(true);
    expect(await markOrderPaid({ orderId: o.id, providerRef: `cs_${RUN}`, amount: o.total, currency: "aed" })).toBe(false);
    expect(sentTo(email).map((m) => m.subject)).toEqual(["Payment Received – Your Order Is Confirmed – Malakand Threads"]);
    expect(sentTo(ADMIN).filter((m) => m.subject.includes(o.orderNumber))).toHaveLength(1);
  });
});

describe("reliability", () => {
  it("an email provider failure never undoes the order; the failure is logged and can be retried", async () => {
    sendMail.mockRejectedValue(Object.assign(new Error("550 mailbox unavailable for buyer@example.test"), { responseCode: 550 }));
    const customer = `buyer-${RUN}-8@example.test`;
    const p = await makeProduct({ price: 12000, stock: 5 });
    await cartItems.POST(jsonRequest("/api/cart/items", "POST", { variantId: p.variants[0].id, quantity: 1 }), undefined as never);
    const res = await checkoutRoute.POST(jsonRequest("/api/checkout", "POST", checkoutInput({ email: customer })), undefined as never);
    expect(res.status).toBe(201);
    const order = await prisma.order.findUniqueOrThrow({ where: { orderNumber: (await res.json()).data.orderNumber } });
    const failed = (await logs(order.id)).filter((l) => l.status === "FAILED");
    expect(failed).toHaveLength(2);
    expect(failed[0].error).not.toContain("buyer@example.test"); // addresses are masked in stored errors
    expect(failed[0].attempts).toBe(1); // permanent (5xx) errors are not retried in a loop

    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    expect(await retryEmail(failed[0].id)).toBe("SENT");
    expect(await prisma.emailLog.findUniqueOrThrow({ where: { id: failed[0].id } })).toMatchObject({ status: "SENT", html: null });
  });

  it("temporary SMTP errors are retried automatically", async () => {
    sendMail.mockRejectedValueOnce(Object.assign(new Error("timeout"), { code: "ETIMEDOUT" })).mockRejectedValueOnce(Object.assign(new Error("421 try later"), { responseCode: 421 })).mockResolvedValue({ messageId: "ok" });
    const o = await codOrder(`buyer-${RUN}-9@example.test`);
    await updateOrderStatus(o.id, { status: "CONFIRMED" }, { id: null });
    const [log] = (await logs(o.id)).filter((l) => l.template === "order_confirmed");
    expect(log).toMatchObject({ status: "SENT", attempts: 3 });
  });

  it("missing SMTP credentials: nothing is sent, nothing throws, the email is recorded for later", async () => {
    smtpOff();
    const o = await codOrder(`buyer-${RUN}-10@example.test`);
    await expect(sendOrderPlacedEmails(o.id)).resolves.toBeUndefined();
    await expect(updateOrderStatus(o.id, { status: "CONFIRMED" }, { id: null })).resolves.toMatchObject({ status: "CONFIRMED" });
    expect(sendMail).not.toHaveBeenCalled();
    expect((await logs(o.id)).every((l) => l.status === "LOGGED")).toBe(true);
  });

  it("an invalid recipient address is recorded as INVALID and not sent", async () => {
    expect(await sendEmail({ to: "not-an-email", subject: "x", html: "<p>x</p>", text: "x", template: "test" })).toBe("INVALID");
    expect(await sendEmail({ to: "   ", subject: "x", html: "<p>x</p>", text: "x", template: "test" })).toBe("INVALID");
    expect(sendMail).not.toHaveBeenCalled();
  });
});

describe("admin dashboard flow (real API routes)", () => {
  it("changing the status in the admin panel emails the customer; the email log separates customer and admin emails", async () => {
    await loginAdmin();
    const o = await codOrder(`buyer-${RUN}-11@example.test`);
    await sendOrderPlacedEmails(o.id);
    const r = await adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${o.id}`, "PATCH", { status: "CONFIRMED", notifyCustomer: true }), idCtx(o.id));
    expect(r.status).toBe(200);
    expect(sentTo(o.email).map((m) => m.subject)).toEqual(["We Have Received Your Order – Malakand Threads", "Your Order Has Been Confirmed – Malakand Threads"]);
    const rows = await logs(o.id);
    expect(rows.map((l) => [l.template, l.to, l.status])).toEqual([
      ["order_cod", o.email, "SENT"],
      ["admin_new_order", ADMIN, "SENT"],
      ["order_confirmed", o.email, "SENT"],
    ]);
    expect(new Set(rows.map((l) => l.dedupeKey)).size).toBe(3); // each notification is separately identifiable
  });

  it("unrelated order edits (payment recorded, internal note, delivery-fee change, shipment details) send no status emails", async () => {
    await loginAdmin();
    const o = await codOrder(`buyer-${RUN}-12@example.test`);
    await updateOrderStatus(o.id, { status: "CONFIRMED", notifyCustomer: false }, { id: null });
    sendMail.mockClear();
    expect((await adminPaymentRoute.POST(jsonRequest(`/api/admin/orders/${o.id}/payment`, "POST", { status: "PAID" }), idCtx(o.id))).status).toBe(200);
    expect((await adminNotesRoute.POST(jsonRequest(`/api/admin/orders/${o.id}/notes`, "POST", { note: "Customer asked to deliver after 6pm" }), idCtx(o.id))).status).toBe(201);
    // same status + courier details only (e.g. tracking added later)
    expect((await adminOrderRoute.PATCH(jsonRequest(`/api/admin/orders/${o.id}`, "PATCH", { status: "CONFIRMED", shipment: { courier: "Century Express" } }), idCtx(o.id))).status).toBe(200);
    // international order: confirming the delivery fee is not a status change
    const p = await makeProduct({ price: 15000, stock: 5 });
    const intl = await createOrder({
      input: checkoutInput({ email: `buyer-${RUN}-13@example.test`, country: "GB", emirate: null, region: "Greater Manchester", postalCode: "M1 1AA", city: "Manchester", area: "", phone: "+44 7700 900123", paymentMethod: "INVOICE" }),
      items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null,
    });
    await setInternationalShippingFee(intl.id, 6000, { id: null });
    expect(sendMail).not.toHaveBeenCalled();
  });

  it("refunded orders notify the customer once", async () => {
    const o = await codOrder(`buyer-${RUN}-14@example.test`);
    for (const status of ["CONFIRMED", "PACKED", "SHIPPED", "DELIVERED"] as const) await updateOrderStatus(o.id, { status, notifyCustomer: false }, { id: null });
    await updateOrderStatus(o.id, { status: "REFUNDED", restock: false }, { id: null });
    const mails = sentTo(o.email);
    expect(mails.map((m) => m.subject)).toEqual(["Your Refund Has Been Processed – Malakand Threads"]);
  });

  it("the admin Retry button re-sends a failed email; a sent email cannot be re-sent", async () => {
    await loginAdmin();
    sendMail.mockRejectedValue(Object.assign(new Error("535 auth failed"), { responseCode: 535 }));
    const o = await codOrder(`buyer-${RUN}-15@example.test`);
    await sendOrderPlacedEmails(o.id);
    const [failed] = (await logs(o.id)).filter((l) => l.template === "admin_new_order");
    expect(failed).toMatchObject({ status: "FAILED", to: ADMIN });
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    const r = await adminEmailRetryRoute.POST(jsonRequest(`/api/admin/emails/${failed.id}/retry`, "POST", {}), idCtx(failed.id));
    expect((await r.json()).data.result).toBe("SENT");
    expect(sentTo(ADMIN)).toHaveLength(1);
    const again = await adminEmailRetryRoute.POST(jsonRequest(`/api/admin/emails/${failed.id}/retry`, "POST", {}), idCtx(failed.id));
    expect(again.status).toBe(409);
  });

  it("the Retry endpoint requires an admin session", async () => {
    const row = await prisma.emailLog.create({ data: { to: "x@example.test", subject: "x", template: "test", status: "FAILED", html: "<p>x</p>" } });
    const r = await adminEmailRetryRoute.POST(jsonRequest(`/api/admin/emails/${row.id}/retry`, "POST", {}), idCtx(row.id));
    expect([401, 403]).toContain(r.status);
    expect(sendMail).not.toHaveBeenCalled();
  });
});

describe("sign-in-link emails (security: links are never stored, never retried)", () => {
  /** The link exactly as the person receives it (taken from the mocked SMTP send, never from the database). */
  const linkSentTo = (to: string, path: RegExp) => {
    const m = sentTo(to).at(-1);
    const href = m?.html.match(/href="([^"]+)"/g)?.map((h: string) => h.slice(6, -1).replace(/&amp;/g, "&")).find((u: string) => path.test(u));
    expect(href, "link in the sent email").toBeTruthy();
    return new URL(href!).searchParams.get("token")!;
  };
  /** No database copy of the email may contain the token (EmailLog html/text/error/subject). */
  const expectNotStored = async (to: string, template: string, token: string) => {
    const rows = await prisma.emailLog.findMany({ where: { to, template } });
    expect(rows.length).toBeGreaterThan(0);
    for (const r of rows) {
      expect(r.html).toBeNull();
      expect(r.text).toBeNull();
      expect(JSON.stringify(r)).not.toContain(token);
    }
  };

  it("welcome email: sent with a working verification link that is not persisted", async () => {
    const email = `new-${RUN}@example.test`;
    const res = await registerRoute.POST(jsonRequest("/api/auth/register", "POST", { name: "New Buyer", email, password: "Password123x" }), ctx);
    expect(res.status).toBeLessThan(300);
    const token = linkSentTo(email, /\/account\/verify-email\?token=/);
    await expectNotStored(email, "welcome", token);
    expect((await verifyEmailRoute.POST(jsonRequest("/api/auth/verify-email", "POST", { token }), ctx)).status).toBe(200); // link still works
  });

  it("verify-email: link sent and working, not persisted", async () => {
    const u = await makeUser("customer");
    await sendVerification({ id: u.id, email: u.email, name: u.name });
    const token = linkSentTo(u.email, /\/account\/verify-email\?token=/);
    await expectNotStored(u.email, "verify_email", token);
    await expect(consumeToken(token, "EMAIL_VERIFY")).resolves.toBe(u.id);
  });

  it("customer password reset: link sent and working, not persisted", async () => {
    const u = await makeUser("customer");
    await sendPasswordReset(u.email);
    const token = linkSentTo(u.email, /\/account\/reset-password\?token=/);
    await expectNotStored(u.email, "password_reset", token);
    expect((await resetPasswordRoute.POST(jsonRequest("/api/auth/reset-password", "POST", { token, password: "NewPassword456x" }), ctx)).status).toBe(200);
  });

  it("staff (admin) password reset: link sent and working, not persisted", async () => {
    const a = await makeUser("super_admin");
    await sendPasswordReset(a.email, true);
    const token = linkSentTo(a.email, /\/admin\/reset-password\?token=/);
    await expectNotStored(a.email, "password_reset", token);
    await expect(consumeToken(token, "PASSWORD_RESET")).resolves.toBe(a.id);
  });

  it("a failed or unsent sign-in email keeps no copy, hides the token in the error, and cannot be retried", async () => {
    await loginAdmin();
    const u = await makeUser("customer");
    sendMail.mockImplementation(async (m: { html: string }) => {
      throw Object.assign(new Error(`550 rejected: ${m.html.match(/https?:\/\/[^"]+token=[^"&]+/)?.[0]}`), { responseCode: 550 });
    });
    await sendPasswordReset(u.email);
    const [row] = await prisma.emailLog.findMany({ where: { to: u.email, template: "password_reset" } });
    expect(row).toMatchObject({ status: "FAILED", html: null, text: null });
    expect(row.error).toContain("token=<hidden>");
    const r = await adminEmailRetryRoute.POST(jsonRequest(`/api/admin/emails/${row.id}/retry`, "POST", {}), idCtx(row.id));
    expect(r.status).toBe(409);
    expect((await r.json()).error.code).toBe("NOT_RETRYABLE");
    expect(await retryEmail(row.id)).toBe("DUPLICATE"); // service level too: nothing is re-sent

    smtpOff(); // SMTP not configured: recorded as "not sent", still without a copy
    const v = await makeUser("customer");
    await sendVerification({ id: v.id, email: v.email, name: v.name });
    expect(await prisma.emailLog.findFirst({ where: { to: v.email, template: "verify_email" } })).toMatchObject({ status: "LOGGED", html: null, text: null });
  });

  it("order emails keep their copy and stay retryable", async () => {
    sendMail.mockRejectedValue(Object.assign(new Error("timeout"), { code: "ETIMEDOUT" }));
    const o = await codOrder(`buyer-${RUN}-16@example.test`);
    await sendOrderPlacedEmails(o.id);
    const [row] = (await logs(o.id)).filter((l) => l.template === "order_cod");
    expect(row.status).toBe("FAILED");
    expect(row.html).toContain(o.orderNumber);
    sendMail.mockReset();
    sendMail.mockResolvedValue({ messageId: "ok" });
    expect(await retryEmail(row.id)).toBe("SENT");
  });
});
