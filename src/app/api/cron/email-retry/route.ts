import { timingSafeEqual } from "node:crypto";
import { ApiError, handler, ok } from "@/lib/api";
import { retryFailedEmails } from "@/lib/email/mailer";

/**
 * POST /api/cron/email-retry — retries emails that failed because of a temporary SMTP problem.
 * Optional: call it every 10–15 minutes from a Hostinger cron job with the header
 *   Authorization: Bearer <CRON_SECRET>
 * Disabled (404) until CRON_SECRET is set on the server.
 */
export const POST = handler(async (req) => {
  const secret = process.env.CRON_SECRET || "";
  if (secret.length < 24) throw new ApiError(404, "NOT_FOUND", "Not found");
  const given = Buffer.from((req.headers.get("authorization") || "").replace(/^Bearer\s+/i, ""));
  const want = Buffer.from(secret);
  if (given.length !== want.length || !timingSafeEqual(given, want)) throw new ApiError(401, "UNAUTHORIZED", "Unauthorized");
  return ok(await retryFailedEmails(20));
});
