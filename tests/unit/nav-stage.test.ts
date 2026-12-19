import { describe, expect, it } from "vitest";
import { stageFromPath, stageFromSearch, withStage } from "@/lib/student/nav-stage";

describe("menu follows the exam the student is in", () => {
  it("reads the exam from the PE and ME pages", () => {
    expect(stageFromPath("/dashboard/pe")).toBe("PE");
    expect(stageFromPath("/dashboard/me")).toBe("ME");
    expect(stageFromPath("/dashboard/me/paper/abc")).toBe("ME");
    expect(stageFromPath("/dashboard/history")).toBeNull();
    expect(stageFromPath("/dashboard/pending")).toBeNull();
  });
  it("reads ?stage= only when valid", () => {
    expect(stageFromSearch("?stage=PE")).toBe("PE");
    expect(stageFromSearch("?x=1&stage=ME")).toBe("ME");
    expect(stageFromSearch("?stage=XX")).toBeNull();
    expect(stageFromSearch("")).toBeNull();
  });
  it("adds the exam to a menu address", () => {
    expect(withStage("/dashboard/history", "PE")).toBe("/dashboard/history?stage=PE");
    expect(withStage("/dashboard/history?a=1", "ME")).toBe("/dashboard/history?a=1&stage=ME");
    expect(withStage("/dashboard/history", null)).toBe("/dashboard/history");
  });
});
