/**
 * Reading passages (founder, 11 Dec 2026: "once I edit the passage, it should change for every question of it").
 * Every question of a passage carries the whole passage in its stem: instruction + passage, then its own question.
 * Blocks are separated by blank lines. The shared part is the leading blocks that all questions of the group have in common.
 */
const blocks = (s: string) => s.split(/\n{2,}/);

/** How many leading blocks two stems share. */
export function sharedBlocks(a: string, b: string): number {
  const x = blocks(a), y = blocks(b);
  let n = 0;
  while (n < x.length && n < y.length && x[n] === y[n]) n++;
  return n;
}

/**
 * Given the saved (old) stem, the edited (new) stem and one sibling's stem, returns the sibling's stem with the edited
 * passage in place, or null when the passage was not changed or the sibling does not share the old passage.
 * The part after the passage (the question itself) has the same number of blocks before and after the edit.
 */
export function syncPassage(oldStem: string, newStem: string, siblingStem: string): string | null {
  const o = blocks(oldStem), n = blocks(newStem), s = blocks(siblingStem);
  const k = sharedBlocks(oldStem, siblingStem);
  if (k < 2 || k >= o.length || k >= s.length) return null; // no shared passage, or nothing left for the question
  const tail = o.length - k;
  if (n.length <= tail) return null;
  const newPrefix = n.slice(0, n.length - tail);
  if (newPrefix.join("\n\n") === o.slice(0, k).join("\n\n")) return null; // passage unchanged
  return [...newPrefix, ...s.slice(k)].join("\n\n");
}
