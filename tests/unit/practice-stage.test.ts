import { describe, expect, it } from "vitest";
import { allowedStages, practiceStage } from "@/lib/student/practice-stage";

describe("practice stage", () => {
  it("a PE student cannot open ME and an ME student cannot open PE", () => {
    const pe = allowedStages({ PE: true, ME: false }, false);
    expect(practiceStage("ME", pe, "PE")).toBe("PE");
    const me = allowedStages({ PE: false, ME: true }, false);
    expect(practiceStage("PE", me, "ME")).toBe("ME");
  });
  it("both exams: the requested one, else the last used", () => {
    const both = allowedStages({ PE: true, ME: true }, false);
    expect(practiceStage("PE", both, "ME")).toBe("PE");
    expect(practiceStage(undefined, both, "ME")).toBe("ME");
  });
  it("nobody started: none; staff may open both", () => {
    expect(practiceStage("PE", allowedStages({ PE: false, ME: false }, false), null)).toBeNull();
    expect(allowedStages({ PE: false, ME: false }, true)).toEqual(["PE", "ME"]);
  });
});
