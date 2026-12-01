"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { Loader2 } from "lucide-react";
import { api } from "@/lib/client-api";
import { useToast } from "@/components/providers/toast";
import { ORDER_STATUS_LABELS, type OrderStatusValue } from "@/lib/constants";
import { adminBtn, adminBtnOutline, adminInput } from "./ui";

export function OrderStatusForm({
  orderId,
  allowed,
  paymentMethod,
  paymentStatus,
  canRefund,
  shipment,
}: {
  orderId: string;
  allowed: OrderStatusValue[];
  paymentMethod: string;
  paymentStatus: string;
  canRefund: boolean;
  shipment: { courier: string; trackingNumber: string; trackingUrl: string; estimatedDelivery: string };
}) {
  const router = useRouter();
  const options = allowed.filter((s) => s !== "REFUNDED" || canRefund);
  const [status, setStatus] = useState<OrderStatusValue | "">(options[0] ?? "");
  const [note, setNote] = useState("");
  const [notify, setNotify] = useState(true);
  const [restock, setRestock] = useState(true);
  const [refundOnline, setRefundOnline] = useState(paymentMethod === "STRIPE");
  const [ship, setShip] = useState(shipment);
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);

  const submit = async () => {
    if (!status) return;
    if (status === "CANCELLED" && !confirm("Cancel this order? Reserved stock will be returned to inventory.")) return;
    if (status === "REFUNDED" && !confirm(refundOnline && paymentMethod === "STRIPE" ? "Issue a FULL refund through Stripe and mark this order refunded?" : "Mark this order as refunded? Make sure you have refunded the customer.")) return;
    setBusy(true);
    setMsg(null);
    try {
      await api(`/api/admin/orders/${orderId}`, {
        method: "PATCH",
        body: { status, note: note || null, notifyCustomer: notify, restock, refundOnline, shipment: ship },
      });
      setNote("");
      setMsg("Updated");
      router.refresh();
    } catch (e) {
      setMsg(e instanceof Error ? e.message : "Update failed");
    } finally {
      setBusy(false);
    }
  };

  const showShipment = ["SHIPPED", "OUT_FOR_DELIVERY", "DELIVERED"].includes(status) || Boolean(shipment.trackingNumber);

  return (
    <div className="space-y-4 text-[14px]">
      {options.length ? (
        <>
          <div>
            <label htmlFor="os-status" className="mb-1 block text-[12px] font-medium uppercase tracking-[0.1em]">Move to</label>
            <select id="os-status" className={adminInput} value={status} onChange={(e) => setStatus(e.target.value as OrderStatusValue)}>
              {options.map((s) => <option key={s} value={s}>{ORDER_STATUS_LABELS[s]}</option>)}
            </select>
          </div>
          <div>
            <label htmlFor="os-note" className="mb-1 block text-[12px] font-medium uppercase tracking-[0.1em]">Note (shown to customer in email)</label>
            <textarea id="os-note" className={adminInput} rows={2} maxLength={500} value={note} onChange={(e) => setNote(e.target.value)} />
          </div>
          <label className="flex items-center gap-2"><input type="checkbox" checked={notify} onChange={(e) => setNotify(e.target.checked)} className="h-4 w-4 accent-charcoal" /> Email the customer</label>
          {status === "REFUNDED" && (
            <>
              <label className="flex items-center gap-2"><input type="checkbox" checked={restock} onChange={(e) => setRestock(e.target.checked)} className="h-4 w-4 accent-charcoal" /> Return items to stock</label>
              {paymentMethod === "STRIPE" && paymentStatus === "PAID" && (
                <label className="flex items-center gap-2"><input type="checkbox" checked={refundOnline} onChange={(e) => setRefundOnline(e.target.checked)} className="h-4 w-4 accent-charcoal" /> Refund the card automatically via Stripe</label>
              )}
            </>
          )}
        </>
      ) : (
        <p className="text-muted">No further status changes are possible for this order.</p>
      )}
      {showShipment && (
        <fieldset className="grid gap-2 rounded border border-line p-3">
          <legend className="px-1 text-[12px] font-medium uppercase tracking-[0.1em]">Delivery / tracking</legend>
          <input aria-label="Courier" placeholder="Courier (e.g. Aramex)" className={adminInput} value={ship.courier} onChange={(e) => setShip({ ...ship, courier: e.target.value })} />
          <input aria-label="Tracking number" placeholder="Tracking number" className={adminInput} value={ship.trackingNumber} onChange={(e) => setShip({ ...ship, trackingNumber: e.target.value })} />
          <input aria-label="Tracking URL" placeholder="Tracking URL (https://…)" className={adminInput} value={ship.trackingUrl} onChange={(e) => setShip({ ...ship, trackingUrl: e.target.value })} />
          <input aria-label="Estimated delivery" placeholder="Estimated delivery (only if confirmed)" className={adminInput} value={ship.estimatedDelivery} onChange={(e) => setShip({ ...ship, estimatedDelivery: e.target.value })} />
        </fieldset>
      )}
      <div className="flex flex-wrap gap-2">
        {options.length > 0 && (
          <button type="button" className={adminBtn} disabled={busy} onClick={() => submit()}>
            {busy && <Loader2 className="h-4 w-4 animate-spin" aria-hidden />} Update status
          </button>
        )}
      </div>
      {msg && <p role="status" className="text-[13px]">{msg}</p>}
    </div>
  );
}

