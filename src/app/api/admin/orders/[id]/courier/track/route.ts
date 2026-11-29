import { handler, limit, ok, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { trackCenturyShipment } from "@/lib/services/courier";

/** POST /api/admin/orders/:id/courier/track — fetches and stores the latest Century Express status. */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  await requireAdmin(PERMISSIONS.ORDERS_READ);
  limit(req, "courier-track", 60, 60_000);
  const { id } = await params;
  const s = await trackCenturyShipment(id);
  return ok({ status: s.courierStatus, remark: s.courierStatusRemark, lastTrackedAt: s.lastTrackedAt });
});
