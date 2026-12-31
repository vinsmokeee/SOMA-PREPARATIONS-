import { describe, expect, it } from "vitest";
import { homeStage } from "@/lib/student/home-stage";

describe("homeStage", () => {
  it("opens ME for an ME subscriber with a subject", () => {
    expect(homeStage({ mePremium: true, meSubjectChosen: true, peStarted: true })).toBe("ME");
  });
  it("keeps a PE student on PE, even with an ME subject chosen but not paid for", () => {
    expect(homeStage({ mePremium: false, meSubjectChosen: true, peStarted: true })).toBe("PE");
    expect(homeStage({ mePremium: true, meSubjectChosen: false, peStarted: true })).toBe("PE");
  });
  it("sends a new ME subscriber to choose the subject", () => {
    expect(homeStage({ mePremium: true, meSubjectChosen: false, peStarted: false })).toBe("ME");
  });
  it("shows the PE / ME choice otherwise", () => {
    expect(homeStage({ mePremium: false, meSubjectChosen: true, peStarted: false })).toBeNull();
  });
});
