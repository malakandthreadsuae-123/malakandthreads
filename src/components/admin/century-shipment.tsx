"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { AlertTriangle, CheckCircle2, Copy, Loader2, RefreshCw, Truck } from "lucide-react";
import { api } from "@/lib/client-api";
import { adminBtn, adminBtnOutline, adminInput } from "./ui";

export type CenturyEvent = { date: string | null; time: string | null; status: string | null; remark: string | null; depot: string | null };
export type CenturyPanelShipment = {
  bookingStatus: "REQUESTING" | "BOOKED" | "FAILED" | "UNCERTAIN" | null;
  consignmentNumber: string | null;
  providerEnv: string | null;
  bookedAt: string | null;
  bookingAttempts: number;
  courierStatus: string | null;
  courierStatusRemark: string | null;
  lastTrackedAt: string | null;
  lastError: string | null;
  lastErrorAt: string | null;
  payload: Record<string, unknown> | null;
  tracking: {
    bookingDate: string | null;
    bookingTime: string | null;
    bookingNumber: string | null;
    originDepot: string | null;
    destinationDepot: string | null;
    totalWeight: number | null;
    deliveryDate: string | null;
    events: CenturyEvent[];
  } | null;
  manualTrackingNumber: string | null;
};

type Props = {
  orderId: string;
  config: { ok: true; env: string } | { ok: false; reason: string };
  eligible: { ok: boolean; reason?: string };
  canWrite: boolean;
  /** Super Admin only: may discard a UAT test booking. */
  canDiscardTest: boolean;
  shipment: CenturyPanelShipment | null;
  defaults: { weightKg: number | null; city: string; specialInstruction: string; codDue: number | null };
};

/** Plain-language booking states shown to staff. */
const BOOKING_STATE: Record<string, { label: string; cls: string }> = {
  NONE: { label: "Not booked", cls: "bg-sand text-muted" },
  REQUESTING: { label: "Booking…", cls: "bg-[#fff4e0] text-warning" },
  BOOKED: { label: "Booked", cls: "bg-[#e5f5ec] text-success" },
  FAILED: { label: "Failed", cls: "bg-[#fdeaea] text-danger" },
  UNCERTAIN: { label: "Outcome unknown", cls: "bg-[#fff4e0] text-warning" },
};

const fmt = (iso: string | null) => (iso ? new Date(iso).toLocaleString("en-AE", { dateStyle: "medium", timeStyle: "short", timeZone: "Asia/Dubai" }) : "—");
const label = "mb-1 block text-[12px] font-medium";

