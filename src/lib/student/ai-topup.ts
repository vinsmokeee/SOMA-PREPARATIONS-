/** AI marking top-ups (founder, 25 Dec 2026). Only ME Premium students see them; the database (my_ai_topup) decides that. */

export type Allowance = { limit: number; used: number; remaining: number; plan: string; unlimited?: boolean };
export type TopupPack = { slug: string; name: string; price: number; markings: number; open: boolean };
export type AiTopup = Allowance & { waiting: number; packs: TopupPack[] };

/** From this many markings left, ME students are reminded. */
export const LOW_MARKINGS = 10;

/** The markings left when an ME Premium student should be reminded; null when nothing should be shown. */
export function lowMarkings(a: Allowance | null | undefined): number | null {
  return a && a.plan === "me" && !a.unlimited && a.remaining <= LOW_MARKINGS ? a.remaining : null;
}
