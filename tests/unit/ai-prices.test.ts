import { describe, expect, it } from "vitest";
import { estimateCost, formatUsd, sumCost } from "@/lib/ai/prices";

describe("AI price estimate", () => {
  it("prices Opus 5.5 from the per-million list price", () => {
    // 3,000 in x $4 + 1,500 out x $20 per million = $0.012 + $0.030
    expect(estimateCost("claude-opus-5-5", 3000, 1500)).toBeCloseTo(0.042, 6);
  });
  it("does not invent a price for an unknown model", () => {
    expect(estimateCost("claude-something-new", 1000, 1000)).toBeNull();
  });
  it("sums known costs and counts the tokens it could not price", () => {
    const r = sumCost([
      { model: "claude-opus-5-5", tin: 1_000_000, tout: 0 },
      { model: "other", tin: 10, tout: 5 },
    ]);
    expect(r.cost).toBeCloseTo(4, 6);
    expect(r.unpricedTokens).toBe(15);
  });
  it("formats small and large amounts", () => {
    expect(formatUsd(0.042)).toBe("$0.042");
    expect(formatUsd(12.345)).toBe("$12.35");
    expect(formatUsd(1234.5)).toBe("$1235");
  });
});
