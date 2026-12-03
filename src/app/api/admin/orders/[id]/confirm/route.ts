import { z } from "zod";
import { handler, limit, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { audit } from "@/lib/audit";
import { updateOrderStatus } from "@/lib/services/orders";
import { confirmOrder } from "@/lib/services/courier";

const bodySchema = z.object({ notifyCustomer: z.boolean().optional().default(true) });

/**
 * POST /api/admin/orders/:id/confirm — confirm the order. This never books a courier:
 * Century Express is booked later, after the order is marked Packing Complete.
 */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  limit(req, "order-confirm", 30, 60_000);
  const { id } = await params;
  const body = await parseJson(req, bodySchema);
  const actor = { id: admin.id, name: admin.name };
  const result = await confirmOrder(id, { notifyCustomer: body.notifyCustomer }, actor, (orderId, upd, a) => updateOrderStatus(orderId, upd, a));
  await audit(admin.id, "order.confirm", "order", id, { alreadyConfirmed: result.alreadyConfirmed });
  return ok(result);
});
