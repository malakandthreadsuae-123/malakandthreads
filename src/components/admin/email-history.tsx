"use client";

import { useRouter } from "next/navigation";
import { useState } from "react";
import { api } from "@/lib/client-api";
import { adminBtnOutline } from "./ui";

/** Re-sends one failed email (the server keeps a copy until it is delivered). */
export function EmailRetryButton({ emailId }: { emailId: string }) {
  const router = useRouter();
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);
  return (
    <span className="inline-flex items-center gap-2">
      <button
        type="button"
        className={`${adminBtnOutline} px-2.5 py-1 text-[11.5px]`}
        disabled={busy}
        onClick={async () => {
          setBusy(true);
          setMsg(null);
          try {
            const { result } = await api<{ result: string }>(`/api/admin/emails/${emailId}/retry`, { method: "POST" });
            setMsg(result === "SENT" ? "Sent" : result === "LOGGED" ? "Email not configured" : "Still failing");
            router.refresh();
          } catch (e) {
            setMsg(e instanceof Error ? e.message : "Failed");
          } finally {
            setBusy(false);
          }
        }}
      >
        {busy ? "Sending…" : "Retry"}
      </button>
      {msg && <span className="text-[11px] text-muted">{msg}</span>}
    </span>
  );
}
