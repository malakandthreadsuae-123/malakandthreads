import { z } from "zod";
import { ApiError, handler, limit, ok, parseJson, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { requestMeta } from "@/lib/auth/session";
import { revertShippedToPackingComplete } from "@/lib/services/orders";

/**
 * POST /api/admin/orders/:id/revert-packing { confirm: true, reason } — recovery for a SHIPPED order that was never booked.
 * SUPER ADMIN ONLY (enforced here; the button is also hidden from other roles). Sends no customer email.
 */
export const POST = handler<{ params: Promise<{ id: string }> }>(async (req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  if (admin.role.key !== "super_admin") throw new ApiError(403, "FORBIDDEN", "Only a Super Admin can move a shipped order back to Packing Complete");
  limit(req, "order-revert", 20, 60_000);
  const { id } = await params;
  const body = await parseJson(req, z.object({
    confirm: z.literal(true, { message: "Confirmation is required" }),
    reason: z.string().trim().min(5, "Explain why (at least 5 characters)").max(300),
  }));
  const meta = await requestMeta().catch(() => ({ ip: null as string | null }));
  await revertShippedToPackingComplete(id, { id: admin.id, name: admin.name }, body.reason, meta.ip);
  return ok({ reverted: true });
});
