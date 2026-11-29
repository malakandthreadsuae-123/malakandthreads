"use client";

import Link from "next/link";
import Image from "next/image";
import { useState } from "react";
import { ArrowRight, ArrowUpRight } from "lucide-react";
import { cn } from "@/lib/utils";

export type SeasonItem = {
  id: string;
  title: string;
  eyebrow: string | null;
  subtitle: string | null;
  imageUrl: string | null;
  imageAlt: string | null;
  ctaLabel: string | null;
  href: string;
};

const pad = (n: number) => String(n + 1).padStart(2, "0");

/**
 * Seasonal collections — "season index".
 * Desktop: numbered list of seasons on the left, one large photo on the right that follows hover/focus.
 * Phones: season tabs above a single photo card.
 */
export function SeasonIndex({ title, subtitle, items }: { title: string; subtitle?: string | null; items: SeasonItem[] }) {
  const [active, setActive] = useState(0);
  if (!items.length) return null;
  const cur = items[Math.min(active, items.length - 1)];

  const photos = (sizes: string) =>
    items.map((s, i) =>
      s.imageUrl ? (
        <Image
          key={s.id}
          src={s.imageUrl}
          alt={i === active ? (s.imageAlt ?? s.title) : ""}
          fill
          sizes={sizes}
          quality={75}
          className={cn("object-cover object-[center_25%] transition-[opacity,transform] duration-700 ease-out", i === active ? "scale-100 opacity-100" : "scale-[1.04] opacity-0")}
        />
      ) : null,
    );

  return (
    <section className="overflow-hidden bg-sand/60 py-16 sm:py-24" aria-label={title}>
      <div className="container-luxe grid items-center gap-10 lg:grid-cols-[1fr_1.05fr] lg:gap-16">
        {/* ── left: heading + season list ── */}
        <div>
          <p className="flex items-center gap-3 text-[11px] font-medium uppercase tracking-[0.34em] text-gold-dark">
            <span className="h-px w-8 bg-gold" aria-hidden /> Shop by season
          </p>
          <h2 className="mt-4 font-serif text-4xl leading-[1.05] sm:text-5xl">{title}</h2>
          {subtitle && <p className="mt-3 max-w-md text-[15px] text-muted">{subtitle}</p>}

          {/* phones: tabs */}
          <div className="-mx-4 mt-8 overflow-x-auto px-4 [scrollbar-width:none] lg:hidden [&::-webkit-scrollbar]:hidden" role="tablist" aria-label="Seasons">
            <div className="flex w-max gap-2">
              {items.map((s, i) => (
                <button
                  key={s.id}
                  type="button"
                  role="tab"
                  aria-selected={i === active}
                  onClick={() => setActive(i)}
                  className={cn("whitespace-nowrap border px-4 py-2.5 text-[11.5px] font-medium uppercase tracking-[0.16em] transition", i === active ? "border-charcoal bg-charcoal text-ivory" : "border-line bg-white text-charcoal")}
                >
                  {s.title.replace(/ Collection$/, "")}
                </button>
              ))}
            </div>
          </div>

          {/* desktop: numbered index */}
          <ul className="mt-10 hidden border-t border-charcoal/15 lg:block">
            {items.map((s, i) => {
              const on = i === active;
              return (
                <li key={s.id} className="border-b border-charcoal/15">
                  <Link
                    href={s.href}
                    onMouseEnter={() => setActive(i)}
                    onFocus={() => setActive(i)}
                    className="group grid grid-cols-[3rem_1fr_auto] items-center gap-4 py-5 outline-none"
                  >
                    <span className={cn("font-serif text-[15px] transition-colors", on ? "text-gold-dark" : "text-muted")}>{pad(i)}</span>
                    <span>
                      <span className={cn("block font-serif text-[32px] leading-tight transition-colors xl:text-[38px]", on ? "text-charcoal" : "text-charcoal/40 group-hover:text-charcoal/70")}>{s.title}</span>
                      {s.eyebrow && (
                        <span className={cn("mt-1 block text-[11px] font-medium uppercase tracking-[0.24em] transition-colors", on ? "text-gold-dark" : "text-muted/70")}>{s.eyebrow}</span>
                      )}
                    </span>
                    <span className={cn("flex h-11 w-11 items-center justify-center rounded-full border transition-all duration-300", on ? "border-charcoal bg-charcoal text-ivory" : "border-charcoal/20 text-charcoal/50")} aria-hidden>
                      <ArrowUpRight className={cn("h-4 w-4 transition-transform duration-300", on && "rotate-45")} />
                    </span>
                  </Link>
                </li>
              );
            })}
          </ul>
        </div>

        {/* ── right: photo ── */}
        <Link href={cur.href} className="group relative block" aria-label={`${cur.ctaLabel || "Shop"} — ${cur.title}`}>
          <div className="relative aspect-[4/5] overflow-hidden bg-beige lg:aspect-[5/6]">
            {photos("(max-width: 1024px) 100vw, 50vw")}
            <span className="absolute inset-0 bg-gradient-to-t from-ink/70 via-ink/5 to-transparent" aria-hidden />
            <span className="absolute left-5 top-5 font-serif text-[64px] leading-none text-ivory/90 drop-shadow-sm sm:text-[80px]" aria-hidden>
              {pad(active)}
            </span>
            <span className="absolute inset-x-0 bottom-0 p-6 text-ivory sm:p-8">
              {cur.eyebrow && <span className="block text-[11px] font-medium uppercase tracking-[0.3em] text-gold">{cur.eyebrow}</span>}
              <span className="mt-2 block font-serif text-[34px] leading-tight sm:text-[42px]">{cur.title}</span>
              {cur.subtitle && <span className="mt-2 block max-w-md text-[14px] leading-relaxed text-ivory/80">{cur.subtitle}</span>}
              <span className="mt-5 inline-flex items-center gap-2 bg-ivory px-5 py-3 text-[11.5px] font-medium uppercase tracking-[0.2em] text-charcoal transition-colors group-hover:bg-gold">
                {cur.ctaLabel || "Shop now"} <ArrowRight className="h-4 w-4 transition-transform group-hover:translate-x-1" aria-hidden />
              </span>
            </span>
          </div>
        </Link>
      </div>
    </section>
  );
}
