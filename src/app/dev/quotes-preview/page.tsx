import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { BottomNav } from "@/components/app/bottom-nav";
import { QuotesView } from "@/components/student/quotes-view";
import { QUOTES } from "@/lib/quotes/data";
import { bhutanDay, quoteIndexForDay } from "@/lib/quotes/pick";

export const metadata: Metadata = { title: "Quotes preview", robots: { index: false } };
export const instant = false;

/** Development-only preview of the Quotes tab (SOMA_PUBLIC_DATA=fixture only). */
export default async function QuotesPreviewPage() {
  await connection();
  if (process.env.SOMA_PUBLIC_DATA !== "fixture") notFound();
  const n = QUOTES.length;
  const day = bhutanDay(new Date());
  const start = quoteIndexForDay(day, n);
  const step = (((quoteIndexForDay(day + 1, n) - start) % n) + n) % n;
  return (
    <div className="px-4 pb-24 pt-8">
      <QuotesView quotes={QUOTES} start={start} step={step} />
      <BottomNav />
    </div>
  );
}
