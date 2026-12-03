import { beforeAll, beforeEach, describe, expect, it, vi } from "vitest";
import { NextRequest } from "next/server";
import { jsonRequest, resetCookies } from "../helpers/request-context";
import { prisma } from "@/lib/db";
import { proxy } from "@/proxy";
import { resetRateLimit } from "@/lib/rate-limit";
import { baseSeed, checkoutInput, makeProduct, makeUser } from "../helpers/fixtures";
import { createOrder } from "@/lib/services/orders";
import * as adminLoginRoute from "@/app/api/admin/auth/login/route";
import * as discardRoute from "@/app/api/admin/orders/[id]/courier/discard-test/route";

/**
 * The real CSRF defence lives in the Next.js proxy (src/proxy.ts), which runs BEFORE a route handler.
 * These tests run the real proxy and then, only if it lets the request through, the real route handler.
 * No Century request is made anywhere.
 */
const HOST = "localhost:3000";
const ctx = { params: Promise.resolve({}) } as never;
const idCtx = (id: string) => ({ params: Promise.resolve({ id }) }) as never;

const proxied = (url: string, method: string, headers: Record<string, string>) => new NextRequest(`http://${HOST}${url}`, { method, headers: { host: HOST, "content-type": "application/json", ...headers } });
const blockedByProxy = async (res: Response) => res.status === 403 && ((await res.clone().json()) as { error?: { code?: string } }).error?.code === "CSRF";
const passedProxy = (res: Response) => res.status === 200 && res.headers.get("x-middleware-next") === "1";

/** Runs the proxy; only when it passes the request on does the real discard route run. */
async function through(orderId: string, headers: Record<string, string>) {
  const url = `/api/admin/orders/${orderId}/courier/discard-test`;
  const gate = await proxy(proxied(url, "POST", headers));
  if (!passedProxy(gate)) return { blocked: true as const, status: gate.status, csrf: await blockedByProxy(gate) };
  const r = await discardRoute.POST(jsonRequest(url, "POST", { confirm: true }), idCtx(orderId));
  return { blocked: false as const, status: r.status, csrf: false };
}

async function uatBookedOrder() {
  const p = await makeProduct({ price: 10000, stock: 5 });
  const o = await createOrder({ input: checkoutInput(), items: [{ variantId: p.variants[0].id, quantity: 1 }], userId: null, ip: null });
  const num = String(80_000_000 + Math.floor(Math.random() * 9_999_999));
  await prisma.shipment.create({ data: { orderId: o.id, provider: "CENTURY", providerEnv: "uat", bookingStatus: "BOOKED", consignmentNumber: num, courier: "Century Express", trackingNumber: num, bookedAt: new Date(), bookingAttempts: 1 } });
  return { o, num };
}

beforeAll(async () => {
  await baseSeed();
});
beforeEach(async () => {
  resetCookies();
  resetRateLimit("admin-login:unknown");
  resetRateLimit("courier-discard:unknown");
  const a = await makeUser("super_admin", "Password123x");
  expect((await adminLoginRoute.POST(jsonRequest("/api/admin/auth/login", "POST", { email: a.email, password: "Password123x" }), ctx)).status).toBe(200);
});

describe("discard-test endpoint behind the CSRF proxy", () => {
  it("a cross-site request (foreign Origin) is rejected by the proxy and nothing is discarded", async () => {
    const { o, num } = await uatBookedOrder();
    const r = await through(o.id, { origin: "https://evil.example" });
    expect(r).toMatchObject({ blocked: true, status: 403, csrf: true });
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).consignmentNumber).toBe(num);
    expect(await prisma.adminAuditLog.count({ where: { action: "order.courier_discard_uat", entityId: o.id } })).toBe(0);
  });

  it("a request flagged cross-site by the browser (no Origin) is rejected too", async () => {
    const { o, num } = await uatBookedOrder();
    expect(await through(o.id, { "sec-fetch-site": "cross-site" })).toMatchObject({ blocked: true, status: 403, csrf: true });
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).consignmentNumber).toBe(num);
  });

  it("a look-alike Origin host is not accepted", async () => {
    const { o } = await uatBookedOrder();
    for (const origin of ["http://localhost:3001", "http://localhost.evil.example", "http://evil.example:3000", "null"]) {
      expect(await through(o.id, { origin })).toMatchObject({ blocked: true, status: 403, csrf: true });
    }
  });

  it("an authorized same-origin request passes the proxy and the discard succeeds", async () => {
    const { o } = await uatBookedOrder();
    const r = await through(o.id, { origin: `http://${HOST}` });
    expect(r).toMatchObject({ blocked: false, status: 200 });
    expect((await prisma.shipment.findUniqueOrThrow({ where: { orderId: o.id } })).consignmentNumber).toBeNull();
    expect(await prisma.adminAuditLog.count({ where: { action: "order.courier_discard_uat", entityId: o.id } })).toBe(1);
  });

  it("existing CSRF rules are unchanged: other state-changing API routes still block foreign origins; GET and signed webhooks are not blocked", async () => {
    for (const path of ["/api/cart/items", "/api/admin/orders/x/courier", "/api/admin/orders/x/confirm", "/api/checkout"]) {
      expect(await blockedByProxy(await proxy(proxied(path, "POST", { origin: "https://evil.example" })))).toBe(true);
    }
    expect(passedProxy(await proxy(proxied("/api/orders/x", "GET", { origin: "https://evil.example" })))).toBe(true);
    expect(passedProxy(await proxy(proxied("/api/payments/webhooks/stripe", "POST", { origin: "https://stripe.example" })))).toBe(true);
    expect(passedProxy(await proxy(proxied("/api/cart/items", "POST", { origin: `http://${HOST}` })))).toBe(true);
  });
});
