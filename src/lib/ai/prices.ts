/**
 * AI prices in US dollars per million tokens, used only to ESTIMATE the weekly AI spend shown in Admin → AI spend.
 * The exact bill is always in the Anthropic console. Update a price here when Anthropic changes it.
 * Models that are not listed show their tokens and no cost (so nothing is invented).
 */
export const AI_PRICES_PER_MILLION: Record<string, { input: number; output: number }> = {
  // Opus 5.5 list price (third-party price pages, 6 Dec 2026; confirm on platform.claude.com/docs/en/about-claude/pricing).
  "claude-opus-5-5": { input: 4, output: 20 },
  // Sonnet 5.5 and Haiku 5.5 (third-party price pages, 6 Dec 2026). Haiku's price is for prompts up to 100,000 tokens,
  // which is all this site sends.
  "claude-sonnet-5-5": { input: 2, output: 10 },
  "claude-haiku-5-5": { input: 0.1, output: 0.5 },
};

export type TokenUse = { model: string; tin: number; tout: number };

/** Estimated cost in US dollars, or null when the model's price is not known. */
export function estimateCost(model: string, tin: number, tout: number): number | null {
  const p = AI_PRICES_PER_MILLION[model];
  if (!p) return null;
  return (tin * p.input + tout * p.output) / 1_000_000;
}

/** Sums the cost of several rows. `unpricedTokens` is the number of tokens that could not be priced. */
export function sumCost(rows: TokenUse[]): { cost: number; unpricedTokens: number } {
  let cost = 0;
  let unpricedTokens = 0;
  for (const r of rows) {
    const c = estimateCost(r.model, r.tin, r.tout);
    if (c === null) unpricedTokens += r.tin + r.tout;
    else cost += c;
  }
  return { cost, unpricedTokens };
}

export function formatUsd(v: number): string {
  if (v >= 100) return `$${v.toFixed(0)}`;
  if (v >= 1) return `$${v.toFixed(2)}`;
  return `$${v.toFixed(3)}`;
}
