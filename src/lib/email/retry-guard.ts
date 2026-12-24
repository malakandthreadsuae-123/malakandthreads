import "server-only";
import { prisma } from "@/lib/db";
import type { OrderStatusValue } from "@/lib/constants";
import { loadOrderEmailData } from "@/lib/services/orders";
import { orderStatusEmail } from "@/lib/email/templates";

/**
 * Customer emails that carry courier / tracking details, and the order status each one announces.
 * (Drift is guarded by a test: orderStatusEmail(data, status).template must equal the key.)
 */
export const TRACKING_EMAIL_TEMPLATES: Record<string, OrderStatusValue> = {
  order_shipped: "SHIPPED",
  order_out_for_delivery: "OUT_FOR_DELIVERY",
};

/**
 * A stored email copy can be days old. For emails that carry courier details, the stored text must never be re-sent
 * as is: it could hold the consignment number of a UAT TEST booking written before the store was switched to LIVE
 * (or a number that has since been discarded). Instead the message is rebuilt from the order's CURRENT data, which
 * applies the same rules as a fresh email (UAT consignments are hidden from customers unless the store runs in UAT).
 * The admin's note for that status change is taken from the order history.
 *
 * Returns the refreshed message, null when the template carries no courier details (stored copy is fine),
 * or "BLOCKED" when the courier details cannot be re-checked (the email is then not sent).
 */
export async function refreshStoredEmail(row: { id?: string; template: string; orderId: string | null; createdAt?: Date; dedupeKey?: string | null }): Promise<{ subject: string; html: string; text: string } | "BLOCKED" | null> {
  const status = TRACKING_EMAIL_TEMPLATES[row.template];
  if (!status) return null;
  if (!row.orderId) return "BLOCKED";
  if (status === "SHIPPED" && !(await shippedEmailStillCurrent(row as { id?: string; orderId: string; template: string; createdAt?: Date }))) return "BLOCKED";
  const data = await loadOrderEmailData(row.orderId);
  if (!data) return "BLOCKED";
  const history = await prisma.orderStatusHistory.findFirst({ where: { orderId: row.orderId, status }, orderBy: { createdAt: "desc" }, select: { note: true } });
  // an email written for a recovery generation (key ends ":r1", ":r2" …) keeps its "sent too early earlier" wording when rebuilt
  // ...but only if the customer really did receive an earlier shipping notice (otherwise the correction would mislead).
  const afterRecovery =
    status === "SHIPPED" &&
    /:status:SHIPPED:r[0-9]+$/.test(row.dedupeKey ?? "") &&
    (await prisma.emailLog.count({ where: { orderId: row.orderId, template: row.template, status: "SENT", ...(row.id ? { id: { not: row.id } } : {}), ...(row.createdAt ? { createdAt: { lt: row.createdAt } } : {}) } })) > 0;
  const msg = orderStatusEmail(data, status, history?.note ?? null, { afterRecovery });
  return { subject: msg.subject, html: msg.html, text: msg.text };
}

/**
 * A stored "shipped" email may only be re-sent while it is still true and still needed:
 *  - the order must still be shipped (or beyond) — after a Super Admin recovery to Packing Complete it is NOT, so a
 *    failed email from before the recovery can never announce a dispatch that did not happen;
 *  - no NEWER shipped email for the order may already be sent or in flight (the genuine second dispatch after a recovery),
 *    so an older retry never duplicates it.
 * Limit: the check and the send are separate steps, so a dispatch that happens within the few milliseconds between them
 * can still produce two accurate (rebuilt from current data) emails. It can never produce a false one with stale details.
 */
async function shippedEmailStillCurrent(row: { id?: string; orderId: string; template: string; createdAt?: Date }) {
  const order = await prisma.order.findUnique({ where: { id: row.orderId }, select: { status: true } });
  if (!order || !["SHIPPED", "OUT_FOR_DELIVERY", "DELIVERED"].includes(order.status)) return false;
  if (row.id && row.createdAt) {
    const newer = await prisma.emailLog.count({ where: { orderId: row.orderId, template: row.template, id: { not: row.id }, createdAt: { gt: row.createdAt }, status: { in: ["SENT", "PENDING"] } } });
    if (newer > 0) return false;
  }
  return true;
}
