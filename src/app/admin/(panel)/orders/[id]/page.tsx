import Link from "next/link";
import Image from "next/image";
import { notFound } from "next/navigation";
import { FileText } from "lucide-react";
import { pageAdmin } from "@/lib/admin-page";
import { PERMISSIONS } from "@/lib/auth/permissions";
import { prisma } from "@/lib/db";
import { TRANSITIONS } from "@/lib/services/orders";
import { formatAED } from "@/lib/money";
import { formatDateTime } from "@/lib/utils";
import { isHomeCountry, countryName, deliveryCityLine, emirateLabel, ORDER_STATUS_LABELS, PAYMENT_METHOD_LABELS, type OrderStatusValue } from "@/lib/constants";
import { whatsappLink } from "@/lib/whatsapp";
import { adminBtnOutline, Card, NoAccess, PageHeader, StatusBadge } from "@/components/admin/ui";
import { CodPaymentButtons, IntlShippingFeeForm, OrderNoteForm, OrderStatusForm } from "@/components/admin/order-actions";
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
  const allowed = onlinePending ? TRANSITIONS[status].filter((s) => s === "CANCELLED") : TRANSITIONS[status].filter((s) => s !== "REFUNDED" || o.paymentStatus === "PAID");
  const waPhone = o.phone.replace(/[^0-9]/g, "");
  const international = !isHomeCountry(o.country);

  // ── Century Express courier panel (all secrets stay server-side; only display data is passed down) ──
  const cfg = centuryConfig();
  const sh = o.shipment;
  const isCentury = sh?.provider === CENTURY;
  const courierEligible = international
    ? { ok: false, reason: "International order — Century Express delivers inside the UAE only. Arrange international shipping separately and add the tracking details under Update order." }
    : !COURIER_ELIGIBLE_STATUSES.includes(status)
    ? { ok: false, reason: status === "PENDING" ? "Confirm the order before booking a courier." : `Orders that are ${ORDER_STATUS_LABELS[status].toLowerCase()} cannot be booked with the courier.` }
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

  return (
    <div>
      <PageHeader
        title={`Order ${o.orderNumber}`}
        description={`Placed ${formatDateTime(o.createdAt)}`}
        back={{ href: "/admin/orders", label: "Orders" }}
        actions={
          <>
            <a href={`/api/orders/${o.orderNumber}/invoice?t=${o.accessToken}`} target="_blank" rel="noopener" className={adminBtnOutline}><FileText className="h-4 w-4" aria-hidden /> Invoice PDF</a>
            <a href={whatsappLink(waPhone, `Hello ${o.fullName.split(" ")[0]}, this is MALAKAND THREADS regarding your order ${o.orderNumber}.`)} target="_blank" rel="noopener noreferrer" className={adminBtnOutline}><WhatsAppIcon className="h-4 w-4" /> WhatsApp customer</a>
          </>
        }
      />
      <div className="mb-6 flex flex-wrap items-center gap-3 text-[13px]">
        <StatusBadge status={o.status} />
        <span>{PAYMENT_METHOD_LABELS[o.paymentMethod]}</span>
        <StatusBadge status={o.paymentStatus} />
        {o.couponCode && <span className="rounded bg-sand px-2 py-0.5">Coupon {o.couponCode}</span>}
        {international && <span className="rounded bg-[#eef0ff] px-2 py-0.5 font-medium text-[#3b3f9e]">International · {countryName(o.country)}</span>}
      </div>
      {international && o.shippingPending && !["CANCELLED", "REFUNDED"].includes(o.status) && (
        <p className="mb-6 rounded border border-warning/30 bg-[#fff9ec] p-3 text-[13px]">
          International order: confirm the delivery fee (Payment card → right), then send the customer the final total and how to pay. Record the payment once it arrives.
        </p>
      )}
      {onlinePending && status === "PENDING" && (
        <p className="mb-6 rounded border border-warning/30 bg-[#fff9ec] p-3 text-[13px]">Awaiting verified online payment. This order cannot be processed until Stripe confirms payment. Unpaid sessions expire automatically and release stock.</p>
      )}
      <div className="grid gap-6 xl:grid-cols-[1.5fr_1fr]">
        <div className="space-y-6">
          <Card title="Items">
            <ul className="divide-y divide-line">
              {o.items.map((it) => (
                <li key={it.id} className="flex gap-3 py-3 text-[13.5px]">
                  <div className="relative h-16 w-12 shrink-0 overflow-hidden rounded bg-sand">{it.image && <Image src={it.image} alt="" fill sizes="48px" className="object-cover" />}</div>
                  <div className="flex-1">
                    {it.productId ? <Link href={`/admin/products/${it.productId}`} className="font-medium hover:underline">{it.productName}</Link> : <span className="font-medium">{it.productName}</span>}
                    <p className="text-[12px] text-muted">SKU {it.sku}{it.size ? ` · ${it.size}` : ""}{it.color ? ` · ${it.color}` : ""}</p>
                  </div>
                  <p className="text-right tabular-nums">{it.quantity} × {formatAED(it.unitPrice)}<br /><strong>{formatAED(it.lineTotal)}</strong></p>
                </li>
              ))}
            </ul>
            <dl className="mt-3 space-y-1 border-t border-line pt-3 text-[13.5px]">
              <div className="flex justify-between"><dt>Subtotal</dt><dd>{formatAED(o.subtotal)}</dd></div>
              {o.discountTotal > 0 && <div className="flex justify-between"><dt>Discount</dt><dd>−{formatAED(o.discountTotal)}</dd></div>}
              <div className="flex justify-between"><dt>Delivery{international ? " (international)" : ""}</dt><dd>{o.shippingPending ? <span className="text-warning">To be confirmed</span> : formatAED(o.shippingFee)}</dd></div>
              {o.codFee > 0 && <div className="flex justify-between"><dt>COD fee</dt><dd>{formatAED(o.codFee)}</dd></div>}
              <div className="flex justify-between text-muted"><dt>VAT {o.vatRateBps / 100}% {o.vatInclusive ? "(incl.)" : ""}</dt><dd>{formatAED(o.vatAmount)}</dd></div>
              <div className="flex justify-between text-[16px] font-semibold"><dt>Total</dt><dd>{formatAED(o.total)}</dd></div>
            </dl>
          </Card>
          <Card title="Timeline">
            <ol className="space-y-3 text-[13px]">
              {o.history.map((h) => (
                <li key={h.id} className="flex gap-3">
                  <span className="mt-1.5 h-2 w-2 shrink-0 rounded-full bg-gold" aria-hidden />
                  <div>
                    <p><strong>{ORDER_STATUS_LABELS[h.status as OrderStatusValue]}</strong> · <span className="text-muted">{formatDateTime(h.createdAt)}</span></p>
                    {h.note && <p className="text-muted">{h.note}</p>}
                  </div>
                </li>
              ))}
            </ol>
          </Card>
          <Card title="Email notifications">
            {emails.length === 0 ? (
              <p className="text-[13px] text-muted">No emails recorded for this order yet.</p>
            ) : (
              <ul className="divide-y divide-line text-[13px]">
                {emails.map((e) => (
                  <li key={e.id} className="flex flex-wrap items-start justify-between gap-x-4 gap-y-1 py-2.5">
                    <div className="min-w-0">
                      <p className="font-medium">{emailTypeLabel(e.template)} <span className="text-[11px] font-normal text-muted">({AUDIENCE_LABELS[emailAudience(e.template) ?? "admin-other"]})</span></p>
                      <p className="break-all text-[12px] text-muted">To {e.to} · {formatDateTime(e.sentAt ?? e.createdAt)}{e.attempts > 1 ? ` · ${e.attempts} attempts` : ""}</p>
                      {e.error && e.status !== "SENT" && <p className="mt-0.5 text-[12px] text-danger">{e.error}</p>}
                    </div>
                    <span className="flex items-center gap-2">
                      <span className={`rounded px-2 py-0.5 text-[11px] font-medium ${EMAIL_STATUS_TONE[e.status] ?? "bg-sand text-charcoal"}`}>{EMAIL_STATUS_LABELS[e.status] ?? e.status}</span>
                      {canWrite && isRetryable(e.status, e.template) && <EmailRetryButton emailId={e.id} />}
                    </span>
                  </li>
                ))}
              </ul>
            )}
          </Card>
          <Card title="Internal notes">
            {canWrite && <OrderNoteForm orderId={o.id} />}
            <ul className="mt-4 space-y-3 text-[13px]">
              {o.notes.map((n) => (
                <li key={n.id} className="rounded bg-sand/50 p-3">
                  <p className="whitespace-pre-wrap">{n.note}</p>
                  <p className="mt-1 text-[11px] text-muted">{n.authorName ?? "Staff"} · {formatDateTime(n.createdAt)}</p>
                </li>
              ))}
            </ul>
          </Card>
        </div>
        <div className="space-y-6">
          <Card title="Courier">
            <CenturyShipmentPanel
              orderId={o.id}
              config={cfg.ok ? { ok: true, env: cfg.config.env } : { ok: false, reason: cfg.reason }}
              eligible={courierEligible}
              canWrite={canWrite}
              shipment={panelShipment}
              defaults={defaults}
            />
          </Card>
          {canWrite && (
            <Card title="Update order">
              <OrderStatusForm
                orderId={o.id}
                allowed={allowed}
                paymentMethod={o.paymentMethod}
                paymentStatus={o.paymentStatus}
                canRefund={admin.permissions.includes(PERMISSIONS.ORDERS_REFUND)}
                shipment={{ courier: o.shipment?.courier ?? "", trackingNumber: o.shipment?.trackingNumber ?? "", trackingUrl: o.shipment?.trackingUrl ?? "", estimatedDelivery: o.shipment?.estimatedDelivery ?? "" }}
              />
            </Card>
          )}
          <Card title="Customer">
            <div className="text-[13.5px]">
              <p className="font-medium">{o.fullName}</p>
              {o.email ? <p><a href={`mailto:${o.email}`} className="hover:underline">{o.email}</a></p> : <p className="text-muted">No email given</p>}
              <p><a href={`tel:${o.phone}`} className="hover:underline">{o.phone}</a></p>
              {o.user && <Link href={`/admin/customers/${o.user.id}`} className="mt-2 inline-block text-[12px] underline">View customer account</Link>}
              {!o.user && <p className="mt-2 text-[12px] text-muted">Guest checkout</p>}
            </div>
          </Card>
          <Card title="Delivery address">
            <address className="text-[13.5px] not-italic">
              {o.building}{o.apartment ? `, ${o.apartment}` : ""}<br />
              {o.street}, {o.area}<br />
              {deliveryCityLine(o)}<br />
              {o.landmark && <>Landmark: {o.landmark}<br /></>}
            </address>
            {o.deliveryInstructions && <p className="mt-2 rounded bg-sand/50 p-2 text-[13px]">“{o.deliveryInstructions}”</p>}
          </Card>
          <Card title="Payment">
            <ul className="space-y-2 text-[13px]">
              {o.payments.map((p) => (
                <li key={p.id} className="flex justify-between gap-2">
                  <span>{PAYMENT_METHOD_LABELS[p.provider] ?? p.provider} · {formatAED(p.amount)}{p.providerRef ? <span className="block break-all text-[11px] text-muted">{p.providerRef}</span> : null}</span>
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
