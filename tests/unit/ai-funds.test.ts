import { describe, expect, it } from "vitest";
import { computeFunds, type FundsData } from "@/lib/ai/funds";

const base: FundsData = { has_baseline: true, baseline_amount: 0, added_since: 1000, entries: [], since: [], last28: [] };

describe("AI funds", () => {
  it("returns null before any funds are recorded", () => {
    expect(computeFunds({ ...base, has_baseline: false })).toBeNull();
  });
  it("subtracts the estimated spend from the money added", () => {
    // 1,000,000 Opus input tokens = $4
    const f = computeFunds({ ...base, since: [{ model: "claude-opus-5-5", tin: 1_000_000, tout: 0 }] });
    expect(f?.remaining).toBeCloseTo(996, 6);
    expect(f?.spentSince).toBeCloseTo(4, 6);
    expect(f?.level).toBe("ok");
  });
  it("counts a balance read from the console as the starting point", () => {
    const f = computeFunds({ ...base, baseline_amount: 200, added_since: 50 });
    expect(f?.remaining).toBe(250);
  });
  it("estimates the weeks left from the last 28 days", () => {
    // $8 over 28 days = $2 a week; $20 left = 10 weeks
    const f = computeFunds({ ...base, baseline_amount: 20, added_since: 0, last28: [{ model: "claude-opus-5-5", tin: 2_000_000, tout: 0 }] });
    expect(f?.weeklyBurn).toBeCloseTo(2, 6);
    expect(f?.weeksLeft).toBeCloseTo(10, 6);
  });
  it("warns when little is left and when it has run out", () => {
    expect(computeFunds({ ...base, baseline_amount: 10, added_since: 0 })?.level).toBe("low");
    expect(computeFunds({ ...base, baseline_amount: 0, added_since: 0 })?.level).toBe("empty");
    // plenty of money but only one week of it at the current pace
    const fast = computeFunds({ ...base, baseline_amount: 100, added_since: 0, last28: [{ model: "claude-opus-5-5", tin: 100_000_000, tout: 0 }] });
    expect(fast?.level).toBe("low");
  });
  it("accepts numbers that arrive as strings from the database", () => {
    const f = computeFunds({ ...base, baseline_amount: "100" as unknown as number, added_since: "0" as unknown as number });
    expect(f?.remaining).toBe(100);
  });
});
