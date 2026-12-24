import type { OrderStatusValue } from "@/lib/constants";

/**
 * What the admin order page offers for an order's payment. This only decides what is SHOWN; the server re-checks every rule
 * (payment eligibility, live Stripe verification), so hiding or showing something here can never bypass it.
 *
 * Refund modes for a Stripe order marked Refunded:
 *  - "choose":           payment is PAID — the admin picks "refund the card automatically" (default) or confirms a refund made by hand.
 *  - "already-refunded": Stripe's signed webhook reported a FULL refund — only the order status is left; the card is never refunded again.
 *  - "complete-partial": Stripe reported only a PARTIAL refund — never a completed refund; only the online refund (which refunds the
 *                        remainder and is verified live with Stripe) can complete it, so there is no manual confirmation.
 *  - "manual":           every other order (e.g. cash on delivery) — the admin confirms a refund made by hand.
 */
export type RefundMode = "choose" | "already-refunded" | "complete-partial" | "manual";

export function refundMode(paymentMethod: string, paymentStatus: string): RefundMode {
  if (paymentMethod !== "STRIPE") return "manual";
  if (paymentStatus === "REFUNDED") return "already-refunded";
  if (paymentStatus === "PARTIALLY_REFUNDED") return "complete-partial";
  return "choose";
}

/** The `refundOnline` value to send: it is never true for an already-refunded payment, and always true for a partial one (no manual route). */
export function refundOnlineFor(paymentMethod: string, paymentStatus: string, checkbox: boolean): boolean {
  const m = refundMode(paymentMethod, paymentStatus);
  if (paymentMethod !== "STRIPE") return false;
  if (m === "already-refunded") return false;
  if (m === "complete-partial") return true;
  return paymentStatus === "PAID" ? checkbox : false;
}

/** The status choices to offer, given the allowed transitions of the current status. */
export function statusChoices(transitions: OrderStatusValue[], paymentMethod: string, paymentStatus: string): OrderStatusValue[] {
  if (paymentMethod === "STRIPE") {
    if (paymentStatus === "PAID") return transitions;
    // A refund state set by Stripe's webhook only ever opens the REFUNDED completion (and cancelling); everything else still needs a confirmed payment.
    if (paymentStatus === "REFUNDED" || paymentStatus === "PARTIALLY_REFUNDED") return transitions.filter((s) => s === "CANCELLED" || s === "REFUNDED");
    return transitions.filter((s) => s === "CANCELLED");
  }
  return transitions.filter((s) => s !== "REFUNDED" || paymentStatus === "PAID");
}
