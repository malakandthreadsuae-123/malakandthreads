"use client";

import { useEffect, useRef, type CSSProperties, type ReactNode } from "react";
import { cn } from "@/lib/utils";

/**
 * Scroll-reveal wrapper — CSS transition + one shared IntersectionObserver (no animation library),
 * so it adds almost no JavaScript or hydration work. Reduced motion: the global
 * prefers-reduced-motion rule shortens the transition to ~0ms.
 */
let observer: IntersectionObserver | null = null;
function observe(el: Element) {
  if (typeof IntersectionObserver === "undefined") {
    el.setAttribute("data-shown", "");
    return () => {};
  }
  observer ??= new IntersectionObserver(
    (entries) => {
      for (const e of entries)
        if (e.isIntersecting) {
          e.target.setAttribute("data-shown", "");
          observer!.unobserve(e.target);
        }
    },
    { rootMargin: "0px 0px -60px 0px" },
  );
  observer.observe(el);
  return () => observer?.unobserve(el);
}

export function Reveal({ children, delay = 0, className, y = 24 }: { children: ReactNode; delay?: number; className?: string; y?: number }) {
  const ref = useRef<HTMLDivElement>(null);
  useEffect(() => (ref.current ? observe(ref.current) : undefined), []);
  return (
    <div ref={ref} className={cn("reveal", className)} style={{ "--reveal-y": `${y}px`, "--reveal-delay": `${delay}s` } as CSSProperties}>
      {children}
    </div>
  );
}
