export type BadgeTone = "available" | "soon" | "opens" | "closed";

/**
 * The label on a package card (founder, 19 Dec 2026): "Available", "Coming soon" or "Opens on <date>".
 * After the exam the sale window closes and the label is "Opens in <next year>". A "coming soon" package with an opening date in the future shows the date; the database turns it to Available
 * by itself on that day (pg_cron job soma-open-packages).
 */
export function packageBadge(
  p: { status: string; sale_starts_at?: string | null; sale_ends_at?: string | null; cycle_year?: number | null; opening_note?: string | null },
  now: Date = new Date(),
  fmt: (iso: string) => string,
): { label: string; tone: BadgeTone } | null {
  // Sales closed after the exam (PE day / ME end): "Opens in <next year>".
  if (p.status === "available" && p.sale_ends_at && new Date(p.sale_ends_at).getTime() <= now.getTime()) {
    return { label: p.cycle_year ? `Opens in ${p.cycle_year + 1}` : "Opens next year", tone: "closed" };
  }
  if (p.status === "available") {
    const t = p.sale_starts_at ? new Date(p.sale_starts_at).getTime() : NaN;
    if (!Number.isNaN(t) && t > now.getTime()) return { label: `Opens on ${fmt(p.sale_starts_at!)}`, tone: "opens" };
    return { label: "Available", tone: "available" };
  }
  if (p.status === "coming_soon") {
    const t = p.sale_starts_at ? new Date(p.sale_starts_at).getTime() : NaN;
    if (!Number.isNaN(t) && t > now.getTime()) return { label: `Opens on ${fmt(p.sale_starts_at!)}`, tone: "opens" };
    return { label: p.opening_note?.trim() || "Coming soon", tone: "soon" };
  }
  return null;
}
