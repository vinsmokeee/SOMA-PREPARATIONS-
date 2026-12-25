import Link from "next/link";
import { ArrowRight, PenLine } from "lucide-react";
import type { AiTopup } from "@/lib/student/ai-topup";
import { cn, formatNu } from "@/lib/utils";

const count = (n: number) => `${n} AI marking${n === 1 ? "" : "s"}`;

/** The top-up box on "My subscription" (ME Premium students only). */
export function AiTopupBox({ t }: { t: AiTopup }) {
  const soon = t.packs.length > 0 && t.packs.every((p) => !p.open);
  const low = !t.unlimited && t.remaining <= 10;
  return (
    <section id="ai-topup" aria-labelledby="topup-h" className="scroll-mt-24">
      <h2 id="topup-h" className="text-lg font-semibold">AI marking top-up</h2>
      <div className="mt-3 rounded-xl border border-border p-5">
        <p className="flex items-baseline gap-2">
          <span className={cn("text-4xl font-extrabold tabular-nums", low ? "text-danger" : "text-ink")}>{t.unlimited ? "No limit" : t.remaining}</span>
          <span className="text-sm text-muted-foreground">{t.unlimited ? "on your account" : `of ${t.limit} AI markings left`}</span>
        </p>
        {t.unlimited ? null : (
          <div className="mt-3 h-2 overflow-hidden rounded-full bg-muted" aria-hidden>
            <div className={cn("h-full rounded-full", low ? "bg-danger" : "bg-primary")} style={{ width: `${t.limit ? Math.round((t.remaining / t.limit) * 100) : 0}%` }} />
          </div>
        )}
        <p className="mt-4 text-sm leading-relaxed">
          <strong className="text-ink">AI markings are needed to get marks for your written answers.</strong> Without them, your written answers won&apos;t be marked. Multiple-choice questions are still marked.
        </p>
        {t.waiting > 0 ? (
          <p className="mt-3 rounded-lg bg-warning-soft p-3 text-sm text-ink">
            <strong>{t.waiting} written answer{t.waiting === 1 ? " is" : "s are"} waiting for marks.</strong> When you top up, {t.waiting === 1 ? "it is" : "they are"} marked first, by {t.waiting === 1 ? "itself" : "themselves"}. Each answer uses one marking.
          </p>
        ) : null}
        <ul className="mt-5 grid gap-3 sm:grid-cols-3">
          {t.packs.map((p) => (
            <li key={p.slug} className="flex items-center justify-between gap-3 rounded-xl border border-border bg-muted/40 p-4 sm:flex-col sm:items-stretch">
              <span>
                <span className="block font-bold text-ink">{p.markings} markings</span>
                <span className="block text-lg font-semibold tabular-nums text-primary">{formatNu(p.price)}</span>
              </span>
              {p.open || t.unlimited ? (
                <Link href={`/dashboard/subscription/checkout/${p.slug}`} aria-label={`Buy ${p.markings} AI markings`} className="inline-flex h-11 items-center justify-center rounded-md bg-primary px-6 text-sm font-semibold text-primary-foreground hover:bg-primary-hover">
                  {p.open ? "Buy" : "Test"}
                </Link>
              ) : <span className="text-sm font-medium text-muted-foreground sm:text-center">Coming soon</span>}
            </li>
          ))}
        </ul>
        <p className="mt-4 text-xs text-muted-foreground">
          {soon ? "Top-ups open soon. " : "Added as soon as your payment is confirmed. "}Top-up markings can be used until your ME Premium ends.
        </p>
      </div>
    </section>
  );
}

/** Shown only when an ME Premium student has 10 markings or fewer (see lowMarkings). */
export function AiTopupReminder({ left, className }: { left: number; className?: string }) {
  return (
    <Link href="/dashboard/subscription#ai-topup" className={cn("flex items-center gap-3 rounded-2xl p-4 ring-1", left === 0 ? "bg-red-50 text-red-950 ring-red-200" : "bg-yellow-100 text-yellow-950 ring-yellow-300", className)}>
      <PenLine className={cn("size-6 shrink-0", left === 0 ? "text-red-700" : "text-yellow-700")} aria-hidden />
      <span className="text-sm">
        <span className="block font-bold">{left === 0 ? "You have used all your AI markings" : `Only ${count(left)} left`}</span>
        {left === 0 ? "Top up to get marks for your written answers." : "You need them to get marks for your written answers."}
      </span>
      <span className="ml-auto inline-flex shrink-0 items-center gap-1 text-sm font-bold">Top up <ArrowRight className="size-4" aria-hidden /></span>
    </Link>
  );
}