export function CenturyShipmentPanel({ orderId, config, eligible, canWrite, canDiscardTest, shipment, defaults }: Props) {
  const router = useRouter();
  const s = shipment;
  const booked = s?.bookingStatus === "BOOKED" && s.consignmentNumber;
  const [weight, setWeight] = useState(defaults.weightKg != null ? String(defaults.weightKg) : "");
  const [pieces, setPieces] = useState("1");
  const [material, setMaterial] = useState("");
  const [domestic, setDomestic] = useState(true);
  const [city, setCity] = useState(defaults.city);
  const [instr, setInstr] = useState(defaults.specialInstruction);
  const [link, setLink] = useState("");
  const [busy, setBusy] = useState<null | "book" | "track" | "link" | "discard">(null);
  const [msg, setMsg] = useState<{ tone: "ok" | "err"; text: string } | null>(null);
  const [fieldErrors, setFieldErrors] = useState<Record<string, string>>({});
  const [copied, setCopied] = useState(false);

  const run = async (kind: "book" | "track" | "link" | "discard", fn: () => Promise<string>) => {
    setBusy(kind);
    setMsg(null);
    setFieldErrors({});
    try {
      setMsg({ tone: "ok", text: await fn() });
      router.refresh();
    } catch (e) {
      const err = e as Error & { fields?: Record<string, string> };
      if (err.fields) setFieldErrors(err.fields);
      setMsg({ tone: "err", text: err.message || "Request failed" });
      router.refresh();
    } finally {
      setBusy(null);
    }
  };

  const book = (confirmRetry = false) => {
    if (material.trim() === "") {
      setFieldErrors({ materialCost: "Enter the material cost (use 0 if none)" });
      return;
    }
    if (!confirm(config.ok && config.env === "live" ? "Book Century Express LIVE? This creates a REAL shipment and a real consignment number for this order." : "Book Century Express in the UAT TEST environment? This is a test booking, not a real shipment.")) return;
    void run("book", async () => {
      const r = await api<{ consignmentNumber: string }>(`/api/admin/orders/${orderId}/courier`, {
        method: "POST",
        body: { weightKg: weight, pieces, materialCost: material, isDomestic: domestic, city, specialInstruction: instr || null, confirmRetry },
      });
      return `Shipment booked — consignment number ${r.consignmentNumber}.`;
    });
  };

  const track = () =>
    run("track", async () => {
      const r = await api<{ status: string | null }>(`/api/admin/orders/${orderId}/courier/track`, { method: "POST" });
      return `Latest status: ${r.status ?? "not reported"}.`;
    });

  const linkIt = () =>
    run("link", async () => {
      const r = await api<{ consignmentNumber: string }>(`/api/admin/orders/${orderId}/courier/link`, { method: "POST", body: { consignmentNumber: link } });
      return `Consignment ${r.consignmentNumber} verified and linked.`;
    });

  const err = (k: string) => fieldErrors[k] && <p className="mt-1 text-[12px] text-danger">{fieldErrors[k]}</p>;

  return (
    <div className="space-y-4 text-[13.5px]">
      <div className="flex flex-wrap items-center gap-2">
        <span className="inline-flex items-center gap-1.5 font-medium"><Truck className="h-4 w-4" aria-hidden /> Century Express</span>
        {config.ok ? (
          <span className={`rounded px-2 py-0.5 text-[11px] font-semibold uppercase ${config.env === "live" ? "bg-success/15 text-success" : "bg-warning/15 text-warning"}`}>{config.env === "live" ? "LIVE · real shipments" : "UAT · test only"}</span>
        ) : (
          <span className="rounded bg-sand px-2 py-0.5 text-[11px] font-semibold uppercase text-muted">Not configured</span>
        )}
        {(() => {
          const st = BOOKING_STATE[s?.bookingStatus ?? "NONE"] ?? BOOKING_STATE.NONE;
          return <span className={`ml-auto rounded-full px-2.5 py-0.5 text-[12px] font-medium ${st.cls}`}>{st.label}</span>;
        })()}
        {s?.providerEnv && booked && config.ok && s.providerEnv !== config.env && <span className="w-full text-[12px] text-danger">Booked in {s.providerEnv.toUpperCase()}</span>}
      </div>

      {msg && (
        <p role="status" className={`rounded border p-2.5 text-[13px] ${msg.tone === "ok" ? "border-success/30 bg-success/10" : "border-danger/30 bg-danger/5 text-danger"}`}>
          {msg.tone === "ok" && <CheckCircle2 className="mr-1.5 inline h-4 w-4 text-success" aria-hidden />}
          {msg.text}
        </p>
      )}

      {booked ? (
        <>
          <div className="rounded border border-line bg-sand/40 p-3">
            <p className={`mb-2 rounded px-2 py-1 text-[12px] font-semibold ${s.providerEnv === "live" ? "bg-success/15 text-success" : "bg-warning/15 text-warning"}`}>{s.providerEnv === "live" ? "LIVE consignment — a real Century Express shipment" : "UAT TEST consignment — not a real shipment. Do not hand a parcel to Century for this number."}</p>
            <p className="text-[12px] text-muted">AWB / Consignment number</p>
            <p className="flex items-center gap-2 font-mono text-[18px] font-semibold">
              {s.consignmentNumber}
              <button
                type="button"
                className="text-muted hover:text-charcoal"
                aria-label="Copy consignment number"
                onClick={() => {
                  void navigator.clipboard?.writeText(s.consignmentNumber!);
                  setCopied(true);
                  setTimeout(() => setCopied(false), 1500);
                }}
              >
                <Copy className="h-4 w-4" aria-hidden />
              </button>
              {copied && <span className="font-sans text-[11px] font-normal text-success">Copied</span>}
            </p>
            <dl className="mt-2 grid grid-cols-[auto_1fr] gap-x-3 gap-y-1 text-[12.5px]">
              {typeof s.payload?.BookingRefNo === "string" && (<><dt className="text-muted">Order reference</dt><dd>{s.payload.BookingRefNo}</dd></>)}
              <dt className="text-muted">Latest tracking status</dt>
              <dd className="font-medium">{s.courierStatus ?? "Not tracked yet"}</dd>
              {s.courierStatusRemark && (<><dt className="text-muted">Remark</dt><dd>{s.courierStatusRemark}</dd></>)}
              <dt className="text-muted">Last update</dt>
              <dd>{fmt(s.lastTrackedAt)}</dd>
              <dt className="text-muted">Booking date</dt>
              <dd>{fmt(s.bookedAt)}</dd>
            </dl>
          </div>
          <button type="button" onClick={track} disabled={busy !== null || !config.ok} className={adminBtnOutline}>
            {busy === "track" ? <Loader2 className="h-4 w-4 animate-spin" aria-hidden /> : <RefreshCw className="h-4 w-4" aria-hidden />} Track shipment
          </button>

          {s.tracking && (
            <details className="rounded border border-line p-3" open={s.tracking.events.length > 0}>
              <summary className="cursor-pointer font-medium">Tracking history</summary>
              <dl className="mt-2 grid grid-cols-[auto_1fr] gap-x-3 gap-y-1 text-[12.5px]">
                {s.tracking.bookingDate && (<><dt className="text-muted">Booking date</dt><dd>{s.tracking.bookingDate} {s.tracking.bookingTime ?? ""}</dd></>)}
                {s.tracking.bookingNumber && (<><dt className="text-muted">Booking ref</dt><dd>{s.tracking.bookingNumber}</dd></>)}
                {(s.tracking.originDepot || s.tracking.destinationDepot) && (<><dt className="text-muted">Route</dt><dd>{s.tracking.originDepot ?? "?"} → {s.tracking.destinationDepot ?? "?"}</dd></>)}
                {s.tracking.totalWeight != null && (<><dt className="text-muted">Weight (Century)</dt><dd>{s.tracking.totalWeight} kg</dd></>)}
                {s.tracking.deliveryDate && (<><dt className="text-muted">Delivery date</dt><dd>{s.tracking.deliveryDate}</dd></>)}
              </dl>
              {s.tracking.events.length > 0 && (
                <ol className="mt-3 space-y-2 border-l border-line pl-3">
                  {[...s.tracking.events].reverse().map((e, i) => (
                    <li key={i} className="text-[12.5px]">
                      <strong>{e.status ?? "—"}</strong>
                      <span className="text-muted"> · {[e.date, e.time?.trim()].filter(Boolean).join(" ")}{e.depot ? ` · ${e.depot}` : ""}</span>
                      {e.remark && <p className="text-muted">{e.remark}</p>}
                    </li>
                  ))}
                </ol>
              )}
            </details>
          )}
        </>
      ) : (
        <>
          {s?.bookingStatus === "UNCERTAIN" && (
            <div className="rounded border border-warning/40 bg-[#fff9ec] p-3 text-[13px]">
              <p className="flex items-center gap-1.5 font-medium"><AlertTriangle className="h-4 w-4 text-warning" aria-hidden /> Booking outcome unknown</p>
              <p className="mt-1">Century Express did not give a clear answer, so a consignment <strong>may already exist</strong> for this order (reference shown below). Check with Century first. If they have a number, link it below. Only send again if Century confirms nothing was created.</p>
            </div>
          )}
          {s?.lastError && (
            <p className="rounded border border-danger/30 bg-danger/5 p-2.5 text-[12.5px] text-danger">
              <strong>Last error</strong> ({fmt(s.lastErrorAt)}): {s.lastError}
            </p>
          )}
          {s?.manualTrackingNumber && <p className="text-[12.5px] text-muted">Manual tracking number on file: {s.manualTrackingNumber}. Booking with Century will replace it.</p>}

          {!config.ok ? (
            <p className="rounded bg-sand/50 p-3 text-[13px]">{config.reason}</p>
          ) : !eligible.ok ? (
            <p className="rounded bg-sand/50 p-3 text-[13px]">{eligible.reason}</p>
          ) : !canWrite ? (
            <p className="text-[13px] text-muted">You need order-edit permission to book shipments.</p>
          ) : s?.bookingStatus === "REQUESTING" ? (
            <p className="flex items-center gap-2 text-[13px]"><Loader2 className="h-4 w-4 animate-spin" aria-hidden /> A booking request is in progress — refresh in a moment.</p>
          ) : (
            <form
              className="space-y-3"
              onSubmit={(e) => {
                e.preventDefault();
                book(s?.bookingStatus === "UNCERTAIN");
              }}
            >
              <div className="grid grid-cols-2 gap-3">
                <div>
                  <label className={label} htmlFor="cx-weight">Weight (kg) *</label>
                  <input id="cx-weight" className={adminInput} type="number" step="0.01" min="0.01" required value={weight} onChange={(e) => setWeight(e.target.value)} />
                  {err("weightKg")}
                </div>
                <div>
                  <label className={label} htmlFor="cx-pieces">Pieces (parcels) *</label>
                  <input id="cx-pieces" className={adminInput} type="number" step="1" min="1" required value={pieces} onChange={(e) => setPieces(e.target.value)} />
                  {err("pieces")}
                </div>
                <div>
                  <label className={label} htmlFor="cx-city">City *</label>
                  <input id="cx-city" className={adminInput} required value={city} onChange={(e) => setCity(e.target.value)} />
                  {err("city")}
                </div>
                <div>
                  <label className={label} htmlFor="cx-material">Material cost (AED) *</label>
                  <input id="cx-material" className={adminInput} type="number" step="0.01" min="0" value={material} onChange={(e) => setMaterial(e.target.value)} />
                  {defaults.codDue != null && (
                    <button type="button" className="mt-1 text-[11.5px] underline" onClick={() => setMaterial(String(defaults.codDue))}>
                      Use COD amount due (AED {defaults.codDue.toFixed(2)})
                    </button>
                  )}
                  {err("materialCost")}
                </div>
              </div>
              <p className="text-[11.5px] leading-snug text-muted">
                &ldquo;Material cost&rdquo; is sent exactly as entered. Confirm with Century Express whether it means the cash to collect (COD) or the declared goods value before using live bookings.
              </p>
              <label className="flex items-start gap-2 text-[13px]">
                <input type="checkbox" checked={domestic} onChange={(e) => setDomestic(e.target.checked)} className="mt-0.5" />
                <span>Domestic shipment (within the UAE) <span className="block text-[11.5px] text-muted">Sent as &ldquo;Isdomestic&rdquo;; Century&rsquo;s exact definition should be confirmed for live use.</span></span>
              </label>
              <div>
                <label className={label} htmlFor="cx-instr">Special instructions</label>
                <textarea id="cx-instr" className={adminInput} rows={2} maxLength={300} value={instr} onChange={(e) => setInstr(e.target.value)} />
              </div>
              {(fieldErrors.fullName || fieldErrors.phone || fieldErrors.address) && (
                <ul className="list-disc pl-5 text-[12px] text-danger">
                  {["fullName", "phone", "address"].map((k) => fieldErrors[k] && <li key={k}>{fieldErrors[k]}</li>)}
                </ul>
              )}
              <button type="submit" disabled={busy !== null} className={adminBtn}>
                {busy === "book" ? <Loader2 className="h-4 w-4 animate-spin" aria-hidden /> : <Truck className="h-4 w-4" aria-hidden />}
                {s?.bookingStatus === "UNCERTAIN" ? "Send booking again (Century confirmed none exists)" : s?.bookingStatus === "FAILED" ? "Retry Century booking" : config.ok && config.env === "live" ? "Book Century Express (LIVE)" : "Book Century Express (UAT test)"}
              </button>
            </form>
          )}

          {config.ok && canWrite && (s?.bookingStatus === "UNCERTAIN" || s?.bookingStatus === "FAILED") && (
            <div className="border-t border-line pt-3">
              <label className={label} htmlFor="cx-link">Already have a consignment number from Century?</label>
              <div className="flex gap-2">
                <input id="cx-link" className={adminInput} value={link} onChange={(e) => setLink(e.target.value)} placeholder="e.g. 75337954" />
                <button type="button" onClick={linkIt} disabled={busy !== null || link.trim().length < 3} className={adminBtnOutline}>
                  {busy === "link" && <Loader2 className="h-4 w-4 animate-spin" aria-hidden />} Verify &amp; link
                </button>
              </div>
            </div>
          )}
        </>
      )}

      {canDiscardTest && s?.providerEnv === "uat" && s.bookingStatus && s.bookingStatus !== "REQUESTING" && (
        <div className="rounded border border-warning/40 bg-[#fff9ec] p-3 text-[13px]">
          <p className="font-medium">This is a UAT test booking</p>
          <p className="mt-1 text-[12.5px]">It is not a real shipment. Discarding clears the test booking from this order so it can be booked again (for example in LIVE). The record is kept in the audit log and the order notes. LIVE shipments can never be discarded.</p>
          <button
            type="button"
            disabled={busy !== null}
            className={`${adminBtnOutline} mt-2`}
            onClick={() => {
              if (!confirm("Discard this UAT TEST booking? It is not a real shipment. The order can then be booked again. This is recorded in the audit log.")) return;
              void run("discard", async () => {
                await api(`/api/admin/orders/${orderId}/courier/discard-test`, { method: "POST", body: { confirm: true } });
                return "UAT test booking discarded. The order can be booked again.";
              });
            }}
          >
            {busy === "discard" && <Loader2 className="h-4 w-4 animate-spin" aria-hidden />} Discard UAT test booking
          </button>
        </div>
      )}

      {s?.payload && (
        <details className="rounded border border-line p-3">
          <summary className="cursor-pointer font-medium">Booking details sent to Century{s.bookingAttempts > 1 ? ` (${s.bookingAttempts} attempts)` : ""}</summary>
          <dl className="mt-2 grid grid-cols-[auto_1fr] gap-x-3 gap-y-1 text-[12.5px]">
            {Object.entries(s.payload).map(([k, v]) => (
              <div key={k} className="contents">
                <dt className="text-muted">{k}</dt>
                <dd className="break-words">{String(v)}</dd>
              </div>
            ))}
          </dl>
        </details>
      )}
    </div>
  );
}
