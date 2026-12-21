/**
 * How long a written model answer should be for its marks (founder, 21 Dec 2026: answers for 10-15 mark questions
 * were far too short). A top candidate writes roughly 35-45 words per mark in the BCSE Main Examination; below 25
 * words per mark an answer is flagged for the editor.
 */
export const ANSWER_WORDS_PER_MARK = { low: 35, high: 45, flagBelow: 25 } as const;

/** The suggested length of a model answer, from the paper's word limit if it has one, otherwise from the marks. */
export function suggestedAnswerWords(marks: number, wordLimit?: number | null): { min: number; max: number } | null {
  if (wordLimit && wordLimit > 0) return { min: Math.round(wordLimit * 0.8), max: wordLimit };
  if (!(marks >= 3)) return null;
  return { min: Math.round(marks * ANSWER_WORDS_PER_MARK.low), max: Math.round(marks * ANSWER_WORDS_PER_MARK.high) };
}

/** Prompt wording for the suggested length, or "" when there is none. */
export function suggestedLengthText(marks: number, wordLimit?: number | null): string {
  const s = suggestedAnswerWords(marks, wordLimit);
  return s ? `; the model answer should be about ${s.min}-${s.max} words, full enough to earn every mark` : "";
}

export function wordCount(text: string): number {
  return text.trim().split(/\s+/).filter(Boolean).length;
}

/** A note for the editor when a model answer is too short for its marks (no word limit set), else null. */
export function tooShortForMarks(modelAnswer: string, marks: number | null | undefined, wordLimit?: number | null): string | null {
  if (wordLimit || !marks || marks < 5) return null;
  const words = wordCount(modelAnswer);
  const need = Math.round(marks * ANSWER_WORDS_PER_MARK.flagBelow);
  return words < need ? `Model answer is only ${words} words for ${marks} marks (expected at least ${need})` : null;
}
