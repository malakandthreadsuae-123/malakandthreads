"use client";

/** Footer "Cookie settings" button — opens the (lazy-loaded) consent banner. Kept separate so the footer does not pull in the banner code. */
export function CookieSettingsLink({ className }: { className?: string }) {
  return (
    <button type="button" className={className} onClick={() => window.dispatchEvent(new Event("mt:open-consent"))}>
      Cookie settings
    </button>
  );
}
