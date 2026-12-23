import type { Metadata } from "next";
import { QuotesView } from "@/components/student/quotes-view";
import { requireUser } from "@/lib/auth/dal";
import { QUOTES } from "@/lib/quotes/data";
import { bhutanDay, quoteIndexForDay } from "@/lib/quotes/pick";

export const metadata: Metadata = { title: "Quotes" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

export default async function QuotesPage() {
  await requireUser("/dashboard/quotes");
  const day = bhutanDay(new Date());
  const n = QUOTES.length;
  const start = quoteIndexForDay(day, n);
  // "Next" moves by the same fixed step the daily pick uses, so students see every quote before any repeats.
  const step = quoteIndexForDay(day + 1, n) - start;
  return <QuotesView quotes={QUOTES} start={start} step={((step % n) + n) % n} />;
}