export function OrderNoteForm({ orderId }: { orderId: string }) {
  const router = useRouter();
  const [note, setNote] = useState("");
  const [busy, setBusy] = useState(false);
  return (
    <form
      className="space-y-2"
      onSubmit={async (e) => {
        e.preventDefault();
        if (!note.trim()) return;
        setBusy(true);
        try {
          await api(`/api/admin/orders/${orderId}/notes`, { body: { note } });
          setNote("");
          router.refresh();
        } finally {
          setBusy(false);
        }
      }}
    >
      <label htmlFor="on-note" className="sr-only">Internal note</label>
      <textarea id="on-note" className={adminInput} rows={2} placeholder="Internal note (staff only)…" value={note} onChange={(e) => setNote(e.target.value)} maxLength={3000} />
      <button type="submit" className={adminBtnOutline} disabled={busy}>Add note</button>
    </form>
  );
}

export function CodPaymentButtons({ orderId, paymentStatus, method = "COD" }: { orderId: string; paymentStatus: string; method?: string }) {
  const cash = method === "COD";
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const set = async (status: "PAID" | "UNPAID") => {
    if (!confirm(status === "PAID" ? (cash ? "Record that the cash for this COD order has been received?" : "Record that the customer has paid this international order?") : "Mark this order as unpaid?")) return;
    setBusy(true);
    try {
      await api(`/api/admin/orders/${orderId}/payment`, { body: { status } });
      router.refresh();
    } catch (e) {
      alert(e instanceof Error ? e.message : "Failed");
    } finally {
      setBusy(false);
    }
  };
  return paymentStatus === "PAID" ? (
    <button type="button" className={adminBtnOutline} disabled={busy} onClick={() => set("UNPAID")}>Mark unpaid</button>
  ) : (
    <button type="button" className={adminBtnOutline} disabled={busy} onClick={() => set("PAID")}>{cash ? "Record cash received" : "Record payment received"}</button>
  );
}

