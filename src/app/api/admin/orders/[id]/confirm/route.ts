import { z } from "zod";
import { handler, limit, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { audit } from "@/lib/audit";
import { updateOrderStatus } from "@/lib/services/orders";
import { confirmCourierSchema, confirmOrderAndBook } from "@/lib/services/courier";

const bodySchema = z.object({
  notifyCustomer: z.boolean().optional().default(true),
  /** Courier details for the automatic Century booking (null when the order cannot be booked, e.g. international). */
  courier: confirmCourierSchema.nullable().optional(),
});

/**
 * POST /api/admin/orders/:id/confirm — confirm the order, then book Century Express once.
 * Always answers 200 once the order is confirmed; `booking.status` says what happened with the courier
 * (BOOKED / FAILED / UNKNOWN / IN_PROGRESS / SKIPPED). Never retries a booking automatically.
 */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  limit(req, "order-confirm", 30, 60_000);
  const { id } = await params;
  const body = await parseJson(req, bodySchema);
  const actor = { id: admin.id, name: admin.name };
  const result = await confirmOrderAndBook(id, body.courier ?? null, { notifyCustomer: body.notifyCustomer }, actor, (orderId, upd, a) => updateOrderStatus(orderId, upd, a));
  await audit(admin.id, "order.confirm", "order", id, {
    alreadyConfirmed: result.alreadyConfirmed,
    booking: result.booking.status,
    consignmentNumber: result.booking.status === "BOOKED" ? result.booking.consignmentNumber : null,
  });
  return ok(result);
});
