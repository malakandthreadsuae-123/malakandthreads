import Link from "next/link";
import { pageAdmin, type SP } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import type { Prisma } from "@/generated/prisma/client";
import { formatDateTime } from "@/lib/utils";
import { deliveryRegionLabel, emirateLabel, ORDER_STATUS_LABELS, type OrderStatusValue } from "@/lib/constants";
import { centuryConfig } from "@/lib/courier/century";
import { CENTURY, CENTURY_COUNTRY, COURIER_ELIGIBLE_STATUSES, courierStats } from "@/lib/services/courier";
import { AdminPagination, adminBtnOutline, adminInput, Card, NoAccess, PageHeader, StatTile, StatusBadge, Table } from "@/components/admin/ui";
import { CourierTestButton } from "@/components/admin/courier-test-button";

export const metadata = { title: "Courier" };

const TABS = [
  { key: "", label: "All shipments" },
  { key: "awaiting", label: "Awaiting booking" },
  { key: "booked", label: "Booked" },
  { key: "delivered", label: "Delivered" },
  { key: "failed", label: "Failed" },
  { key: "uncertain", label: "Needs checking" },
] as const;
const PER_PAGE = 25;

export default async function CourierPage({ searchParams }: { searchParams: SP }) {
  const admin = await pageAdmin(PERMISSIONS.ORDERS_READ);
  if (!admin) return <NoAccess />;
  const sp = await searchParams;
  const tab = TABS.some((t) => t.key === sp.tab) ? String(sp.tab) : "";
  const q = String(sp.q ?? "").trim().slice(0, 80);
  const page = Math.max(1, Number(sp.page) || 1);
  const cfg = centuryConfig();
  const stats = await courierStats();

  let where: Prisma.OrderWhereInput;
  if (tab === "awaiting") {
    where = {
      status: { in: COURIER_ELIGIBLE_STATUSES },
      NOT: { paymentMethod: "STRIPE", paymentStatus: { not: "PAID" } },
      OR: [{ shipment: null }, { shipment: { consignmentNumber: null } }],
    };
  } else {
    const sw: Prisma.ShipmentWhereInput = { provider: CENTURY };
    if (tab === "booked") sw.bookingStatus = "BOOKED";
    if (tab === "delivered") Object.assign(sw, { bookingStatus: "BOOKED", courierStatus: "Delivered" });
    if (tab === "failed") sw.bookingStatus = "FAILED";
    if (tab === "uncertain") sw.bookingStatus = { in: ["UNCERTAIN", "REQUESTING"] };
    where = { shipment: sw };
  }
  if (q) {
    const search: Prisma.OrderWhereInput = {
      OR: [{ orderNumber: { contains: q } }, { fullName: { contains: q } }, { city: { contains: q } }, { phone: { contains: q } }, { shipment: { consignmentNumber: { contains: q } } }],
    };
    where = { AND: [where, search] };
  }

  const [total, rows] = await Promise.all([
    prisma.order.count({ where }),
    prisma.order.findMany({
      where,
      orderBy: { createdAt: "desc" },
      skip: (page - 1) * PER_PAGE,
      take: PER_PAGE,
      select: {
        id: true,
        orderNumber: true,
        fullName: true,
        city: true,
        emirate: true,
        country: true,
        region: true,
        status: true,
        shipment: { select: { provider: true, consignmentNumber: true, bookingStatus: true, courierStatus: true, lastTrackedAt: true, providerEnv: true, lastError: true } },
      },
    }),
  ]);
  const params = { tab: tab || undefined, q: q || undefined };
  const attention = stats.uncertain + stats.requesting;

  return (
    <div>
      <PageHeader title="Courier" description="Century Express shipments booked from orders" actions={cfg.ok ? <CourierTestButton /> : undefined} />

      <Card className="mb-6">
        <div className="flex flex-wrap items-center gap-x-6 gap-y-2 text-[13.5px]">
          <span>
            <span className="text-muted">Courier provider:</span> <strong>Century Express</strong>
          </span>
          <span>
            <span className="text-muted">Environment:</span>{" "}
            {cfg.ok ? (
              <strong className={cfg.config.env === "live" ? "text-success" : "text-warning"}>{cfg.config.env === "live" ? "LIVE" : "UAT (test — not real deliveries)"}</strong>
            ) : (
              <strong className="text-danger">Not configured</strong>
            )}
          </span>
          <span>
            <span className="text-muted">Country:</span> {CENTURY_COUNTRY}
          </span>
        </div>
        {!cfg.ok && <p className="mt-2 text-[13px] text-muted">{cfg.reason}</p>}
      </Card>

      <div className="mb-6 grid gap-3 sm:grid-cols-3 xl:grid-cols-6">
        <StatTile label="Total shipments" value={stats.total} />
        <StatTile label="Awaiting booking" value={stats.awaiting} hint="eligible orders" tone={stats.awaiting ? "warning" : undefined} />
        <StatTile label="Booked" value={stats.booked} />
        <StatTile label="Delivered" value={stats.delivered} hint="Century status: Delivered" tone="success" />
        <StatTile label="Failed requests" value={stats.failed} tone={stats.failed ? "danger" : undefined} />
        <StatTile label="Needs checking" value={attention} hint="unclear outcome" tone={attention ? "warning" : undefined} />
      </div>

      {stats.byStatus.length > 0 && (
        <p className="mb-4 flex flex-wrap gap-2 text-[12.5px]">
          <span className="text-muted">Latest Century statuses:</span>
          {stats.byStatus.map((b) => (
            <span key={b.status} className="rounded bg-sand px-2 py-0.5">
              {b.status} · {b.count}
            </span>
          ))}
        </p>
      )}

      <nav className="mb-4 flex flex-wrap gap-1.5 text-[12.5px]" aria-label="Filter shipments">
        {TABS.map((t) => (
          <Link key={t.key} href={t.key ? `/admin/courier?tab=${t.key}` : "/admin/courier"} className={`rounded border px-3 py-1.5 ${tab === t.key ? "border-charcoal bg-charcoal text-ivory" : "border-line bg-white"}`}>
            {t.label}
          </Link>
        ))}
      </nav>
      <form className="mb-5 flex gap-2" role="search">
        {tab && <input type="hidden" name="tab" value={tab} />}
        <input name="q" defaultValue={q} placeholder="Consignment #, order #, customer, city, phone…" className={adminInput} aria-label="Search shipments" />
        <button className={adminBtnOutline}>Search</button>
      </form>

      <Table headers={["Consignment", "Order", "Customer", "City", "Country", "Booking", "Courier status", "Last tracking update"]} empty={!rows.length}>
        {rows.map((o) => {
          const s = o.shipment?.provider === CENTURY ? o.shipment : null;
          return (
            <tr key={o.id} className="border-t border-line align-top">
              <td className="px-3 py-2.5 font-mono text-[13px]">
                {s?.consignmentNumber ?? <span className="font-sans text-muted">—</span>}
                {s?.providerEnv === "uat" && s.consignmentNumber && <span className="ml-1 rounded bg-warning/15 px-1 font-sans text-[10px] text-warning">UAT</span>}
              </td>
              <td className="px-3 py-2.5">
                <Link href={`/admin/orders/${o.id}`} className="font-medium hover:underline">{o.orderNumber}</Link>
                <span className="block text-[11.5px] text-muted">{ORDER_STATUS_LABELS[o.status as OrderStatusValue]}</span>
              </td>
              <td className="px-3 py-2.5">{o.fullName}</td>
              <td className="px-3 py-2.5">
                {o.city}
                <span className="block text-[11.5px] text-muted">{deliveryRegionLabel(o)}</span>
              </td>
              <td className="px-3 py-2.5 text-[12px]">{CENTURY_COUNTRY}</td>
              <td className="px-3 py-2.5">
                {s?.bookingStatus ? <StatusBadge status={s.bookingStatus} /> : <span className="text-[12px] text-muted">Not booked</span>}
                {s && s.bookingStatus !== "BOOKED" && s.lastError && (
                  <span className="mt-1 block max-w-[220px] truncate text-[11px] text-danger" title={s.lastError}>{s.lastError}</span>
                )}
              </td>
              <td className="px-3 py-2.5">{s?.courierStatus ?? <span className="text-muted">—</span>}</td>
              <td className="px-3 py-2.5 text-[12.5px]">{s?.lastTrackedAt ? formatDateTime(s.lastTrackedAt) : <span className="text-muted">—</span>}</td>
            </tr>
          );
        })}
      </Table>
      <AdminPagination basePath="/admin/courier" params={params} page={page} totalPages={Math.max(1, Math.ceil(total / PER_PAGE))} />

      <Card title="What this integration can do" className="mt-8">
        <ul className="list-disc space-y-1 pl-5 text-[13px]">
          <li>Book a consignment from an order (AddConsignmentAPI) — once per order.</li>
          <li>Read the latest consignment status (getconsignmentstatus) and store it.</li>
          <li>Not in Century&rsquo;s documented API: pickup scheduling, cancellation, labels/PDFs, rate quotes, COD settlement or webhooks. Century Express must supply documentation before these can be added.</li>
        </ul>
      </Card>
    </div>
  );
}