/** International orders: confirm the delivery fee (AED). Updates the order total. */
export function IntlShippingFeeForm({ orderId, current, pending, locked }: { orderId: string; current: number; pending: boolean; locked: boolean }) {
  const router = useRouter();
  const [fee, setFee] = useState(pending ? "" : (current / 100).toFixed(2));
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);
  if (locked) return <p className="text-[13px] text-muted">Delivery fee: AED {(current / 100).toFixed(2)} (order paid — locked).</p>;
  return (
    <form
      className="space-y-2"
      onSubmit={async (e) => {
        e.preventDefault();
        if (fee.trim() === "") return;
        setBusy(true);
        setMsg(null);
        try {
          const r = await api<{ total: number }>(`/api/admin/orders/${orderId}/shipping-fee`, { body: { fee } });
          setMsg(`Saved — new total AED ${(r.total / 100).toFixed(2)}. Let the customer know the final total.`);
          router.refresh();
        } catch (err) {
          setMsg(err instanceof Error ? err.message : "Failed");
        } finally {
          setBusy(false);
        }
      }}
    >
      <label htmlFor="intl-fee" className="block text-[12px] font-medium">International delivery fee (AED)</label>
      <div className="flex gap-2">
        <input id="intl-fee" type="number" min="0" step="0.01" required value={fee} onChange={(e) => setFee(e.target.value)} className={adminInput} placeholder="e.g. 85" />
        <button type="submit" disabled={busy} className={adminBtn}>
          {busy && <Loader2 className="h-4 w-4 animate-spin" aria-hidden />} {pending ? "Confirm fee" : "Update fee"}
        </button>
      </div>
      {msg && <p role="status" className="text-[12.5px]">{msg}</p>}
    </form>
  );
}


type ConfirmResult = {
  confirmed: boolean;
  alreadyConfirmed: boolean;
  booking:
    | { status: "BOOKED"; consignmentNumber: string; env: string | null; alreadyBooked: boolean }
    | { status: "FAILED"; message: string; fields?: Record<string, string> }
    | { status: "UNKNOWN" | "IN_PROGRESS" | "SKIPPED"; message: string };
};

/**
 * "Confirm order" for pending orders: confirms the order and, for UAE orders, books Century Express in the same step
 * (one request; the server locks the booking so it can never run twice). Courier details are pre-filled where known.
 */
