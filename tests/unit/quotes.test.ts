import { describe, expect, it } from "vitest";
import { QUOTES } from "@/lib/quotes/data";
import { bhutanDay, quoteIndexForDay } from "@/lib/quotes/pick";

describe("quotes", () => {
  it("has at least 350 quotes, all short, none empty or repeated", () => {
    expect(QUOTES.length).toBeGreaterThanOrEqual(350);
    const seen = new Set<string>();
    for (const q of QUOTES) {
      expect(q.text.length, q.text).toBeGreaterThan(8);
      expect(q.text.length, q.text).toBeLessThanOrEqual(110);
      const k = q.text.toLowerCase();
      expect(seen.has(k), `duplicate: ${q.text}`).toBe(false);
      seen.add(k);
      if (q.author) expect(q.author.length).toBeLessThan(40);
    }
  });
  it("shows every quote once before any repeats", () => {
    const n = QUOTES.length;
    const seen = new Set<number>();
    for (let d = 20_000; d < 20_000 + n; d++) seen.add(quoteIndexForDay(d, n));
    expect(seen.size).toBe(n);
  });
  it("changes at midnight in Bhutan (UTC+6)", () => {
    expect(bhutanDay(new Date("2026-12-07T17:59:00Z"))).toBe(bhutanDay(new Date("2026-12-07T00:00:00Z")));
    expect(bhutanDay(new Date("2026-12-07T18:00:00Z"))).toBe(bhutanDay(new Date("2026-12-07T00:00:00Z")) + 1);
  });
});
