import { TYPE_LABELS } from "@/lib/exam/types";
import type { QuestionType } from "@/lib/exam/types";

/** Result of public.question_mark_check: does this question's mark (a case: all parts together) match a row of the
 *  subject's RCSC layout? Mocks only use questions that match (founder, 14 Dec 2026). */
export type MarkCheck = {
  ok: boolean;
  marks: number;
  total: number;
  parts: number;
  in_group: boolean;
  allowed: number[];
  type: QuestionType;
  paper: string;
  unit: string | null;
};

const fmt = (n: number) => String(Number(n));
const list = (xs: number[]) => (xs.length <= 1 ? xs.map(fmt).join("") : `${xs.slice(0, -1).map(fmt).join(", ")} or ${fmt(xs[xs.length - 1])}`);

export function parseMarkCheck(raw: unknown): MarkCheck | null {
  if (!raw || typeof raw !== "object") return null;
  const r = raw as Record<string, unknown>;
  if (typeof r.ok !== "boolean") return null;
  return {
    ok: r.ok,
    marks: Number(r.marks),
    total: Number(r.total),
    parts: Number(r.parts),
    in_group: Boolean(r.in_group),
    allowed: Array.isArray(r.allowed) ? r.allowed.map(Number) : [],
    type: r.type as QuestionType,
    paper: String(r.paper ?? ""),
    unit: typeof r.unit === "string" ? r.unit : null,
  };
}

/** The same check with the marks the editor has typed but not saved yet. Null = fits (or nothing to compare with). */
export function markWarning(check: MarkCheck | null, typedMarks: string, typedType: string): { title: string; body: string } | null {
  if (!check || typedType !== check.type) return null;
  const typed = Number(typedMarks);
  if (!Number.isFinite(typed) || typed <= 0) return null;
  const total = check.in_group ? check.total - check.marks + typed : typed;
  const where = check.unit ? `${check.paper} (${check.unit})` : check.paper;
  const kind = TYPE_LABELS[check.type]?.toLowerCase() ?? "this kind of";
  if (check.allowed.length === 0) {
    return {
      title: "This kind of question is not in the RCSC paper",
      body: `${where} has no ${kind} questions in its latest RCSC layout, so this question will not appear in mocks. Check the question type.`,
    };
  }
  if (check.allowed.some((a) => Math.abs(a - total) < 0.001)) return null;
  return check.in_group
    ? {
        title: "Marks do not match the RCSC paper",
        body: `All ${check.parts} parts of this question add up to ${fmt(total)} marks, but in ${where} the RCSC paper gives ${kind} questions ${list(check.allowed)} marks. Check the marks of each part, or this question will not appear in mocks.`,
      }
    : {
        title: "Marks do not match the RCSC paper",
        body: `This question has ${fmt(total)} marks, but in ${where} the RCSC paper gives ${kind} questions ${list(check.allowed)} marks. Change the marks (under "More details"), or this question will not appear in mocks.`,
      };
}
