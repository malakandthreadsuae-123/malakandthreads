import { handler, limit, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { audit } from "@/lib/audit";
import { bookCenturyShipment, centuryBookingSchema } from "@/lib/services/courier";

/** POST /api/admin/orders/:id/courier — books a Century Express consignment (once per order). */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  limit(req, "courier-book", 30, 60_000);
  const { id } = await params;
  const body = await parseJson(req, centuryBookingSchema);
  const s = await bookCenturyShipment(id, body, { id: admin.id, name: admin.name });
  await audit(admin.id, "order.courier_book", "order", id, { provider: s.provider, env: s.providerEnv, consignmentNumber: s.consignmentNumber });
  return ok({ consignmentNumber: s.consignmentNumber, env: s.providerEnv, bookedAt: s.bookedAt }, { status: 201 });
});
