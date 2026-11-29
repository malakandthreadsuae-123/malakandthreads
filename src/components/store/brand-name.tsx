import { cn } from "@/lib/utils";

/**
 * Brand name with any trailing "(…)" note — e.g. "Khaadi (Red Tags)" — rendered smaller,
 * so the brand itself stays the focus in large headings.
 */
export function BrandName({ name, noteClassName }: { name: string; noteClassName?: string }) {
  const m = /^(.*?)\s*(\([^)]*\))\s*$/.exec(name);
  if (!m) return <>{name}</>;
  return (
    <>
      {m[1]}{" "}
      <span className={cn("whitespace-nowrap align-middle text-[0.45em] font-normal tracking-[0.04em] opacity-85", noteClassName)}>{m[2]}</span>
    </>
  );
}
