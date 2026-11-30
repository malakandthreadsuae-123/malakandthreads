/**
 * The search, mobile menu, cart and filter drawers are code-split so they don't slow the first paint.
 * Their code is fetched in the background once the page is idle (or as soon as a finger/mouse reaches
 * one of their buttons), so they open instantly on the first tap instead of after a download.
 */
let started = false;

export function preloadChrome() {
  if (started) return;
  started = true;
  void import("./search-overlay");
  void import("./mobile-menu");
  void import("./cart-drawer");
  void import("@/components/ui/drawer");
}

/** Call once on mount: preloads after the page has settled. */
export function schedulePreloadChrome() {
  if (started || typeof window === "undefined") return () => {};
  const w = window as Window & { requestIdleCallback?: (cb: () => void, o?: { timeout: number }) => number; cancelIdleCallback?: (id: number) => void };
  if (w.requestIdleCallback) {
    const id = w.requestIdleCallback(preloadChrome, { timeout: 2500 });
    return () => w.cancelIdleCallback?.(id);
  }
  const t = setTimeout(preloadChrome, 1500);
  return () => clearTimeout(t);
}
