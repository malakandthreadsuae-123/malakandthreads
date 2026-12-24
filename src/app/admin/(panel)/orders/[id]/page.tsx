import Link from "next/link";
import Image from "next/image";
import { notFound } from "next/navigation";
import { FileText } from "lucide-react";
import { pageAdmin } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import { TRANSITIONS } from "@/lib/services/orders";
import { statusChoices } from "@/lib/order-ui-rules";
import { formatAED } from "@/lib/money";
import { formatDateTime } from "@/lib/utils";
import { isHomeCountry, countryName, deliveryCityLine, emirateLabel, ADMIN_ORDER_STATUS_LABELS, PAYMENT_METHOD_LABELS, type OrderStatusValue } from "@/lib/constants";
import { whatsappLink } from "@/lib/whatsapp";
import { adminBtnOutline, Card, NoAccess, PageHeader, StatusBadge } from "@/components/admin/ui";
import { CodPaymentButtons, ConfirmOrderPanel, IntlShippingFeeForm, OrderNoteForm, OrderStatusForm, RevertToPackingButton } from "@/components/admin/order-actions";
import { WhatsAppIcon } from "@/components/ui/icons";
import { CenturyShipmentPanel, type CenturyPanelShipment } from "@/components/admin/century-shipment";
import { EmailRetryButton } from "@/components/admin/email-history";
import { AUDIENCE_LABELS, EMAIL_STATUS_LABELS, EMAIL_STATUS_TONE, emailAudience, emailTypeLabel, isRetryable } from "@/lib/email/labels";
import { centuryConfig } from "@/lib/courier/century";
import { bookingDefaults, CENTURY, COURIER_ELIGIBLE_STATUSES } from "@/lib/services/courier";

export const metadata = { title: "Order" };

