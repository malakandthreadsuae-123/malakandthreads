import { ApiError, handler, ok, requireAdmin } from "@/lib/api";
import { prisma } from "@/lib/db";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { retryEmail } from "@/lib/email/mailer";
import { isAuthLinkEmail, isRetryable } from "@/lib/email/labels";
import { audit } from "@/lib/audit";

type Ctx = { params: Promise<{ id: string }> };

/** POST — re-send a FAILED (or not-yet-sent LOGGED) email from its stored copy. Admin only; never exposes SMTP settings. */
export const POST = handler<Ctx>(async (_req, { params }) => {
  const admin = await requireAdmin(PERMISSIONS.ORDERS_WRITE);
  const { id } = await params;
  const row = await prisma.emailLog.findUnique({ where: { id }, select: { id: true, status: true, template: true, orderId: true, html: true } });
  if (!row) throw new ApiError(404, "NOT_FOUND", "Email not found");
  if (isAuthLinkEmail(row.template))
    throw new ApiError(409, "NOT_RETRYABLE", "Verification and password-reset emails can't be re-sent for security. Ask the person to request a new link.");
  if (!isRetryable(row.status, row.template)) throw new ApiError(409, "NOT_RETRYABLE", "Only failed or unsent emails can be retried");
  if (!row.html) throw new ApiError(409, "NO_COPY", "No stored copy of this email — it cannot be re-sent");
  const result = await retryEmail(row.id);
  await audit(admin.id, "email.retry", "EmailLog", row.id, { template: row.template, orderId: row.orderId, result });
  return ok({ result });
});
