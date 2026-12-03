import { z } from "zod";
import { ApiError, handler, limit, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { requestMeta } from "@/lib/auth/session";
import { discardUatTestBooking } from "@/lib/services/courier";

/**
 * POST /api/admin/orders/:id/courier/discard-test { confirm: true } — discard a UAT TEST booking.
 * SUPER ADMIN ONLY (enforced here on the server; the button is also hidden from other roles).
 * Refuses LIVE shipments. Nothing is deleted; the audit entry with a full snapshot is written in the same
 * database transaction as the clearing, so there is never a discard without its audit record.
 */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  if (admin.role.key !== "super_admin") throw new ApiError(403, "FORBIDDEN", "Only a Super Admin can discard a test booking");
  limit(req, "courier-discard", 20, 60_000);
  const { id } = await params;
  await parseJson(req, z.object({ confirm: z.literal(true, { message: "Confirmation is required to discard a test booking" }) }));
  const meta = await requestMeta().catch(() => ({ ip: null as string | null }));
  const snapshot = await discardUatTestBooking(id, { id: admin.id, name: admin.name }, meta.ip);
  return ok({ discarded: true, consignmentNumber: snapshot.consignmentNumber });
});
