export type BadgeTone = "available" | "soon" | "opens";

/**
 * The label on a package card (founder, 19 Dec 2026): "Available", "Coming soon" or "Opens on <date>".
 * A "coming soon" package with an opening date in the future shows the date; the database turns it to Available
 * by itself on that day (pg_cron job soma-open-packages).
 */
export function packageBadge(
  p: { status: string; sale_starts_at?: string | null },
  now: Date = new Date(),
  fmt: (iso: string) => string,
): { label: string; tone: BadgeTone } | null {
  if (p.status === "available") {
    const t = p.sale_starts_at ? new Date(p.sale_starts_at).getTime() : NaN;
    if (!Number.isNaN(t) && t > now.getTime()) return { label: `Opens on ${fmt(p.sale_starts_at!)}`, tone: "opens" };
    return { label: "Available", tone: "available" };
  }
  if (p.status === "coming_soon") {
    const t = p.sale_starts_at ? new Date(p.sale_starts_at).getTime() : NaN;
    if (!Number.isNaN(t) && t > now.getTime()) return { label: `Opens on ${fmt(p.sale_starts_at!)}`, tone: "opens" };
    return { label: "Coming soon", tone: "soon" };
  }
  return null;
}