export function ConfirmOrderPanel({
  orderId,
  orderNumber,
  courier,
}: {
  orderId: string;
  orderNumber: string;
  /** null = this order is not booked automatically (reason shown); otherwise the pre-filled booking details. */
  courier: { env: string; weightKg: number | null; city: string; specialInstruction: string; codDue: number | null } | { blocked: string };
}) {
  const router = useRouter();
  const { toast } = useToast();
  const bookable = !("blocked" in courier);
  const [weight, setWeight] = useState(bookable && courier.weightKg != null ? String(courier.weightKg) : "");
  const [pieces, setPieces] = useState("1");
  const [material, setMaterial] = useState(bookable && courier.codDue != null ? courier.codDue.toFixed(2) : "0");
  const [city, setCity] = useState(bookable ? courier.city : "");
  const [instr, setInstr] = useState(bookable ? courier.specialInstruction : "");
  const [notify, setNotify] = useState(true);
  const [busy, setBusy] = useState(false);
  const [result, setResult] = useState<{ tone: "ok" | "warn" | "err"; text: string } | null>(null);
  const [errors, setErrors] = useState<Record<string, string>>({});

  const submit = async () => {
    if (busy) return; // double-click guard (the server also locks the booking)
    if (bookable && !weight) {
      setErrors({ weightKg: "Enter the parcel weight in kg" });
      return;
    }
    const question = bookable
      ? `Confirm order ${orderNumber} and book Century Express${courier.env === "uat" ? " (UAT test environment)" : ""}?`
      : `Confirm order ${orderNumber}? No courier will be booked: ${courier.blocked}`;
    if (!confirm(question)) return;
    setBusy(true);
    setErrors({});
    setResult(null);
    try {
      const r = await api<ConfirmResult>(`/api/admin/orders/${orderId}/confirm`, {
        method: "POST",
        body: { notifyCustomer: notify, courier: bookable ? { weightKg: weight, pieces, materialCost: material, isDomestic: true, city, specialInstruction: instr || null } : null },
      });
      const b = r.booking;
      const msg =
        b.status === "BOOKED"
          ? b.alreadyBooked
            ? `Order confirmed. Consignment ${b.consignmentNumber} already exists — no new booking was made.`
            : `Order confirmed and shipment booked — consignment ${b.consignmentNumber}.`
          : b.status === "FAILED"
            ? `Order confirmed, courier booking failed: ${b.message}`
            : b.status === "UNKNOWN"
              ? `Order confirmed, courier booking outcome unknown: ${b.message}`
              : b.status === "IN_PROGRESS"
                ? `Order confirmed. ${b.message}`
                : `Order confirmed. Courier not booked: ${b.message}`;
      const tone = b.status === "BOOKED" ? "ok" : b.status === "FAILED" ? "err" : "warn";
      setResult({ tone, text: msg });
      toast(msg, tone === "err" ? "error" : tone === "ok" ? "success" : "info");
      router.refresh();
    } catch (e) {
      const err = e as Error & { fields?: Record<string, string> };
      if (err.fields) setErrors(err.fields);
      setResult({ tone: "err", text: err.message || "Could not confirm the order" });
    } finally {
      setBusy(false);
    }
  };

  const field = (k: string) => errors[k] && <p className="mt-1 text-[12px] text-danger">{errors[k]}</p>;
  const lbl = "mb-1 block text-[12.5px] font-medium";

  return (
    <form
      className="space-y-3"
      onSubmit={(e) => {
        e.preventDefault();
        void submit();
      }}
    >
      {bookable ? (
        <>
          <p className="text-[13px] text-muted">
            Confirming also books <strong className="text-navy">Century Express</strong>{courier.env === "uat" ? " (UAT test environment)" : ""}. Check the parcel details:
          </p>
          <div className="grid gap-3 sm:grid-cols-4">
            <div>
              <label className={lbl} htmlFor="cf-weight">Weight (kg) *</label>
              <input id="cf-weight" className={adminInput} type="number" step="0.01" min="0.01" value={weight} onChange={(e) => setWeight(e.target.value)} />
              {field("weightKg")}
            </div>
            <div>
              <label className={lbl} htmlFor="cf-pieces">Pieces *</label>
              <input id="cf-pieces" className={adminInput} type="number" step="1" min="1" value={pieces} onChange={(e) => setPieces(e.target.value)} />
              {field("pieces")}
            </div>
            <div>
              <label className={lbl} htmlFor="cf-city">City *</label>
              <input id="cf-city" className={adminInput} value={city} onChange={(e) => setCity(e.target.value)} />
              {field("city")}
            </div>
            <div>
              <label className={lbl} htmlFor="cf-material">Material cost (AED)</label>
              <input id="cf-material" className={adminInput} type="number" step="0.01" min="0" value={material} onChange={(e) => setMaterial(e.target.value)} />
              {field("materialCost")}
            </div>
          </div>
          <div>
            <label className={lbl} htmlFor="cf-instr">Special instructions</label>
            <input id="cf-instr" className={adminInput} maxLength={300} value={instr} onChange={(e) => setInstr(e.target.value)} />
          </div>
          <p className="text-[12px] text-muted">Material cost is pre-filled with the Cash-on-Delivery amount due (0 when nothing is to be collected). Confirm its exact meaning with Century before live use.</p>
        </>
      ) : (
        <p className="text-[13px] text-muted">No automatic courier booking for this order: {courier.blocked}</p>
      )}
      <div className="flex flex-wrap items-center gap-4">
        <button type="submit" className={adminBtn} disabled={busy}>
          {busy ? <Loader2 className="h-4 w-4 animate-spin" aria-hidden /> : null}
          {busy ? (bookable ? "Confirming & booking…" : "Confirming…") : bookable ? "Confirm order & book courier" : "Confirm order"}
        </button>
        <label className="flex items-center gap-2 text-[13px]">
          <input type="checkbox" checked={notify} onChange={(e) => setNotify(e.target.checked)} /> Email the customer
        </label>
      </div>
      {(errors.fullName || errors.phone || errors.address) && (
        <ul className="list-disc pl-5 text-[12px] text-danger">{["fullName", "phone", "address"].map((k) => errors[k] && <li key={k}>{errors[k]}</li>)}</ul>
      )}
      {result && (
        <p role="status" className={`rounded-lg border p-2.5 text-[13px] ${result.tone === "ok" ? "border-success/30 bg-[#e5f5ec] text-success" : result.tone === "warn" ? "border-[#f1d9a6] bg-[#fffaf0] text-warning" : "border-danger/30 bg-[#fdeaea] text-danger"}`}>{result.text}</p>
      )}
    </form>
  );
}
