import { describe, expect, it } from "vitest";
import { syncPassage } from "@/lib/editor/passage-sync";

const head = "Read the passage and answer the question.";
const mk = (p: string, q: string) => `${head}\n\n${p}\n\n${q}`;

describe("syncPassage", () => {
  it("copies an edited passage to a sibling and keeps the sibling's own question", () => {
    expect(syncPassage(mk("Old text.", "Q1?"), mk("New text.", "Q1?"), mk("Old text.", "Q2?"))).toBe(mk("New text.", "Q2?"));
  });
  it("copes with a passage that gets longer", () => {
    expect(syncPassage(mk("Old.", "Q1?"), `${head}\n\nOld.\n\nMore.\n\nQ1?`, mk("Old.", "Q2?"))).toBe(`${head}\n\nOld.\n\nMore.\n\nQ2?`);
  });
  it("does nothing when only the question changed", () => {
    expect(syncPassage(mk("Old text.", "Q1?"), mk("Old text.", "Q1 changed?"), mk("Old text.", "Q2?"))).toBeNull();
  });
  it("does nothing for a sibling with a different passage", () => {
    expect(syncPassage(mk("Old text.", "Q1?"), mk("New text.", "Q1?"), mk("Other text.", "Q2?"))).toBeNull();
  });
});
