/** One score out of the paper's full marks (public.attempt_score_summary): multiple choice + written marks,
 *  "marks so far" until every written answer the student wrote is marked, then "final" (founder, 14 Dec 2026). */
export type WrittenState = "marked" | "not_answered" | "to_evaluate" | "to_check" | "marking" | "delayed" | "failed" | "feedback_only" | "not_counted";
export type ScoreSummary = {
  max: number; total: number; final: boolean;
  mcq_max: number; mcq_score: number; written_max: number; written_score: number;
  waiting: number; to_check: number; marking: number; delayed: number; failed: number; feedback_only: number; marked: number; not_answered: number;
  items: { exam_question_id: string; state: WrittenState; score: number; max: number }[];
};

const num = (v: unknown) => Number(v ?? 0) || 0;
const fmt = (n: number) => String(Math.round(n * 100) / 100);
const plural = (n: number, one: string, many: string) => `${n} ${n === 1 ? one : many}`;

export function parseScoreSummary(raw: unknown): ScoreSummary | null {
  if (!raw || typeof raw !== "object") return null;
  const r = raw as Record<string, unknown>;
  if (typeof r.final !== "boolean") return null;
  const items = Array.isArray(r.items) ? (r.items as Record<string, unknown>[]).map((i) => ({
    exam_question_id: String(i.exam_question_id), state: i.state as WrittenState, score: num(i.score), max: num(i.max),
  })) : [];
  return {
    max: num(r.max), total: num(r.total), final: r.final,
    mcq_max: num(r.mcq_max), mcq_score: num(r.mcq_score), written_max: num(r.written_max), written_score: num(r.written_score),
    waiting: num(r.waiting), to_check: num(r.to_check), marking: num(r.marking), delayed: num(r.delayed), failed: num(r.failed), feedback_only: num(r.feedback_only),
    marked: num(r.marked), not_answered: num(r.not_answered), items,
  };
}

/** The plain words under the score. */
export function scoreStatus(s: ScoreSummary, markingsLeft?: number): { title: string; parts: string; todo: string[]; notes: string[] } {
  const parts = [
    s.mcq_max > 0 ? `Multiple choice: ${fmt(s.mcq_score)} / ${fmt(s.mcq_max)}` : null,
    `Written${s.final ? "" : " so far"}: ${fmt(s.written_score)} / ${fmt(s.written_max)}`,
  ].filter(Boolean).join(" · ");
  const todo = [
    s.waiting ? (markingsLeft === 0
      ? `${plural(s.waiting, "answer was", "answers were")} not marked: you have used all the AI markings in your plan. Compare ${s.waiting === 1 ? "it" : "them"} with the model answer below.`
      : `${plural(s.waiting, "answer is", "answers are")} not marked yet: open ${s.waiting === 1 ? "it" : "each"} below and press Evaluate.`) : null,
    s.to_check ? `${plural(s.to_check, "handwritten answer needs", "handwritten answers need")} your check: open ${s.to_check === 1 ? "it" : "each"} below, upload or check the text, and marking starts by itself.` : null,
    s.marking ? `${plural(s.marking, "answer is", "answers are")} being marked now.` : null,
    s.delayed ? `${plural(s.delayed, "answer waits", "answers wait")} for the daily AI limit and will be marked by itself later (by tomorrow at the latest).` : null,
    s.failed ? `${plural(s.failed, "answer", "answers")} could not be marked: open ${s.failed === 1 ? "it" : "each"} below and try again.` : null,
  ].filter(Boolean) as string[];
  const notes = [
    s.final ? null : "The total becomes final when every answer you wrote is marked.",
    s.not_answered ? `${plural(s.not_answered, "written question", "written questions")} not answered: 0 marks.` : null,
    s.feedback_only ? `${plural(s.feedback_only, "answer has", "answers have")} feedback only (no marking guide), so no marks were added for ${s.feedback_only === 1 ? "it" : "them"}.` : null,
    "Written marks are AI marks: a guide, not official RCSC marks.",
  ].filter(Boolean) as string[];
  return { title: `${s.final ? "Final marks" : "Marks so far"}: ${fmt(s.total)} / ${fmt(s.max)}`, parts, todo, notes };
}

/** The label of one written question in the list. */
export function writtenLabel(state: WrittenState | undefined, score: number, max: number): { text: string; tone: "green" | "warning" | "neutral" | "danger" } | null {
  switch (state) {
    case "marked": return { text: `Marked: ${fmt(score)} / ${fmt(max)}`, tone: "green" };
    case "not_answered": return { text: "Not answered: 0 marks", tone: "neutral" };
    case "marking": return { text: "Being marked", tone: "warning" };
    case "delayed": return { text: "Waiting: marked later today or tomorrow", tone: "warning" };
    case "failed": return { text: "Could not be marked: try again", tone: "danger" };
    case "feedback_only": return { text: "Feedback only (no mark)", tone: "neutral" };
    case "not_counted": return { text: "Not chosen: not counted", tone: "neutral" };
    default: return null; // "to_evaluate", "to_check": the page shows its own step (check text, evaluate)
  }
}

/** True while the page should show "Evaluating your answers…": answers are being marked, or ready answers are about to be
 *  put in the queue (only if the student still has AI markings left). */
export function isEvaluating(s: ScoreSummary | null, markingsLeft: number): boolean {
  if (!s || s.final) return false;
  return s.marking > 0 || (s.waiting > 0 && markingsLeft > 0);
}
