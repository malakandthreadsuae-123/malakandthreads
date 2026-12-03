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
export async function refreshStoredEmail(row: { template: string; orderId: string | null }): Promise<{ subject: string; html: string; text: string } | "BLOCKED" | null> {
  const status = TRACKING_EMAIL_TEMPLATES[row.template];
  if (!status) return null;
  if (!row.orderId) return "BLOCKED";
  const data = await loadOrderEmailData(row.orderId);
  if (!data) return "BLOCKED";
  const history = await prisma.orderStatusHistory.findFirst({ where: { orderId: row.orderId, status }, orderBy: { createdAt: "desc" }, select: { note: true } });
  const msg = orderStatusEmail(data, status, history?.note ?? null);
  return { subject: msg.subject, html: msg.html, text: msg.text };
}
