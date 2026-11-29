"use client";

import { useState } from "react";
import { Loader2, PlugZap } from "lucide-react";
import { api } from "@/lib/client-api";
import { adminBtnOutline } from "./ui";

/** Checks Century Express login from the server. The token is never sent to the browser. */
export function CourierTestButton() {
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<{ ok: boolean; text: string } | null>(null);
  return (
    <span className="inline-flex flex-wrap items-center gap-3">
      <button
        type="button"
        className={adminBtnOutline}
        disabled={busy}
        onClick={async () => {
          setBusy(true);
          setMsg(null);
          try {
            const r = await api<{ message: string }>("/api/admin/courier/test", { method: "POST" });
            setMsg({ ok: true, text: r.message });
          } catch (e) {
            setMsg({ ok: false, text: e instanceof Error ? e.message : "Connection failed" });
          } finally {
            setBusy(false);
          }
        }}
      >
        {busy ? <Loader2 className="h-4 w-4 animate-spin" aria-hidden /> : <PlugZap className="h-4 w-4" aria-hidden />} Test connection
      </button>
      {msg && <span role="status" className={`text-[13px] ${msg.ok ? "text-success" : "text-danger"}`}>{msg.text}</span>}
    </span>
  );
}
