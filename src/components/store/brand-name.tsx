import { cn } from "@/lib/utils";

/**
 * Brand name with a trailing "(…)" note — e.g. "Khaadi (Red Tags)". The note is shown small, in the
 * same colour as the name, sitting at the bottom right of the brand name.
 */
export function BrandName({ name, noteClassName }: { name: string; noteClassName?: string }) {
  const m = /^(.*?)\s*(\([^)]*\))\s*$/.exec(name);
  if (!m) return <>{name}</>;
  return (
    <>
      {m[1]}
      <span className={cn("ml-[0.25em] whitespace-nowrap align-baseline font-sans text-[0.22em] font-medium tracking-[0.04em]", noteClassName)}>{m[2]}</span>
    </>
  );
}
