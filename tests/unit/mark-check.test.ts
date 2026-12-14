import { describe, expect, it } from "vitest";
import { markWarning, parseMarkCheck } from "@/lib/admin/mark-check";

const base = { ok: false, marks: 7, total: 7, parts: 1, in_group: false, allowed: [5, 20], type: "descriptive", paper: "Technical Paper III", unit: "Civil Engineering" };

describe("marks warning on the question page", () => {
  it("warns when a single question's marks are not in the RCSC layout", () => {
    const w = markWarning(parseMarkCheck(base), "7", "descriptive");
    expect(w?.title).toBe("Marks do not match the RCSC paper");
    expect(w?.body).toContain("5 or 20 marks");
    expect(w?.body).toContain("Technical Paper III (Civil Engineering)");
  });
  it("clears as soon as the typed marks fit", () => {
    expect(markWarning(parseMarkCheck(base), "5", "descriptive")).toBeNull();
    expect(markWarning(parseMarkCheck(base), "20", "descriptive")).toBeNull();
  });
  it("checks a case on all its parts together, with the typed marks", () => {
    const c = parseMarkCheck({ ...base, in_group: true, parts: 3, marks: 4, total: 16, allowed: [20] });
    expect(markWarning(c, "4", "descriptive")?.body).toContain("All 3 parts of this question add up to 16 marks");
    expect(markWarning(c, "8", "descriptive")).toBeNull();
  });
  it("says when the question type is not in the paper at all", () => {
    expect(markWarning(parseMarkCheck({ ...base, allowed: [] }), "5", "descriptive")?.title).toBe("This kind of question is not in the RCSC paper");
  });
  it("stays quiet when there is nothing to compare with", () => {
    expect(markWarning(null, "7", "descriptive")).toBeNull();
    expect(markWarning(parseMarkCheck(null), "7", "descriptive")).toBeNull();
    expect(markWarning(parseMarkCheck(base), "7", "essay")).toBeNull();
  });
});
