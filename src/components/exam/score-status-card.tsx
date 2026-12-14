import type { scoreStatus } from "@/lib/exam/score-summary";

/** Under the score: final or "so far", the multiple-choice and written parts, and what is still to be marked. */
export function ScoreStatusCard({ final, status }: { final: boolean; status: ReturnType<typeof scoreStatus> }) {
  return (
    <section className={final ? "mt-3 rounded-xl border border-border bg-white p-4 text-sm" : "mt-3 rounded-xl border border-[#f0e0b8] bg-warning-soft p-4 text-sm"} aria-label="Your marks">
      <p className="text-base font-bold text-ink">{status.title}</p>
      <p className="mt-1 text-ink">{status.parts}</p>
      {status.todo.length ? <ul className="mt-2 list-disc space-y-1 pl-5 text-ink">{status.todo.map((t) => <li key={t}>{t}</li>)}</ul> : null}
      {status.notes.map((n) => <p key={n} className="mt-1 text-muted-foreground">{n}</p>)}
    </section>
  );
}
