import { z } from "zod";
import { handler, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { audit } from "@/lib/audit";
import { linkCenturyConsignment } from "@/lib/services/courier";

/** POST /api/admin/orders/:id/courier/link { consignmentNumber } — attach an existing, verified consignment instead of booking again. */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  const { id } = await params;
  const { consignmentNumber } = await parseJson(req, z.object({ consignmentNumber: z.string().trim().min(3).max(40) }));
  const s = await linkCenturyConsignment(id, consignmentNumber, { id: admin.id, name: admin.name });
  await audit(admin.id, "order.courier_link", "order", id, { consignmentNumber: s.consignmentNumber });
  return ok({ consignmentNumber: s.consignmentNumber });
});
