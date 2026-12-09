/**
 * When do the Premium packages open? Pure helper (no database), so it can be unit-tested.
 * Returns the date the first package opens, or null when nothing should be shown:
 * no sale date set, the sale already started, or the package is not on offer.
 */
export type PackageSale = { status: string; sale_starts_at: string | null };

export function packagesOpeningOn(rows: PackageSale[], now: Date = new Date()): string | null {
  let first: string | null = null;
  for (const r of rows) {
    if (!["available", "coming_soon"].includes(r.status) || !r.sale_starts_at) continue;
    const t = new Date(r.sale_starts_at).getTime();
    if (Number.isNaN(t) || t <= now.getTime()) continue;
    if (first === null || t < new Date(first).getTime()) first = r.sale_starts_at;
  }
  return first;
}
