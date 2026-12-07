import { QUOTES } from "./data";

/** Days since 1 Jan 1970 in Bhutan time (UTC+6), so the quote changes at midnight in Bhutan. */
export function bhutanDay(now: Date): number {
  return Math.floor((now.getTime() + 6 * 3_600_000) / 86_400_000);
}

/** The quote of the day: the same for every student on a given day, stepping through the list in a fixed shuffled order. */
export function quoteIndexForDay(day: number, count = QUOTES.length): number {
  // A fixed step that shares no factor with the count visits every quote before any repeats.
  let step = 7;
  while (gcd(step, count) !== 1) step += 2;
  return ((day % count) * step) % count;
}

function gcd(a: number, b: number): number {
  return b === 0 ? a : gcd(b, a % b);
}
