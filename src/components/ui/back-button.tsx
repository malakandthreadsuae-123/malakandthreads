"use client";

import { useEffect } from "react";
import { usePathname, useRouter } from "next/navigation";
import { ArrowLeft } from "lucide-react";
import { cn } from "@/lib/utils";

/** Pages seen in this tab since the site loaded. Client-side navigation keeps this module alive, so >1 means "back" stays on the site. */
let pagesSeen = 0;
let lastPath: string | null = null;

/** Mounted once in the store layout: counts page changes so BackButton knows whether there is a page to go back to. */
export function NavTracker() {
  const pathname = usePathname();
  useEffect(() => {
    // Count real page changes only (React may run this effect twice for the same page in development).
    if (pathname !== lastPath) {
      lastPath = pathname;
      pagesSeen += 1;
    }
  }, [pathname]);
  return null;
}

/** Goes back to the previous page on this site; if the visitor landed here directly (or from another site), opens `fallback` (the parent page). */
export function BackButton({ fallback, className }: { fallback: string; className?: string }) {
  const router = useRouter();
  const goBack = () => {
    let fromSameSite = false;
    try {
      fromSameSite = !!document.referrer && new URL(document.referrer).origin === window.location.origin;
    } catch {}
    if (pagesSeen > 1 || (fromSameSite && window.history.length > 1)) router.back();
    else router.push(fallback);
  };
  return (
    <button
      type="button"
      onClick={goBack}
      className={cn("inline-flex h-8 items-center gap-1.5 rounded-full border border-line bg-white pl-2.5 pr-3.5 text-[12px] font-medium text-charcoal transition hover:border-charcoal", className)}
    >
      <ArrowLeft className="h-3.5 w-3.5" aria-hidden />
      Back
    </button>
  );
}
