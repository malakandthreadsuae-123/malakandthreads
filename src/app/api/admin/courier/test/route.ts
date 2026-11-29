import { ApiError, handler, limit, ok, requireAdmin } from "@/lib/api";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { CenturyError, testCenturyConnection } from "@/lib/courier/century";

/** POST /api/admin/courier/test — checks Century Express login only (no booking). Never returns the token. */
export const POST = handler(async (req) => {
  await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  limit(req, "courier-test", 10, 60_000);
  try {
    const r = await testCenturyConnection();
    return ok({ env: r.env, message: `Connected to Century Express (${r.env.toUpperCase()}).` });
  } catch (e) {
    if (e instanceof CenturyError) throw new ApiError(e.code === "NOT_CONFIGURED" ? 400 : 502, `COURIER_${e.code}`, e.message);
    throw e;
  }
});
