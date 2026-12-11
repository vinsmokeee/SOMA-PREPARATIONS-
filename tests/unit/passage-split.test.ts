import { describe, expect, it } from "vitest";
import { joinPassage, splitPassage } from "@/lib/editor/passages";

const mk = (q: string) => `Read the passage.\n\nThe passage text.\n\n${q}`;
describe("splitPassage", () => {
  it("separates the shared passage from each question", () => {
    const r = splitPassage([mk("Q1?"), mk("Q2?\n\n(English)")]);
    expect(r.passage).toBe("Read the passage.\n\nThe passage text.");
    expect(r.tails).toEqual(["Q1?", "Q2?\n\n(English)"]);
    expect(joinPassage(r.passage, r.tails[1])).toBe(mk("Q2?\n\n(English)"));
  });
  it("treats picture passages (only a shared header) as plain questions", () => {
    const r = splitPassage(["Read the picture.\n\nQ1?", "Read the picture.\n\nQ2?"]);
    expect(r.passage).toBe("");
    expect(r.tails).toHaveLength(2);
  });
  it("never swallows a whole question into the passage", () => {
    const r = splitPassage([mk("Same?"), mk("Same?")]);
    expect(r.tails.every((t) => t.length > 0)).toBe(true);
  });
});
