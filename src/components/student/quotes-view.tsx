"use client";

import { useState } from "react";
import { ChevronLeft, ChevronRight, Quote as QuoteIcon } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import type { Quote } from "@/lib/quotes/data";

/** Quote of the day with Previous / Next. The list is shown in a fixed order starting from today's quote. */
export function QuotesView({ quotes, start, step }: { quotes: readonly Quote[]; start: number; step: number }) {
  const [offset, setOffset] = useState(0);
  const n = quotes.length;
  const q = quotes[(((start + offset * step) % n) + n) % n];
  const btn = "inline-flex h-11 items-center gap-1 rounded-full bg-white px-5 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]";
  return (
    <div className="mx-auto max-w-lg">
      <PageTitle title="Quotes" description="A short thought to start your study." />
      <div className="relative overflow-hidden rounded-3xl bg-gradient-to-br from-[#7c4a2d] to-[#a8703f] p-7 text-white shadow-md">
        <QuoteIcon className="size-8 opacity-60" aria-hidden />
        <p className="mt-4 font-serif text-2xl font-semibold leading-snug" aria-live="polite">{q.text}</p>
        {q.author ? <p className="mt-4 text-sm font-semibold opacity-90">{q.author}</p> : null}
        <p className="mt-6 text-xs font-bold uppercase tracking-wide opacity-70">{offset === 0 ? "Quote of the day" : "Another quote"}</p>
      </div>
      <div className="mt-5 flex items-center justify-between gap-3">
        <button type="button" className={btn} onClick={() => setOffset((o) => o - 1)}>
          <ChevronLeft className="size-5 text-primary" aria-hidden /> Previous
        </button>
        <button type="button" className={btn} onClick={() => setOffset((o) => o + 1)}>
          Next <ChevronRight className="size-5 text-primary" aria-hidden />
        </button>
      </div>
      {offset !== 0 ? (
        <button type="button" className="mx-auto mt-4 block text-sm font-semibold text-primary hover:underline" onClick={() => setOffset(0)}>
          Back to today&apos;s quote
        </button>
      ) : null}
    </div>
  );
}
