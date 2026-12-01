import Link from "next/link";
import type { Prisma } from "@/generated/prisma/client";
import { pageAdmin, type SP } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import { formatDateTime } from "@/lib/utils";
import { emailConfigured } from "@/lib/email/mailer";
import { AUDIENCE_LABELS, EMAIL_STATUS_LABELS, EMAIL_STATUS_TONE, emailAudience, emailTypeLabel, isRetryable, templatesFor, type EmailAudience } from "@/lib/email/labels";
import { AdminPagination, adminBtnOutline, adminInput, NoAccess, PageHeader, Table } from "@/components/admin/ui";
import { EmailRetryButton } from "@/components/admin/email-history";

export const metadata = { title: "Email log" };

const PER_PAGE = 50;
const STATUSES = ["SENT", "FAILED", "LOGGED", "INVALID", "PENDING"];

/** Every email the store tried to send: customer order emails, admin new-order alerts, status updates and account/contact emails. */
export default async function EmailLogPage({ searchParams }: { searchParams: SP }) {
  const admin = await pageAdmin(PERMISSIONS.ORDERS_READ);
  if (!admin) return <NoAccess />;
  const canWrite = admin.permissions.includes(PERMISSIONS.ORDERS_WRITE);
  const sp = await searchParams;
  const page = Math.max(1, Number(sp.page) || 1);
  const status = typeof sp.status === "string" && STATUSES.includes(sp.status) ? sp.status : "";
  const type = typeof sp.type === "string" && sp.type in AUDIENCE_LABELS ? (sp.type as EmailAudience) : "";
  const q = typeof sp.q === "string" ? sp.q.trim().slice(0, 100) : "";

  const where: Prisma.EmailLogWhereInput = {
    ...(status ? { status } : {}),
    ...(type ? { template: { in: templatesFor(type) } } : {}),
    ...(q ? { OR: [{ to: { contains: q } }, { subject: { contains: q } }] } : {}),
  };
  const [total, rows, failed] = await Promise.all([
    prisma.emailLog.count({ where }),
    prisma.emailLog.findMany({
      where,
      orderBy: { createdAt: "desc" },
      skip: (page - 1) * PER_PAGE,
      take: PER_PAGE,
      // no message bodies — only what was sent, to whom and the outcome
      select: { id: true, to: true, subject: true, template: true, status: true, error: true, attempts: true, orderId: true, createdAt: true, sentAt: true },
    }),
    prisma.emailLog.count({ where: { status: "FAILED" } }),
  ]);
  const orderIds = [...new Set(rows.map((r) => r.orderId).filter((x): x is string => Boolean(x)))];
  const orders = orderIds.length ? await prisma.order.findMany({ where: { id: { in: orderIds } }, select: { id: true, orderNumber: true } }) : [];
  const orderNo = new Map(orders.map((o) => [o.id, o.orderNumber]));

  return (
    <div>
      <PageHeader title="Email log" description="Every email the store sent or tried to send — order emails to customers, new-order alerts to you, status updates and account emails." />
      {!emailConfigured() && (
        <p className="mb-4 rounded border border-[#f1d9a6] bg-[#fff8e8] px-4 py-3 text-[13px]">
          <strong>Email sending is not configured on this server</strong> (SMTP_HOST / SMTP_USER / SMTP_PASSWORD). Emails are recorded as “Not sent” — once SMTP is set and the app restarted, use <em>Retry</em> to send them.
        </p>
      )}
      {failed > 0 && !status && (
        <p className="mb-4 text-[13px]">
          <Link href="/admin/emails?status=FAILED" className="font-medium text-danger underline">{failed} failed {failed === 1 ? "email" : "emails"}</Link> — open to see the reason and retry.
        </p>
      )}
      <form className="mb-4 flex flex-wrap gap-2" role="search">
        <select name="type" defaultValue={type} className={`${adminInput} w-auto`} aria-label="Email type">
          <option value="">All types</option>
          {Object.entries(AUDIENCE_LABELS).map(([k, v]) => <option key={k} value={k}>{v}</option>)}
        </select>
        <select name="status" defaultValue={status} className={`${adminInput} w-auto`} aria-label="Status">
          <option value="">All statuses</option>
          {STATUSES.map((s) => <option key={s} value={s}>{EMAIL_STATUS_LABELS[s]}</option>)}
        </select>
        <input name="q" defaultValue={q} placeholder="Recipient or subject…" className={`${adminInput} min-w-[220px] flex-1`} aria-label="Search emails" />
        <button className={adminBtnOutline}>Filter</button>
      </form>
      <Table headers={["When", "Type", "Recipient", "Subject", "Order", "Status", ""]} empty={!rows.length}>
        {rows.map((r) => (
          <tr key={r.id} className="align-top">
            <td className="whitespace-nowrap px-4 py-2 text-[12px]">{formatDateTime(r.sentAt ?? r.createdAt)}</td>
            <td className="px-4 py-2 text-[12px]">
              {emailTypeLabel(r.template)}
              <br />
              <span className="text-muted">{AUDIENCE_LABELS[emailAudience(r.template) ?? "admin-other"]}</span>
            </td>
            <td className="break-all px-4 py-2 text-[12px]">{r.to}</td>
            <td className="max-w-[260px] px-4 py-2 text-[12px]">{r.subject}</td>
            <td className="whitespace-nowrap px-4 py-2 text-[12px]">
              {r.orderId ? <Link href={`/admin/orders/${r.orderId}`} className="underline">{orderNo.get(r.orderId) ?? "Order"}</Link> : <span className="text-muted">—</span>}
            </td>
            <td className="px-4 py-2 text-[12px]">
              <span className={`rounded px-2 py-0.5 text-[11px] font-medium ${EMAIL_STATUS_TONE[r.status] ?? "bg-sand text-charcoal"}`}>{EMAIL_STATUS_LABELS[r.status] ?? r.status}</span>
              {r.attempts > 1 && <span className="ml-1 text-muted">· {r.attempts} attempts</span>}
              {r.error && r.status !== "SENT" && <p className="mt-1 max-w-[260px] break-words text-[11.5px] text-danger">{r.error}</p>}
            </td>
            <td className="px-4 py-2">{canWrite && isRetryable(r.status, r.template) && <EmailRetryButton emailId={r.id} />}</td>
          </tr>
        ))}
      </Table>
      <AdminPagination basePath="/admin/emails" params={sp} page={page} totalPages={Math.ceil(total / PER_PAGE)} />
    </div>
  );
}
