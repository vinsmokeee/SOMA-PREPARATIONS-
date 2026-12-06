import { sumCost, type TokenUse } from "./prices";

/** What `admin_ai_funds()` returns. */
export type FundsData = {
  has_baseline: boolean;
  baseline_at?: string;
  baseline_amount?: number;
  added_since?: number;
  entries: { id: number; kind: "added" | "balance"; amount_usd: number; note: string | null; created_at: string }[];
  since: TokenUse[];
  last28: TokenUse[];
};

export type FundsState = {
  remaining: number;
  spentSince: number;
  /** Average spend per week over the last 28 days. */
  weeklyBurn: number;
  /** Weeks of money left at that pace, or null when nothing has been spent lately. */
  weeksLeft: number | null;
  level: "ok" | "low" | "empty";
};

/** Remaining = starting balance + money added since - estimated spend since. An estimate: the Anthropic console is exact. */
export function computeFunds(d: FundsData): FundsState | null {
  if (!d.has_baseline) return null;
  const num = (v: unknown) => Number(v ?? 0);
  const rows = (r: TokenUse[]) => r.map((x) => ({ model: x.model, tin: num(x.tin), tout: num(x.tout) }));
  const spentSince = sumCost(rows(d.since)).cost;
  const remaining = num(d.baseline_amount) + num(d.added_since) - spentSince;
  const weeklyBurn = sumCost(rows(d.last28)).cost / 4;
  const weeksLeft = weeklyBurn > 0 ? Math.max(remaining, 0) / weeklyBurn : null;
  const level: FundsState["level"] = remaining <= 0 ? "empty" : remaining < 25 || (weeksLeft !== null && weeksLeft < 2) ? "low" : "ok";
  return { remaining, spentSince, weeklyBurn, weeksLeft, level };
}
