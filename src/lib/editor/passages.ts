/**
 * Passage pages (founder, 12 Dec 2026): a reading passage is stored inside the stem of each of its questions as
 * "instruction, passage, then the question". The page shows the passage once and each question's own part below it.
 */
const blocks = (s: string) => s.split(/\n{2,}/);

export type SplitStems = { passage: string; tails: string[] };

/** Splits the stems of one passage into the shared passage text and each question's own part. */
export function splitPassage(stems: string[]): SplitStems {
  if (stems.length === 0) return { passage: "", tails: [] };
  const bs = stems.map(blocks);
  let k = 0;
  const min = Math.min(...bs.map((b) => b.length));
  while (k < min - 1 && bs.every((b) => b[k] === bs[0][k])) k++;
  // A header alone is not a passage (older Dzongkha passages are pictures): keep the whole stem as the question.
  if (k < 2 || stems.length < 2) return { passage: "", tails: stems.slice() };
  return { passage: bs[0].slice(0, k).join("\n\n"), tails: bs.map((b) => b.slice(k).join("\n\n")) };
}

export function joinPassage(passage: string, tail: string): string {
  const p = passage.trim();
  return p ? `${p}\n\n${tail.trim()}` : tail.trim();
}
