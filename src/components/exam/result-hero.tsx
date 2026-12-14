import { CheckCircle2, Clock, Loader2, MinusCircle, PenLine, XCircle, type LucideIcon } from "lucide-react";
import { cn } from "@/lib/utils";

/** One small box in the score card. */
export type HeroTile = { label: string; value: string; icon: LucideIcon };

/** The four boxes of a paper with written questions (founder, 14 Dec 2026): multiple-choice marks, written marks, wrong
 *  answers, skipped questions. A paper without multiple choice shows only written marks and skipped. */
export function mixedTiles(t: { mcqScore: number; mcqMax: number; writtenScore: number; writtenMax: number; wrong: number; skipped: number }): HeroTile[] {
  const f = (n: number) => String(Math.round(n * 100) / 100);
  return [
    t.mcqMax > 0 ? { label: "MCQ marks", value: `${f(t.mcqScore)}/${f(t.mcqMax)}`, icon: CheckCircle2 } : null,
    { label: "written marks", value: `${f(t.writtenScore)}/${f(t.writtenMax)}`, icon: PenLine },
    t.mcqMax > 0 ? { label: "wrong", value: String(t.wrong), icon: XCircle } : null,
    { label: "skipped", value: String(t.skipped), icon: MinusCircle },
  ].filter(Boolean) as HeroTile[];
}

export type CutoffRef = { year: number; value: number; unit: "percent" | "marks" } | null;

/** "Your score compared with last year's PE cut-off" — reference only, never a pass/fail. */
export function cutoffComparison(score: number, max: number, c: CutoffRef): { line: string; above: boolean } | null {
  if (!c || max <= 0) return null;
  const pct = Math.round((score / max) * 100);
  const cutPct = c.unit === "percent" ? c.value : max === 100 ? c.value : null;
  if (cutPct === null) return null;
  const cutText = c.unit === "percent" ? `${c.value}%` : `${c.value} marks`;
  return {
    above: pct >= cutPct,
    line: `Last year's PE cut-off (${c.year}) was ${cutText}. You scored ${max === 100 ? `${score} marks` : `${pct}%`} in this test.`,
  };
}

