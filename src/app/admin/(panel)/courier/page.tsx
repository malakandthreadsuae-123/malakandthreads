import Link from "next/link";
import { pageAdmin, type SP } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import type { Prisma } from "@/generated/prisma/client";
import { cn, formatDateTime } from "@/lib/utils";
import { ADMIN_ORDER_STATUS_LABELS, type OrderStatusValue } from "@/lib/constants";
import { centuryConfig } from "@/lib/courier/century";
import { CENTURY, CENTURY_COUNTRY, COURIER_ELIGIBLE_STATUSES, courierStats, envShipmentFilter } from "@/lib/services/courier";
import { AdminPagination, adminBtnOutline, adminInput, Card, MobileCard, MobileCards, NoAccess, PageHeader, PillTabs, StatTile, StatusBadge, Table } from "@/components/admin/ui";
import { CourierTestButton } from "@/components/admin/courier-test-button";
import { CourierTrackButton } from "@/components/admin/courier-track-button";

export const metadata = { title: "Century Express" };

const TABS = [
  { key: "", label: "All shipments" },
  { key: "awaiting", label: "Awaiting booking" },
  { key: "booked", label: "Booked" },
  { key: "delivered", label: "Delivered" },
  { key: "failed", label: "Failed" },
  { key: "uncertain", label: "Outcome unknown" },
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
  // Statistics and the list show ONE environment at a time: LIVE numbers never include UAT test bookings.
  const storeEnv = cfg.ok ? cfg.config.env : "live";
  const viewEnv: "uat" | "live" = sp.env === "uat" || sp.env === "live" ? sp.env : storeEnv;
  const stats = await courierStats(viewEnv);
  const link = (t?: string) => `/admin/courier?${new URLSearchParams({ ...(t ? { tab: t } : {}), env: viewEnv })}`;

  let where: Prisma.OrderWhereInput;
  if (tab === "awaiting") {
    where = {
      status: { in: COURIER_ELIGIBLE_STATUSES },
      NOT: { paymentMethod: "STRIPE", paymentStatus: { not: "PAID" } },
      OR: [{ shipment: null }, { shipment: { consignmentNumber: null } }],
    };
  } else {
    const sw: Prisma.ShipmentWhereInput = { provider: CENTURY, AND: [envShipmentFilter(viewEnv)] };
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
        shipment: { select: { provider: true, consignmentNumber: true, bookingStatus: true, courierStatus: true, lastTrackedAt: true, bookedAt: true, providerEnv: true, lastError: true } },
      },
    }),
  ]);
  const params = { tab: tab || undefined, q: q || undefined, env: viewEnv };
  const attention = stats.uncertain + stats.requesting;

  return (
    <div>
      <PageHeader title="Century Express" description="Courier bookings made from orders. Book a shipment from the order page; track it here or there." actions={cfg.ok ? <CourierTestButton /> : undefined} />

      <div className="mb-5 flex flex-wrap items-center gap-x-5 gap-y-2 rounded-xl border border-line bg-white px-4 py-3 text-[13.5px] shadow-[0_1px_2px_rgba(5,10,36,0.04)]">
        <span>
          <span className="text-muted">Connection:</span>{" "}
          {cfg.ok ? (
            <strong className={cfg.config.env === "live" ? "text-success" : "text-warning"}>{cfg.config.env === "live" ? "Live" : "UAT — test only, no real deliveries"}</strong>
          ) : (
            <strong className="text-danger">Not configured</strong>
          )}
        </span>
        <span><span className="text-muted">Delivers to:</span> {CENTURY_COUNTRY}</span>
        {!cfg.ok && <span className="w-full text-[13px] text-muted">{cfg.reason}</span>}
      </div>

      <div className="mb-4 flex flex-wrap items-center gap-3">
        <PillTabs label="Environment" items={[{ href: "/admin/courier?env=live", label: "LIVE shipments", active: viewEnv === "live" }, { href: "/admin/courier?env=uat", label: "UAT test shipments", active: viewEnv === "uat" }]} />
        <span className={`text-[12.5px] ${viewEnv === "uat" ? "font-medium text-warning" : "text-muted"}`}>{viewEnv === "live" ? "The numbers and list below are real LIVE bookings only." : "UAT test bookings only — not real deliveries."}</span>
      </div>

      <div className="mb-6 grid grid-cols-2 gap-3 lg:grid-cols-4">
        <Link href={link("awaiting")} className="rounded-xl transition hover:ring-2 hover:ring-primary/20"><StatTile label="Awaiting booking" value={stats.awaiting} hint="Confirmed orders without a consignment" tone={stats.awaiting ? "warning" : undefined} /></Link>
        <Link href={link("booked")} className="rounded-xl transition hover:ring-2 hover:ring-primary/20"><StatTile label="Booked" value={stats.booked} /></Link>
        <Link href={link("delivered")} className="rounded-xl transition hover:ring-2 hover:ring-primary/20"><StatTile label="Delivered" value={stats.delivered} hint="As reported by Century" tone="success" /></Link>
        <Link href={link(stats.failed ? "failed" : "uncertain")} className="rounded-xl transition hover:ring-2 hover:ring-primary/20"><StatTile label="Needs attention" value={stats.failed + attention} hint={`${stats.failed} failed · ${attention} unclear`} tone={stats.failed + attention ? "danger" : undefined} /></Link>
      </div>

      <PillTabs label="Filter shipments" items={TABS.map((t) => ({ href: link(t.key || undefined), label: t.label, active: tab === t.key }))} />
      <form className="mb-5 flex gap-2" role="search">
        {tab && <input type="hidden" name="tab" value={tab} />}
        <input type="hidden" name="env" value={viewEnv} />
        <input name="q" defaultValue={q} placeholder="Consignment #, order #, customer, city or phone" className={adminInput} aria-label="Search shipments" />
        <button className={adminBtnOutline}>Search</button>
      </form>

      <Table desktopOnly headers={["Consignment", "Order", "Customer", "Booking status", "Latest tracking status", "Booked", { label: "", className: "text-right" }]} empty={!rows.length} emptyText={q || tab ? "No shipments match." : "No courier bookings yet."}>
        {rows.map((o) => {
          const s = o.shipment?.provider === CENTURY ? o.shipment : null;
          return (
            <tr key={o.id} className="align-top">
              <td className="whitespace-nowrap px-4 py-3 font-mono text-[13px]">
                {s?.consignmentNumber ?? <span className="font-sans text-muted">—</span>}
                {s?.providerEnv && s.consignmentNumber && <span className={`ml-1.5 rounded px-1.5 py-0.5 font-sans text-[10.5px] font-semibold ${s.providerEnv === "live" ? "bg-[#e5f5ec] text-success" : "bg-[#fff4e0] text-warning"}`}>{s.providerEnv === "live" ? "LIVE" : "UAT TEST"}</span>}
              </td>
              <td className="whitespace-nowrap px-4 py-3">
                <Link href={`/admin/orders/${o.id}`} className="font-medium text-navy hover:text-primary">{o.orderNumber}</Link>
                <span className="block text-[12px] text-muted">{ADMIN_ORDER_STATUS_LABELS[o.status as OrderStatusValue]}</span>
              </td>
              <td className="px-4 py-3"><span className="block max-w-[160px] truncate whitespace-nowrap">{o.fullName}</span><span className="block text-[12px] text-muted">{o.city}</span></td>
              <td className="px-4 py-3">
                {s?.bookingStatus ? <StatusBadge status={s.bookingStatus} /> : <span className="text-[12.5px] text-muted">Not booked</span>}
                {s && s.bookingStatus !== "BOOKED" && s.lastError && <span className="mt-1 block max-w-[220px] truncate text-[12px] text-danger" title={s.lastError}>{s.lastError}</span>}
              </td>
              <td className="px-4 py-3">
                {s?.courierStatus ?? <span className="text-muted">—</span>}
                {s?.lastTrackedAt && <span className="block text-[12px] text-muted">Checked {formatDateTime(s.lastTrackedAt)}</span>}
              </td>
              <td className="whitespace-nowrap px-4 py-3 text-[13px]">{s?.bookedAt ? formatDateTime(s.bookedAt) : <span className="text-muted">—</span>}</td>
              <td className="whitespace-nowrap px-4 py-3 text-right">
                {s?.bookingStatus === "BOOKED" && s.consignmentNumber ? (
                  <CourierTrackButton orderId={o.id} />
                ) : (
                  <Link href={`/admin/orders/${o.id}`} className="text-[13px] font-medium text-primary hover:underline">{s?.bookingStatus ? "Open order" : "Book from order"}</Link>
                )}
              </td>
            </tr>
          );
        })}
      </Table>

      <MobileCards empty={!rows.length} emptyText={q || tab ? "No shipments match." : "No courier bookings yet."}>
        {rows.map((o) => {
          const s = o.shipment?.provider === CENTURY ? o.shipment : null;
          return (
            <MobileCard key={o.id}>
              <div className="flex items-start justify-between gap-3">
                <div className="min-w-0">
                  <p className="text-[12px] text-muted">AWB / Consignment</p>
                  <p className="font-mono text-[15px] font-semibold">
                    {s?.consignmentNumber ?? <span className="font-sans text-[13px] font-normal text-muted">Not booked</span>}
                    {s?.providerEnv && s.consignmentNumber && <span className={`ml-1.5 rounded px-1.5 py-0.5 font-sans text-[10.5px] font-semibold ${s.providerEnv === "live" ? "bg-[#e5f5ec] text-success" : "bg-[#fff4e0] text-warning"}`}>{s.providerEnv === "live" ? "LIVE" : "UAT TEST"}</span>}
                  </p>
                </div>
                {s?.bookingStatus ? <StatusBadge status={s.bookingStatus} /> : null}
              </div>
              <dl className="mt-3 grid grid-cols-2 gap-x-3 gap-y-2 border-t border-line pt-3 text-[13px]">
                <div><dt className="text-[12px] text-muted">Order</dt><dd><Link href={`/admin/orders/${o.id}`} className="font-medium text-primary">{o.orderNumber}</Link></dd></div>
                <div className="min-w-0"><dt className="text-[12px] text-muted">Customer</dt><dd className="truncate">{o.fullName}</dd></div>
                <div><dt className="text-[12px] text-muted">Tracking status</dt><dd>{s?.courierStatus ?? "—"}</dd></div>
                <div><dt className="text-[12px] text-muted">Booked</dt><dd>{s?.bookedAt ? formatDateTime(s.bookedAt) : "—"}</dd></div>
              </dl>
              {s && s.bookingStatus !== "BOOKED" && s.lastError && <p className="mt-2 line-clamp-2 text-[12px] text-danger">{s.lastError}</p>}
              <div className="mt-3 flex justify-end">
                {s?.bookingStatus === "BOOKED" && s.consignmentNumber ? (
                  <CourierTrackButton orderId={o.id} />
                ) : (
                  <Link href={`/admin/orders/${o.id}`} className={`${adminBtnOutline} w-full`}>{s?.bookingStatus ? "Open order" : "Book from order"}</Link>
                )}
              </div>
            </MobileCard>
          );
        })}
      </MobileCards>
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
