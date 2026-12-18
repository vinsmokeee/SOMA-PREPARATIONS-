import { describe, expect, it } from "vitest";
import { autoVerifyAfterSave, type ReviewClient } from "@/lib/editor/auto-verify";

function fake(status: string, flagged: boolean, failVerify?: string) {
  const calls: string[] = [];
  const db: ReviewClient = {
    from: () => ({ select: () => ({ eq: () => ({ maybeSingle: async () => ({ data: { status, flagged } }) }) }) }),
    rpc: async (fn, args) => {
      calls.push(fn === "review_question" ? `${fn}:${args._action}` : `${fn}:${args._flagged}`);
      return { error: fn === "review_question" && args._action === "verify" && failVerify ? { message: failVerify } : null };
    },
  };
  return { db, calls };
}

describe("autoVerifyAfterSave", () => {
  it("verifies a question that is awaiting review", async () => {
    const { db, calls } = fake("awaiting_review", false);
    expect((await autoVerifyAfterSave(db, "q1")).state).toBe("verified");
    expect(calls).toEqual(["review_question:verify"]);
  });
  it("sends an AI-written question for review first, then verifies, and clears the flag", async () => {
    const { db, calls } = fake("ai_generated", true);
    expect((await autoVerifyAfterSave(db, "q1")).state).toBe("verified");
    expect(calls).toEqual(["review_question:submit", "review_question:verify", "set_question_flag:false"]);
  });
  it("tells the editor what is missing and keeps the flag", async () => {
    const { db, calls } = fake("awaiting_review", true, "EXPLANATION_REQUIRED");
    const r = await autoVerifyAfterSave(db, "q1");
    expect(r.state).toBe("incomplete");
    expect(r.message).toContain("add an explanation");
    expect(calls).toEqual(["review_question:verify"]);
  });
  it("leaves verified and published questions alone", async () => {
    for (const st of ["verified", "published", "rejected", "archived"]) {
      const { db, calls } = fake(st, false);
      expect((await autoVerifyAfterSave(db, "q1")).state).toBe("unchanged");
      expect(calls).toEqual([]);
    }
  });
  it("removes the flag when a verified or published flagged question is edited and saved (18 Dec 2026)", async () => {
    for (const st of ["verified", "published"]) {
      const { db, calls } = fake(st, true);
      expect((await autoVerifyAfterSave(db, "q1")).state).toBe("unchanged");
      expect(calls).toEqual(["set_question_flag:false"]);
    }
  });
  it("does not touch the flag of rejected or archived questions", async () => {
    for (const st of ["rejected", "archived"]) {
      const { db, calls } = fake(st, true);
      await autoVerifyAfterSave(db, "q1");
      expect(calls).toEqual([]);
    }
  });
});
