"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { Loader2, RefreshCw } from "lucide-react";
import { api } from "@/lib/client-api";

/** Fetches the latest Century Express status (getconsignmentstatus) for one order and saves it. Never books anything. */
export function CourierTrackButton({ orderId }: { orderId: string }) {
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const [err, setErr] = useState<string | null>(null);
  return (
    <span className="inline-flex flex-col items-end gap-1">
      <button
        type="button"
        disabled={busy}
        onClick={async () => {
          setBusy(true);
          setErr(null);
          try {
            await api(`/api/admin/orders/${orderId}/courier/track`, { method: "POST" });
            router.refresh();
          } catch (e) {
            setErr(e instanceof Error ? e.message : "Tracking failed");
          } finally {
            setBusy(false);
          }
        }}
        className="inline-flex items-center gap-1.5 rounded-lg border border-line bg-white px-2.5 py-1.5 text-[12.5px] font-medium text-navy transition hover:border-primary hover:text-primary disabled:opacity-50"
      >
        {busy ? <Loader2 className="h-3.5 w-3.5 animate-spin" aria-hidden /> : <RefreshCw className="h-3.5 w-3.5" aria-hidden />} Track
      </button>
      {err && <span role="alert" className="max-w-[200px] text-right text-[11.5px] text-danger">{err}</span>}
    </span>
  );
}