/** The colourful summary at the top of a results page. */
export function ResultHero({ title, score, max, correct, incorrect, unanswered, time, stage, cutoff, marksLabel = "marks", tilesTitle, showTiles = true, evaluating = false, tiles }: {
  title: string; score: number; max: number; correct: number; incorrect: number; unanswered: number; time: string;
  stage: "PE" | "ME"; cutoff: CutoffRef; marksLabel?: string;
  /** A caption over the correct / wrong / skipped tiles (e.g. "Multiple-choice questions" on a mixed paper). */
  tilesTitle?: string; showTiles?: boolean;
  /** Written answers are being marked: a loading sign instead of the total until they are done (founder, 14 Dec 2026). */
  evaluating?: boolean;
  /** Boxes to show instead of correct / wrong / skipped (papers with written questions). */
  tiles?: HeroTile[];
}) {
  const pct = max > 0 ? Math.round((score / max) * 100) : 0;
  const cmp = stage === "PE" ? cutoffComparison(score, max, cutoff) : null;
  const ring = `conic-gradient(#fde68a ${pct * 3.6}deg, rgba(255,255,255,0.25) 0deg)`;
  return (
    <section className={cn("relative overflow-hidden rounded-3xl bg-gradient-to-br p-5 text-white shadow-xl sm:p-7",
      stage === "PE" ? "from-amber-400 via-orange-500 to-orange-700" : "from-rose-500 via-[#9b2c4b] to-[#5b1530]")}>
      <span className="absolute -right-10 -top-10 size-40 rounded-full bg-white/10" aria-hidden />
      <p className="relative text-sm font-semibold uppercase tracking-wider text-white/80">Your result</p>
      <h1 className="relative mt-1 text-xl font-extrabold leading-snug text-white sm:text-2xl">{title}</h1>
      {evaluating ? (
        <div className="relative mt-5 flex items-center gap-5" role="status" aria-live="polite">
          <div className="flex size-28 shrink-0 items-center justify-center rounded-full bg-white/15">
            <Loader2 className="size-12 animate-spin text-yellow-100" aria-hidden />
          </div>
          <div>
            <p className="text-xl font-black leading-tight sm:text-2xl">Evaluating your answers…</p>
            <p className="mt-1 text-sm text-white/85">Your total marks will appear here in a minute or two.</p>
            <p className="mt-2 flex items-center gap-1 text-sm text-white/85"><Clock className="size-4" aria-hidden /> {time}</p>
          </div>
        </div>
      ) : (
      <div className="relative mt-5 flex items-center gap-5">
        <div className="flex size-28 shrink-0 items-center justify-center rounded-full" style={{ background: ring }} role="img" aria-label={`${pct} percent`}>
          <div className={cn("flex size-[5.5rem] flex-col items-center justify-center rounded-full", stage === "PE" ? "bg-[#9a3412]" : "bg-[#5b1530]")}>
            <span className="text-3xl font-black leading-none">{pct}%</span>
          </div>
        </div>
        <div>
          <p className="text-4xl font-black leading-none">{score}<span className="text-xl font-bold text-white/75"> / {max}</span></p>
          <p className="mt-1 text-sm text-white/85">{marksLabel}</p>
          <p className="mt-2 flex items-center gap-1 text-sm text-white/85"><Clock className="size-4" aria-hidden /> {time}</p>
        </div>
      </div>
      )}
      {showTiles && tilesTitle && !tiles ? <p className="relative mt-5 text-xs font-semibold uppercase tracking-wider text-white/80">{tilesTitle}</p> : null}
      {showTiles ? (() => {
        const list: HeroTile[] = tiles ?? [
          { value: String(correct), label: "correct", icon: CheckCircle2 },
          { value: String(incorrect), label: "wrong", icon: XCircle },
          { value: String(unanswered), label: "skipped", icon: MinusCircle },
        ];
        return (
          <div className={cn("relative grid gap-2 text-center", list.length === 4 ? "grid-cols-4" : list.length === 2 ? "grid-cols-2" : "grid-cols-3", tilesTitle && !tiles ? "mt-2" : "mt-5")}>
            {list.map((t, i) => (
              <div key={t.label} className={cn("rounded-2xl bg-white/15 px-1.5 py-3", !evaluating && tiles ? "tile-drop" : "")} style={!evaluating && tiles ? { animationDelay: `${i * 90}ms` } : undefined}>
                <t.icon className="mx-auto size-5 text-yellow-100" aria-hidden />
                {evaluating ? (
                  <Loader2 className="mx-auto mt-1.5 size-5 animate-spin text-white/85" aria-label="Loading" />
                ) : (
                  <p className={cn("mt-1 font-extrabold leading-none tabular-nums", list.length === 4 ? "text-base sm:text-xl" : "text-xl")}>{t.value}</p>
                )}
                <p className="mt-1 text-[11px] leading-tight text-white/85 sm:text-xs">{t.label}</p>
              </div>
            ))}
          </div>
        );
      })() : null}
      {cmp ? (
        <div className={cn("relative mt-4 rounded-2xl p-3 text-sm", cmp.above ? "bg-white text-[#14532d]" : "bg-white/15 text-white")}>
          <p className="font-bold">{cmp.above ? "Above last year's cut-off" : "Below last year's cut-off — keep practising"}</p>
          <p className={cmp.above ? "text-[#166534]" : "text-white/90"}>{cmp.line} RCSC sets the cut-off each year, so this is a guide, not a pass or fail.</p>
        </div>
      ) : null}
    </section>
  );
}

/** Section scores as simple coloured bars. */
export function SectionBars({ rows }: { rows: { name: string; correct: number; total: number; accuracy: number | null }[] }) {
  return (
    <ul className="space-y-3">
      {rows.map((s) => (
        <li key={s.name} className="rounded-2xl bg-white p-4 shadow-sm ring-1 ring-border">
          <div className="flex items-baseline justify-between gap-3">
            <span className="font-semibold text-ink">{s.name}</span>
            <span className="text-sm tabular-nums text-muted-foreground">{s.correct}/{s.total} · <span className="font-bold text-ink">{s.accuracy === null ? "—" : `${s.accuracy}%`}</span></span>
          </div>
          <div className="mt-2 h-2.5 rounded-full bg-muted">
            <div className={cn("h-2.5 rounded-full", (s.accuracy ?? 0) >= 60 ? "bg-success" : (s.accuracy ?? 0) >= 40 ? "bg-amber-500" : "bg-rose-500")} style={{ width: `${s.accuracy ?? 0}%` }} />
          </div>
        </li>
      ))}
    </ul>
  );
}
