"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useState } from "react";
import { api } from "@/lib/client-api";

export function StockAdjust({ variantId, stock }: { variantId: string; stock: number }) {
  const router = useRouter();
  const [value, setValue] = useState(String(stock));
  const [busy, setBusy] = useState(false);
  const changed = Number(value) !== stock;
  return (
    <form
      className="flex items-center gap-1.5"
      onSubmit={async (e) => {
        e.preventDefault();
        const note = prompt("Reason for this stock change (optional):", "Stock count") ?? undefined;
        setBusy(true);
        try {
          await api("/api/admin/inventory/adjust", { body: { variantId, mode: "set", value: Number(value), note } });
          router.refresh();
        } catch (er) {
          alert(er instanceof Error ? er.message : "Failed");
        } finally {
          setBusy(false);
        }
      }}
    >
      <label className="sr-only" htmlFor={`st-${variantId}`}>New stock</label>
      <input id={`st-${variantId}`} type="number" min={0} value={value} onChange={(e) => setValue(e.target.value)} className="w-20 rounded border border-line px-2 py-1 text-[13px]" />
      <button type="submit" disabled={!changed || busy} className="rounded bg-charcoal px-2.5 py-1 text-[12px] text-ivory disabled:opacity-30">Set</button>
    </form>
  );
}

export type StockVariant = { id: string; label: string; stock: number };

/** Quantity on hand for every size/colour of one product, editable in place. Each change is logged like on the Inventory page. */
export function ProductStock({ productId, productName, variants }: { productId: string; productName: string; variants: StockVariant[] }) {
  const router = useRouter();
  const [edits, setEdits] = useState<Record<string, string>>({});
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);
  const changed = variants.filter((v) => edits[v.id] !== undefined && edits[v.id] !== String(v.stock));
  const valid = changed.every((v) => /^[0-9]+$/.test(edits[v.id]));
  const total = variants.reduce((n, v) => n + v.stock, 0);

  if (!variants.length) return <Link href={`/admin/products/${productId}`} className="text-[12px] text-muted underline">Add sizes to set stock</Link>;

  return (
    <form
      className="space-y-1.5"
      onSubmit={async (e) => {
        e.preventDefault();
        if (!changed.length || !valid) return;
        setBusy(true);
        setError(null);
        try {
          for (const v of changed) await api("/api/admin/inventory/adjust", { body: { variantId: v.id, mode: "set", value: Number(edits[v.id]), note: "Stock count" } });
          setEdits({});
        } catch (er) {
          setError(er instanceof Error ? er.message : "Could not save the stock");
        } finally {
          setBusy(false);
          router.refresh();
        }
      }}
    >
      <div className="flex flex-wrap gap-1.5">
        {variants.map((v) => (
          <label key={v.id} className="flex items-center gap-1 text-[12px]">
            <span className="text-muted">{v.label}</span>
            <input
              type="number"
              min={0}
              step={1}
              inputMode="numeric"
              aria-label={`Stock for ${productName} ${v.label}`}
              value={edits[v.id] ?? String(v.stock)}
              onChange={(e) => setEdits({ ...edits, [v.id]: e.target.value })}
              className={`w-16 rounded border border-line px-2 py-1 text-[13px] tabular-nums ${v.stock <= 0 ? "text-danger" : ""}`}
            />
          </label>
        ))}
      </div>
      <div className="flex items-center gap-2 text-[12px]">
        <span className={total <= 0 ? "text-danger" : "text-muted"}>Total: {total}</span>
        {changed.length > 0 && <button type="submit" disabled={busy || !valid} className="rounded bg-charcoal px-2.5 py-1 text-ivory disabled:opacity-30">{busy ? "Saving…" : "Save stock"}</button>}
      </div>
      {error && <p className="text-[12px] text-danger" role="alert">{error}</p>}
    </form>
  );
}