export default async function AdminOrderPage({ params }: { params: Promise<{ id: string }> }) {
  const admin = await pageAdmin(PERMISSIONS.ORDERS_READ);
  if (!admin) return <NoAccess />;
  const { id } = await params;
  const o = await prisma.order.findUnique({
    where: { id },
    include: { items: true, shipment: true, payments: { orderBy: { createdAt: "asc" } }, history: { orderBy: { createdAt: "asc" } }, notes: { orderBy: { createdAt: "desc" } }, user: { select: { id: true, name: true } } },
  });
  if (!o) notFound();
  // Notification history (no message bodies or credentials — just what was sent, to whom and the outcome).
  const emails = await prisma.emailLog.findMany({
    where: { orderId: o.id },
    orderBy: { createdAt: "desc" },
    take: 50,
    select: { id: true, to: true, subject: true, template: true, status: true, error: true, attempts: true, createdAt: true, sentAt: true },
  });
  const canWrite = admin.permissions.includes(PERMISSIONS.ORDERS_WRITE);
  const status = o.status as OrderStatusValue;
  const onlinePending = o.paymentMethod === "STRIPE" && o.paymentStatus !== "PAID";
  const allowed = statusChoices(TRANSITIONS[status], o.paymentMethod, o.paymentStatus);
  const waPhone = o.phone.replace(/[^0-9]/g, "");
  const international = !isHomeCountry(o.country);

  // ── Century Express courier panel (all secrets stay server-side; only display data is passed down) ──
  const cfg = centuryConfig();
  const sh = o.shipment;
  const isCentury = sh?.provider === CENTURY;
  const courierEligible = international
    ? { ok: false, reason: "International order — Century Express delivers inside the UAE only. Arrange international shipping separately and add the tracking details under Update order." }
    : !COURIER_ELIGIBLE_STATUSES.includes(status)
    ? { ok: false, reason: status === "PENDING" ? "Confirm the order first. A courier is booked only after the order is marked Packing Complete." : ["CONFIRMED", "PROCESSING"].includes(status) ? "Pack the parcel, then set the order status to Packing Complete. Book Century Express becomes available at that point." : status === "SHIPPED" || status === "OUT_FOR_DELIVERY" || status === "DELIVERED" ? "This order has already moved past packing, so it cannot be booked from here." : `Orders that are ${ADMIN_ORDER_STATUS_LABELS[status].toLowerCase()} cannot be booked with the courier.` }
    : onlinePending
      ? { ok: false, reason: "Online payment has not been confirmed for this order." }
      : { ok: true };
  const tracking = isCentury && sh?.trackingData && typeof sh.trackingData === "object" ? (sh.trackingData as unknown as CenturyPanelShipment["tracking"]) : null;
  const panelShipment: CenturyPanelShipment | null = sh
    ? {
        bookingStatus: isCentury ? sh.bookingStatus : null,
        consignmentNumber: isCentury ? sh.consignmentNumber : null,
        providerEnv: sh.providerEnv,
        bookedAt: sh.bookedAt?.toISOString() ?? null,
        bookingAttempts: sh.bookingAttempts,
        courierStatus: sh.courierStatus,
        courierStatusRemark: sh.courierStatusRemark,
        lastTrackedAt: sh.lastTrackedAt?.toISOString() ?? null,
        lastError: sh.lastError,
        lastErrorAt: sh.lastErrorAt?.toISOString() ?? null,
        payload: isCentury && sh.bookingPayload && typeof sh.bookingPayload === "object" ? (sh.bookingPayload as Record<string, unknown>) : null,
        tracking,
        manualTrackingNumber: !isCentury && sh.trackingNumber ? sh.trackingNumber : null,
      }
    : null;
  const defaults = (await bookingDefaults(o.id)) ?? { weightKg: null, city: o.emirate ? emirateLabel(o.emirate) : o.city, specialInstruction: "", codDue: null };

  const pendingConfirm = canWrite && status === "PENDING" && allowed.includes("CONFIRMED");
  // Confirming happens only through the panel above and never books a courier.
  const statusOptions = pendingConfirm ? allowed.filter((x) => x !== "CONFIRMED") : allowed;

  return (
    <div>
      <PageHeader
        title={`Order ${o.orderNumber}`}
        description={`Placed ${formatDateTime(o.createdAt)}`}
        back={{ href: "/admin/orders", label: "All orders" }}
        actions={
          <>
            <a href={`/api/orders/${o.orderNumber}/invoice?t=${o.accessToken}`} target="_blank" rel="noopener" className={adminBtnOutline}><FileText className="h-4 w-4" aria-hidden /> Invoice PDF</a>
            <a href={whatsappLink(waPhone, `Hello ${o.fullName.split(" ")[0]}, this is MALAKAND THREADS regarding your order ${o.orderNumber}.`)} target="_blank" rel="noopener noreferrer" className={adminBtnOutline}><WhatsAppIcon className="h-4 w-4" /> WhatsApp customer</a>
          </>
        }
      />

      {/* At-a-glance summary */}
      <div className="mb-6 grid gap-3 rounded-xl border border-line bg-white p-4 shadow-[0_1px_2px_rgba(5,10,36,0.04)] sm:grid-cols-2 lg:grid-cols-4">
        <div><p className="text-[12px] text-muted">Order status</p><div className="mt-1"><StatusBadge status={o.status} /></div></div>
        <div><p className="text-[12px] text-muted">Payment</p><div className="mt-1 flex flex-wrap items-center gap-2 text-[13px]">{PAYMENT_METHOD_LABELS[o.paymentMethod]} <StatusBadge status={o.paymentStatus} /></div></div>
        <div><p className="text-[12px] text-muted">Total</p><p className="mt-0.5 text-[18px] font-semibold tabular-nums">{formatAED(o.total)}</p></div>
        <div>
          <p className="text-[12px] text-muted">Courier</p>
          <p className="mt-0.5 text-[13px] font-medium">{panelShipment?.consignmentNumber ? `Century Express · ${panelShipment.consignmentNumber}` : o.shipment?.trackingNumber ? `${o.shipment.courier ?? "Courier"} · ${o.shipment.trackingNumber}` : <span className="text-muted">Not booked</span>}{panelShipment?.consignmentNumber && panelShipment.providerEnv && <span className={`ml-2 rounded px-1.5 py-0.5 text-[10px] font-semibold uppercase ${panelShipment.providerEnv === "live" ? "bg-success/15 text-success" : "bg-warning/15 text-warning"}`}>{panelShipment.providerEnv === "live" ? "Live" : "UAT test"}</span>}</p>
        </div>
        {(o.couponCode || international) && (
          <div className="flex flex-wrap gap-2 sm:col-span-2 lg:col-span-4">
            {o.couponCode && <span className="rounded-full bg-sand px-2.5 py-0.5 text-[12px]">Coupon {o.couponCode}</span>}
            {international && <span className="rounded-full bg-[#e3f4fb] px-2.5 py-0.5 text-[12px] font-medium text-[#0b5c7a]">International · {countryName(o.country)}</span>}
          </div>
        )}
      </div>

      {pendingConfirm && (
        <div className="mb-6 rounded-xl border border-primary/25 bg-primary-soft p-4 sm:p-5">
          <p className="font-semibold text-navy">This order is waiting for confirmation</p>
          <p className="mb-3 text-[13px] text-muted">Check the items, address and phone below, then confirm.</p>
          <div className="rounded-lg border border-line bg-white p-4">
            <ConfirmOrderPanel orderId={o.id} orderNumber={o.orderNumber} />
          </div>
        </div>
      )}
      {international && o.shippingPending && !["CANCELLED", "REFUNDED"].includes(o.status) && (
        <p className="mb-6 rounded-xl border border-[#f1d9a6] bg-[#fffaf0] p-3 text-[13px]">
          International order: confirm the delivery fee (Payment information), then send the customer the final total and how to pay. Record the payment once it arrives.
        </p>
      )}
      {onlinePending && status === "PENDING" && (
        <p className="mb-6 rounded-xl border border-[#f1d9a6] bg-[#fffaf0] p-3 text-[13px]">Awaiting verified online payment. This order cannot be processed until Stripe confirms payment. Unpaid sessions expire automatically and release stock.</p>
      )}

      <div className="grid gap-6 xl:grid-cols-[1.6fr_1fr]">
        <div className="min-w-0 space-y-6">
          <Card title="Ordered products" actions={<span className="text-[12.5px] text-muted">{o.items.reduce((n, i) => n + i.quantity, 0)} item(s)</span>}>
            <ul className="divide-y divide-line">
              {o.items.map((it) => (
                <li key={it.id} className="flex gap-3 py-3 text-[13.5px] first:pt-0">
                  <div className="relative h-16 w-12 shrink-0 overflow-hidden rounded-lg bg-sand">{it.image && <Image src={it.image} alt="" fill sizes="48px" className="object-cover" />}</div>
                  <div className="min-w-0 flex-1">
                    {it.productId ? <Link href={`/admin/products/${it.productId}`} className="font-medium text-navy hover:text-primary">{it.productName}</Link> : <span className="font-medium">{it.productName}</span>}
                    <p className="text-[12px] text-muted">SKU {it.sku}{it.size ? ` · Size ${it.size}` : ""}{it.color ? ` · ${it.color}` : ""}</p>
                  </div>
                  <p className="shrink-0 text-right tabular-nums">{it.quantity} × {formatAED(it.unitPrice)}<br /><strong>{formatAED(it.lineTotal)}</strong></p>
                </li>
              ))}
            </ul>
            <dl className="mt-3 space-y-1.5 rounded-lg bg-sand p-3 text-[13.5px]">
              <div className="flex justify-between"><dt className="text-muted">Subtotal</dt><dd className="tabular-nums">{formatAED(o.subtotal)}</dd></div>
              {o.discountTotal > 0 && <div className="flex justify-between"><dt className="text-muted">Discount</dt><dd className="tabular-nums">−{formatAED(o.discountTotal)}</dd></div>}
              <div className="flex justify-between"><dt className="text-muted">Delivery{international ? " (international)" : ""}</dt><dd className="tabular-nums">{o.shippingPending ? <span className="text-warning">To be confirmed</span> : formatAED(o.shippingFee)}</dd></div>
              {o.codFee > 0 && <div className="flex justify-between"><dt className="text-muted">COD fee</dt><dd className="tabular-nums">{formatAED(o.codFee)}</dd></div>}
              <div className="flex justify-between text-muted"><dt>VAT {o.vatRateBps / 100}% {o.vatInclusive ? "(included)" : ""}</dt><dd className="tabular-nums">{formatAED(o.vatAmount)}</dd></div>
              <div className="flex justify-between border-t border-line pt-1.5 text-[16px] font-semibold"><dt>Total</dt><dd className="tabular-nums">{formatAED(o.total)}</dd></div>
            </dl>
          </Card>

          <Card title="Order status" description="Change the status here. The customer is emailed when “Notify customer” is ticked.">
            {canWrite && (
              <div className="mb-5 border-b border-line pb-5">
                {admin.role.key === "super_admin" && status === "SHIPPED" && !o.shipment?.consignmentNumber && !o.shipment?.bookedAt && (!o.shipment?.bookingStatus || o.shipment.bookingStatus === "FAILED") && !o.shipment?.trackingNumber?.trim() && !o.shipment?.trackingUrl?.trim() && <div className="mb-4"><RevertToPackingButton orderId={o.id} /></div>}
                <OrderStatusForm
                  orderId={o.id}
                  currentStatus={status}
                  allowed={statusOptions}
                  paymentMethod={o.paymentMethod}
                  paymentStatus={o.paymentStatus}
                  canRefund={admin.permissions.includes(PERMISSIONS.ORDERS_REFUND)}
                  shipment={{ courier: o.shipment?.courier ?? "", trackingNumber: o.shipment?.trackingNumber ?? "", trackingUrl: o.shipment?.trackingUrl ?? "", estimatedDelivery: o.shipment?.estimatedDelivery ?? "" }}
                />
              </div>
            )}
            <p className="mb-3 text-[12px] font-semibold uppercase tracking-[0.06em] text-muted">History</p>
            <ol className="space-y-3 text-[13px]">
              {o.history.map((h) => (
                <li key={h.id} className="flex gap-3">
                  <span className="mt-1.5 h-2 w-2 shrink-0 rounded-full bg-primary" aria-hidden />
                  <div>
                    <p><strong>{ADMIN_ORDER_STATUS_LABELS[h.status as OrderStatusValue]}</strong> · <span className="text-muted">{formatDateTime(h.createdAt)}</span></p>
                    {h.note && <p className="text-muted">{h.note}</p>}
                  </div>
                </li>
              ))}
            </ol>
          </Card>

          <Card title="Century Express courier" description="Booking is manual: mark the order Packing Complete, then click Book Century Express (once per order). Confirming never books a courier.">
            <CenturyShipmentPanel
              orderId={o.id}
              config={cfg.ok ? { ok: true, env: cfg.config.env } : { ok: false, reason: cfg.reason }}
              eligible={courierEligible}
              canWrite={canWrite}
              canDiscardTest={admin.role.key === "super_admin"}
              shipment={panelShipment}
              defaults={defaults}
            />
          </Card>

          <Card title="Email notification history" actions={<Link href="/admin/emails" className="text-[13px] font-medium text-primary hover:underline">Email Logs</Link>}>
            {emails.length === 0 ? (
              <p className="text-[13px] text-muted">No emails recorded for this order yet.</p>
            ) : (
              <ul className="divide-y divide-line text-[13px]">
                {emails.map((e) => (
                  <li key={e.id} className="flex flex-wrap items-start justify-between gap-x-4 gap-y-1 py-2.5 first:pt-0">
                    <div className="min-w-0">
                      <p className="font-medium">{emailTypeLabel(e.template)} <span className="text-[12px] font-normal text-muted">({AUDIENCE_LABELS[emailAudience(e.template) ?? "admin-other"]})</span></p>
                      <p className="break-all text-[12px] text-muted">To {e.to} · {formatDateTime(e.sentAt ?? e.createdAt)}{e.attempts > 1 ? ` · ${e.attempts} attempts` : ""}</p>
                      {e.error && e.status !== "SENT" && e.status !== "LOGGED" && <p className="mt-0.5 text-[12px] text-danger">{e.error}</p>}
                    </div>
                    <span className="flex items-center gap-2">
                      <span className={`rounded-full px-2.5 py-0.5 text-[11.5px] font-medium ${EMAIL_STATUS_TONE[e.status] ?? "bg-sand text-charcoal"}`}>{EMAIL_STATUS_LABELS[e.status] ?? e.status}</span>
                      {canWrite && isRetryable(e.status, e.template) && <EmailRetryButton emailId={e.id} />}
                    </span>
                  </li>
                ))}
              </ul>
            )}
          </Card>

          <Card title="Internal notes" description="Only staff can see these.">
            {canWrite && <OrderNoteForm orderId={o.id} />}
            {o.notes.length > 0 ? (
              <ul className="mt-4 space-y-3 text-[13px]">
                {o.notes.map((n) => (
                  <li key={n.id} className="rounded-lg bg-sand p-3">
                    <p className="whitespace-pre-wrap">{n.note}</p>
                    <p className="mt-1 text-[12px] text-muted">{n.authorName ?? "Staff"} · {formatDateTime(n.createdAt)}</p>
                  </li>
                ))}
              </ul>
            ) : (
              !canWrite && <p className="text-[13px] text-muted">No notes.</p>
            )}
          </Card>
        </div>

        <div className="min-w-0 space-y-6">
          <Card title="Customer information">
            <dl className="space-y-2 text-[13.5px]">
              <div><dt className="text-[12px] text-muted">Name</dt><dd className="font-medium">{o.fullName}</dd></div>
              <div><dt className="text-[12px] text-muted">Email</dt><dd>{o.email ? <a href={`mailto:${o.email}`} className="break-all text-primary hover:underline">{o.email}</a> : <span className="text-muted">No email given</span>}</dd></div>
              <div><dt className="text-[12px] text-muted">Phone</dt><dd><a href={`tel:${o.phone}`} className="text-primary hover:underline">{o.phone}</a></dd></div>
              <div><dt className="text-[12px] text-muted">Account</dt><dd>{o.user ? <Link href={`/admin/customers/${o.user.id}`} className="text-primary hover:underline">View customer account</Link> : <span className="text-muted">Guest checkout</span>}</dd></div>
            </dl>
          </Card>
          <Card title="Delivery address">
            <address className="text-[13.5px] not-italic leading-relaxed">
              {o.building}{o.apartment ? `, ${o.apartment}` : ""}<br />
              {o.street}, {o.area}<br />
              {deliveryCityLine(o)}
              {o.landmark && <><br /><span className="text-muted">Landmark:</span> {o.landmark}</>}
            </address>
            {o.deliveryInstructions && <p className="mt-3 rounded-lg bg-sand p-2.5 text-[13px]">“{o.deliveryInstructions}”</p>}
          </Card>
          <Card title="Payment information">
            <p className="mb-3 text-[13.5px]"><span className="text-muted">Method:</span> {PAYMENT_METHOD_LABELS[o.paymentMethod]} · <StatusBadge status={o.paymentStatus} /></p>
            <ul className="space-y-2 text-[13px]">
              {o.payments.map((p) => (
                <li key={p.id} className="flex justify-between gap-2 rounded-lg bg-sand px-3 py-2">
                  <span>{PAYMENT_METHOD_LABELS[p.provider] ?? p.provider} · {formatAED(p.amount)}{p.providerRef ? <span className="block break-all text-[12px] text-muted">{p.providerRef}</span> : null}</span>
                  <StatusBadge status={p.status} />
                </li>
              ))}
            </ul>
            {canWrite && international && !["CANCELLED", "REFUNDED"].includes(o.status) && (
              <div className="mt-4 border-t border-line pt-4">
                <IntlShippingFeeForm orderId={o.id} current={o.shippingFee} pending={o.shippingPending} locked={o.paymentStatus === "PAID"} />
              </div>
            )}
            {canWrite && (o.paymentMethod === "COD" || o.paymentMethod === "INVOICE") && !["CANCELLED", "REFUNDED"].includes(o.status) && (
              <div className="mt-3"><CodPaymentButtons orderId={o.id} paymentStatus={o.paymentStatus} method={o.paymentMethod} /></div>
            )}
            {o.paymentMethod === "STRIPE" && <p className="mt-3 text-[12px] text-muted">Card payments are confirmed only by verified Stripe events and cannot be edited manually.</p>}
          </Card>
        </div>
      </div>
    </div>
  );
}
