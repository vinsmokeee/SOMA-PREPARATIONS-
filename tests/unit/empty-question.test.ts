import { readFileSync } from "node:fs";
import { describe, expect, it } from "vitest";
import { emptyQuestion } from "@/lib/admin/empty-question";

describe("emptyQuestion", () => {
  it("builds a blank PE and ME question", () => {
    expect(emptyQuestion("PE").question_type).toBe("mcq");
    expect(emptyQuestion("ME").question_type).toBe("essay");
    expect(emptyQuestion().options).toHaveLength(4);
  });
  it("is not exported from a client file (server pages call it; Sentry 19 Dec 2026)", () => {
    expect(readFileSync("src/components/admin/question-editor.tsx", "utf8")).not.toMatch(/export function emptyQuestion/);
  });
});
