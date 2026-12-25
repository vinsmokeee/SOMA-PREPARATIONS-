import { describe, expect, it } from "vitest";
import { isEvaluating, parseScoreSummary, scoreStatus, writtenLabel } from "@/lib/exam/score-summary";

const raw = {
  max: 100, total: 7, final: false, mcq_max: 10, mcq_score: 1, written_max: 90, written_score: 6,
  waiting: 1, marking: 1, failed: 0, feedback_only: 0, marked: 1, not_answered: 2,
  items: [{ exam_question_id: "a", state: "marked", score: 6, max: 10 }],
};

describe("one score out of the paper's full marks", () => {
  it("says 'marks so far' with both parts and what is still to be marked", () => {
    const st = scoreStatus(parseScoreSummary(raw)!);
    expect(st.title).toBe("Marks so far: 7 / 100");
    expect(st.parts).toBe("Multiple choice: 1 / 10 · Written so far: 6 / 90");
    expect(st.todo).toEqual(["1 answer is not marked yet: open it below and press Evaluate.", "1 answer is being marked now."]);
    expect(st.notes).toContain("2 written questions not answered: 0 marks.");
    expect(st.notes).toContain("The total becomes final when every answer you wrote is marked.");
  });
  it("says 'final marks' once everything is marked", () => {
    const st = scoreStatus(parseScoreSummary({ ...raw, final: true, waiting: 0, marking: 0, total: 62, written_score: 52, mcq_score: 10 })!);
    expect(st.title).toBe("Final marks: 62 / 100");
    expect(st.parts).toBe("Multiple choice: 10 / 10 · Written: 52 / 90");
    expect(st.todo).toEqual([]);
    expect(st.notes.some((n) => n.includes("becomes final"))).toBe(false);
  });
  it("leaves out the multiple-choice part on a written-only paper", () => {
    expect(scoreStatus(parseScoreSummary({ ...raw, mcq_max: 0, mcq_score: 0, written_max: 100 })!).parts).toBe("Written so far: 6 / 100");
  });
  it("labels each written question", () => {
    expect(writtenLabel("marked", 18, 25)?.text).toBe("Marked: 18 / 25");
    expect(writtenLabel("not_answered", 0, 25)?.text).toBe("Not answered: 0 marks");
    expect(writtenLabel("not_counted", 0, 25)?.text).toBe("Not chosen: not counted");
    expect(writtenLabel("to_evaluate", 0, 25)).toBeNull();
  });
  it("ignores anything that is not a summary", () => {
    expect(parseScoreSummary(null)).toBeNull();
    expect(parseScoreSummary({ total: 1 })).toBeNull();
  });

  it("shows the loading sign only while answers are being marked or about to be", () => {
    const base = { ...raw, waiting: 0, marking: 0 };
    expect(isEvaluating(parseScoreSummary({ ...base, marking: 2 }), 0)).toBe(true);
    expect(isEvaluating(parseScoreSummary({ ...base, waiting: 1 }), 5)).toBe(true);
    expect(isEvaluating(parseScoreSummary({ ...base, waiting: 1 }), 0)).toBe(false);
    expect(isEvaluating(parseScoreSummary({ ...base, delayed: 1 }), 5)).toBe(false);
    expect(isEvaluating(parseScoreSummary({ ...base, final: true }), 5)).toBe(false);
  });

  it("explains answers waiting for the student, the daily limit or the allowance", () => {
    const base = { ...raw, waiting: 0, marking: 0 };
    expect(scoreStatus(parseScoreSummary({ ...base, to_check: 1 })!).todo[0]).toMatch(/handwritten answer needs your check/);
    expect(scoreStatus(parseScoreSummary({ ...base, delayed: 2 })!).todo[0]).toMatch(/2 answers wait for the daily AI limit/);
    expect(scoreStatus(parseScoreSummary({ ...base, waiting: 1 })!, 0).todo[0]).toMatch(/used all your AI markings/);
    expect(writtenLabel("delayed", 0, 10)?.tone).toBe("warning");
  });
});
