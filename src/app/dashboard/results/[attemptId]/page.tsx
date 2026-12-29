import type { Metadata } from "next";
import Link from "next/link";
import { notFound, redirect } from "next/navigation";
import { ChevronLeft } from "lucide-react";
import { CoachCard } from "@/components/exam/coach-card";
import { FreeLimitNote, MockCta } from "@/components/exam/mock-cta";
import { coach } from "@/lib/exam/coach";
import { mixedTiles, ResultHero, SectionBars } from "@/components/exam/result-hero";
import { ResultReview } from "@/components/exam/result-review";
import { requireUser } from "@/lib/auth/dal";
import { Alert } from "@/components/ui/alert";
import { breakdownBy, formatDuration, revisionSuggestions } from "@/lib/exam/logic";
import type { AttemptResult } from "@/lib/exam/types";
import { createClient } from "@/lib/supabase/server";
import { formatDate, requestTimeMs } from "@/lib/utils";
import { Badge } from "@/components/ui/badge";
import { ensureWrittenAnswerAction } from "@/app/dashboard/written/actions";
import { uploadAllowed } from "@/lib/exam/upload";
import type { ResultQuestion } from "@/lib/exam/types";
import { MeResultPanel } from "@/components/exam/me-result-panel";
import { isEvaluating, parseScoreSummary, scoreStatus, writtenLabel, type ScoreSummary } from "@/lib/exam/score-summary";
import { AutoMarking } from "@/components/exam/auto-marking";
import { AiTopupReminder } from "@/components/commerce/ai-topup";
import { lowMarkings, type Allowance } from "@/lib/student/ai-topup";
import { ScoreStatusCard } from "@/components/exam/score-status-card";
import { retrySummary, type Compare, type Mistake } from "@/lib/exam/retry";

export const metadata: Metadata = { title: "Examination results" };
// Automatic marking runs in the background after the page answers (up to 2 minutes per answer, in parallel).
export const maxDuration = 300;

export default async function ResultsPage({ params, searchParams }: PageProps<"/dashboard/results/[attemptId]">) {
  const { attemptId } = await params;
  const uploadClosed = (await searchParams).notice === "upload-closed";
  await requireUser(`/dashboard/results/${attemptId}`);
  if (!/^[0-9a-f-]{36}$/i.test(attemptId)) notFound();
  const supabase = await createClient();
  const [{ data, error }, { data: cut }, { data: repeats }, { data: sumRaw }] = await Promise.all([
    supabase.rpc("get_attempt_result", { _attempt_id: attemptId }),
    supabase.from("pe_cutoff_history").select("year, value, unit").order("year", { ascending: false }).limit(1).maybeSingle(),
    supabase.rpc("attempt_repeat_years", { _attempt_id: attemptId }),
    supabase.rpc("attempt_score_summary", { _attempt_id: attemptId }),
  ]);
  const { data: peAccess } = await supabase.rpc("has_stage_access", { _stage: "PE" });
  if (error?.message?.includes("ATTEMPT_IN_PROGRESS")) redirect(`/exam/${attemptId}`);
  if (error || !data) notFound();
  const r = data as AttemptResult;
  const years = new Map(((repeats ?? []) as { exam_question_id: string; years: number[] }[]).map((x) => [x.exam_question_id, x.years]));
  r.questions = r.questions.map((q) => ({ ...q, repeat_years: years.get(q.exam_question_id) }));
  const personal = /^(qotd|practice|mock)-/.test(r.exam.slug ?? "");
  const a = r.attempt;
  const mcqs = r.questions.filter((q) => q.type === "mcq");
  const written = r.questions.filter((q) => q.type !== "mcq");
  const mcqMax = mcqs.reduce((s, q) => s + Number(q.marks), 0);
  // Papers with written questions: one score out of the paper's full marks, "so far" until every written answer is marked.
  const sum = written.length > 0 ? parseScoreSummary(sumRaw) : null;
  // AI markings left: to say "about to be marked" or "no markings left", and to remind ME students who are running low.
  const allowance = sum ? ((await supabase.rpc("my_evaluation_allowance")).data as Allowance | null) : null;
  const markingsLeft = sum && sum.waiting > 0 ? Number(allowance?.remaining ?? 0) : 0;
  const low = lowMarkings(allowance);
  const evaluating = isEvaluating(sum, markingsLeft);
  const status = sum ? scoreStatus(sum, sum.waiting > 0 ? markingsLeft : undefined) : null;
  const attempted = a.correct_count + a.incorrect_count;
  const accuracy = attempted > 0 ? Math.round((a.correct_count / attempted) * 100) : null;
  const subjects = breakdownBy(r.questions, "subject");
  const topics = breakdownBy(r.questions, "topic").filter((t) => t.name !== "No topic");
  const revise = revisionSuggestions(topics.length ? topics : subjects);
  const slowest = [...r.questions]
    .filter((q) => (q.answer?.time_spent_seconds ?? 0) > 0)
    .sort((x, y) => (y.answer?.time_spent_seconds ?? 0) - (x.answer?.time_spent_seconds ?? 0))
    .slice(0, 3);
  const avg = r.questions.length ? Math.round((a.time_spent_seconds ?? 0) / r.questions.length) : 0;

  return (
    <div className="mx-auto max-w-4xl">
      <Link href={`/dashboard/history?stage=${r.exam.stage}`} className="inline-flex items-center gap-1 text-sm font-medium text-muted-foreground hover:text-ink">
        <ChevronLeft className="size-4" aria-hidden /> {r.exam.stage} test history
      </Link>
      {uploadClosed ? <Alert tone="warning" className="mt-3">The time to add answer-sheet photos for this answer has ended, so nothing was changed.</Alert> : null}
      {mcqs.length > 0 || sum ? (
        <div className="mt-3">
          <ResultHero
            title={r.exam.title}
            score={sum ? sum.total : Number(a.score)} max={sum ? sum.max : mcqMax}
            correct={a.correct_count} incorrect={a.incorrect_count}
            unanswered={mcqs.filter((q) => !q.answer?.selected_option_id).length}
            time={`${formatDuration(a.time_spent_seconds)} of ${r.exam.duration_minutes} min`}
            stage={r.exam.stage as "PE" | "ME"}
            marksLabel={sum ? (sum.final ? "final marks" : "marks so far") : undefined}
            tilesTitle={sum && mcqs.length > 0 ? "Multiple-choice questions" : undefined}
            showTiles={mcqs.length > 0 || Boolean(sum)}
            tiles={sum ? mixedTiles({
              mcqScore: sum.mcq_score, mcqMax: sum.mcq_max, writtenScore: sum.written_score, writtenMax: sum.written_max,
              wrong: a.incorrect_count, skipped: mcqs.filter((q) => !q.answer?.selected_option_id).length + sum.not_answered,
            }) : undefined}
            evaluating={evaluating}
            cutoff={cut ? { year: cut.year, value: Number(cut.value), unit: cut.unit as "percent" | "marks" } : null}
          />
          {sum ? <AutoMarking attemptId={a.id} start={sum.waiting > 0 && markingsLeft > 0} watch={evaluating} /> : null}
          {status && !evaluating ? <ScoreStatusCard final={sum!.final} status={status} /> : null}
          {low !== null && !evaluating ? <AiTopupReminder left={low} className="mt-3" /> : null}
          <p className="mt-2 text-xs text-muted-foreground">
            {a.status === "auto_submitted" ? "Submitted automatically when time ran out" : "Submitted"} on {formatDate(a.submitted_at)}
            {accuracy !== null ? ` · ${accuracy}% of the questions you answered were correct` : ""}
          </p>
          {mcqs.length > 0 ? (
          <div className="mt-6">
            <CoachCard advice={coach({
              sections: subjects, total: mcqs.length, correct: a.correct_count, wrong: a.incorrect_count,
              skipped: mcqs.filter((q) => !q.answer?.selected_option_id).length,
              timeUsedSeconds: a.time_spent_seconds ?? 0, timeAllowedMinutes: r.exam.duration_minutes,
              negativeMarking: Number(r.exam.negative_mark_per_wrong), autoSubmitted: a.status === "auto_submitted",
              badShading: {
                tooLight: mcqs.filter((q) => q.answer?.mark_quality === "too_light").length,
                outside: mcqs.filter((q) => q.answer?.mark_quality === "outside").length,
              },
            })} />
          </div>
          ) : null}
        </div>
      ) : (
        <>
          <h1 className="mt-3 text-2xl font-extrabold tracking-tight text-ink">{r.exam.title}</h1>
          <p className="mt-1 text-sm text-muted-foreground">Submitted on {formatDate(a.submitted_at)} · time used {formatDuration(a.time_spent_seconds)}</p>
        </>
      )}
      {written.length > 0 ? <WrittenPanel attemptId={a.id} stage={r.exam.stage} written={written} closedAt={a.submitted_at ?? a.deadline_at} deadline={a.deadline_at} summary={sum} /> : null}
      {r.exam.negative_mark_per_wrong > 0 && mcqs.length > 0 ? (
        <p className="mt-3 text-xs text-muted-foreground">This practice examination deducted {Number(r.exam.negative_mark_per_wrong)} mark per wrong answer.</p>
      ) : null}

      {subjects.length > 0 ? (
        <section className="mt-10">
          <h2 className="text-lg font-bold">Score by section</h2>
          <div className="mt-4">
            <SectionBars rows={subjects} />
          </div>
        </section>
      ) : null}

      <section className="mt-10 grid gap-4 md:grid-cols-2">
        <div className="rounded-2xl bg-white p-5 shadow-sm ring-1 ring-border">
          <h2 className="font-bold text-ink">What to revise next</h2>
          {revise.length === 0 ? (
            <p className="mt-2 text-sm text-muted-foreground">{mcqs.length ? "No weak areas stood out in this attempt. Keep practising with full-length examinations." : "Compare your written answers with the rubrics to find areas to improve."}</p>
          ) : (
            <ul className="mt-2 space-y-1.5 text-sm">
              {revise.map((t) => (
                <li key={t.name} className="flex justify-between gap-3">
                  <span className="text-ink">{t.name}</span>
                  <span className="tabular-nums text-muted-foreground">{t.accuracy === null ? "mostly unanswered" : `${t.accuracy}% accuracy`}</span>
                </li>
              ))}
            </ul>
          )}
          <p className="mt-3 text-xs text-muted-foreground">A Merit Guide estimate from this attempt only — not an official assessment.</p>
        </div>
        <div className="rounded-2xl bg-white p-5 shadow-sm ring-1 ring-border">
          <h2 className="font-bold text-ink">Your time</h2>
          <p className="mt-2 text-sm text-foreground">Average {formatDuration(avg)} per question.</p>
          {slowest.length ? (
            <ul className="mt-2 space-y-1.5 text-sm">
              {slowest.map((q) => (
                <li key={q.exam_question_id} className="flex justify-between gap-3">
                  <span className="text-muted-foreground">Question {q.number}{q.subject ? ` · ${q.subject}` : ""}</span>
                  <span className="tabular-nums text-ink">{formatDuration(q.answer?.time_spent_seconds)}</span>
                </li>
              ))}
            </ul>
          ) : null}
        </div>
      </section>

      <ResultReview questions={r.questions} notChosen={sumRaw ? parseScoreSummary(sumRaw)?.items.filter((i) => i.state === "not_counted").map((i) => i.exam_question_id) : []} />

      {r.exam.stage === "PE" && (r.exam.kind === "mock" || r.exam.kind === "sample" || r.exam.kind === "historical") ? (
        <div className="mt-10"><MockCta premium={Boolean(peAccess)} /></div>
      ) : null}
      {/* Free PE students: what Premium adds, like after a mock test (founder, 20 Nov 2026). */}
      {r.exam.stage === "PE" && !peAccess && !(r.exam.kind === "mock" || r.exam.kind === "sample" || r.exam.kind === "historical") ? (
        <div className="mt-10"><FreeLimitNote title="Want to practise more today?" /></div>
      ) : null}
      {r.exam.stage === "ME" ? <MeResultActions attemptId={attemptId} examId={r.exam.id} kind={r.exam.kind} /> : (
      <div className="mt-6 flex flex-col gap-3 border-t border-border pt-6 sm:flex-row">
        {/* Personal tests (Question of the Day, practice sets, mock tests) are made for one sitting: no "take again" page. */}
        {personal || (r.exam.stage === "PE" && !peAccess) ? null : <Link href={`/dashboard/exams/${r.exam.slug}`} className="inline-flex h-12 items-center justify-center rounded-2xl bg-primary px-5 text-base font-bold text-primary-foreground hover:bg-primary-hover">Take this test again</Link>}
        <Link href="/dashboard/pe?scores=1" className="inline-flex h-12 items-center justify-center rounded-2xl bg-white px-5 text-base font-semibold shadow-sm ring-1 ring-border hover:bg-muted">Back to menu</Link>
      </div>
      )}
    </div>
  );
}


/**
 * ME results (founder, 20 Nov 2026): after a mock, "Retry my mistakes" (skipped, wrong or below-half answers);
 * after a retry, "Before -> Now" for each question; and a way back to the paper's page.
 */
async function MeResultActions({ attemptId, examId, kind }: { attemptId: string; examId: string; kind: string }) {
  const db = await createClient();
  const { data: exam } = await db.from("exams").select("paper_id, retry_of_attempt, exam_papers(paper_number)").eq("id", examId).maybeSingle();
  const paperNumber = (exam?.exam_papers as unknown as { paper_number: number | null } | null)?.paper_number ?? null;
  const isRetry = Boolean(exam?.retry_of_attempt);
  const [{ data: mistakes }, { data: compare }] = await Promise.all([
    kind === "mock" ? db.rpc("me_attempt_mistakes", { _attempt_id: attemptId }) : Promise.resolve({ data: null }),
    isRetry ? db.rpc("me_retry_compare", { _attempt_id: attemptId }) : Promise.resolve({ data: null }),
  ]);
  const sum = mistakes ? retrySummary(mistakes as Mistake[]) : null;
  const rows = (compare ?? []) as Compare[];
  const back = exam?.paper_id ? `/dashboard/me/paper/${exam.paper_id}` : "/dashboard/me";
  return <MeResultPanel attemptId={attemptId} sum={sum} rows={isRetry ? rows : []} back={back} paperNumber={paperNumber} />;
}

async function WrittenPanel({ attemptId, stage, written, closedAt, deadline, summary }: { attemptId: string; stage: string; written: ResultQuestion[]; closedAt: string; deadline: string; summary: ScoreSummary | null }) {
  const db = await createClient();
  const ids = written.map((q) => q.answer?.id).filter(Boolean) as string[];
  const [{ data: rows }, { data: cfg }] = await Promise.all([
    ids.length
      ? db.from("attempt_answers").select("id, answer_mode, transcript_status, answer_pages(count), evaluations(status, score, max_score, scored, method)").in("id", ids)
      : Promise.resolve({ data: [] as never[] }),
    db.rpc("evaluation_config"),
  ]);
  const info = new Map(((rows ?? []) as { id: string; answer_mode: string; transcript_status: string | null; answer_pages: { count: number }[]; evaluations: { status: string; score: number | null; max_score: number | null; scored: boolean | null; method: string }[] }[]).map((r) => [r.id, r]));
  const windowMin = Number((cfg as { upload_window_minutes?: number } | null)?.upload_window_minutes ?? 15);
  const windowEnds = Math.min(new Date(closedAt).getTime(), new Date(deadline).getTime()) + windowMin * 60 * 1000;
  const windowOpen = requestTimeMs() <= windowEnds;
  const canUpload = (q: ResultQuestion) => uploadAllowed(stage, q.type, q.stem);
  // The list is only for answers that need the student (founder, 14 Dec 2026: the list below repeated what the answers
  // section already shows): a handwritten answer to check, a marking that failed or did not start, or a blank question
  // that can still get handwritten pages. Typed answers that are marked, being marked or waiting are shown further down.
  const needs = written.filter((q) => {
    const it = summary?.items.find((x) => x.exam_question_id === q.exam_question_id);
    if (it?.state === "not_counted") return false;
    if (it?.state === "to_check" || it?.state === "failed" || it?.state === "to_evaluate") return true;
    const pages = q.answer?.id ? info.get(q.answer.id)?.answer_pages?.[0]?.count ?? 0 : 0;
    const hasContent = Boolean(q.answer?.text_answer?.trim()) || pages > 0;
    return !hasContent && windowOpen && canUpload(q);
  });
  if (needs.length === 0) return null;
  const anyUpload = needs.some(canUpload);
  return (
    <section className="mt-6 rounded-xl border border-border p-5" aria-labelledby="written-h">
      <h2 id="written-h" className="font-semibold text-ink">{needs.length === 1 ? "1 written answer needs you" : `${needs.length} written answers need you`}</h2>
      <p className="mt-1 text-sm text-muted-foreground">
        Your other written answers are marked by AI automatically; scroll down to see them with the model answers and marking criteria. AI marks are a guide, not official RCSC marks.
        {windowOpen && anyUpload ? ` You can still add handwritten answer-sheet photos for about ${Math.max(1, Math.round((windowEnds - requestTimeMs()) / 60000))} minutes.` : ""}
      </p>
      <ul className="mt-3 divide-y divide-border">
        {needs.map((q) => {
          const r = q.answer?.id ? info.get(q.answer.id) : undefined;
          const ev = r?.evaluations.find((e) => e.method === "ai_feedback" && e.status !== "failed");
          const pages = r?.answer_pages?.[0]?.count ?? 0;
          const hasContent = Boolean(q.answer?.text_answer?.trim()) || pages > 0;
          const label = ev?.status === "completed" ? (ev.scored && ev.score !== null ? `${Number(ev.score)}/${Number(ev.max_score)} indicative` : "Feedback ready")
            : ev ? "Evaluating" : r?.answer_mode === "handwritten" ? (r.transcript_status === "confirmed" ? "Ready to evaluate" : `${pages} page${pages === 1 ? "" : "s"} — check text`) : hasContent ? "Ready to evaluate" : "Not answered";
          return (
            <li key={q.exam_question_id} className="flex flex-col gap-2 py-3 sm:flex-row sm:items-center">
              <span className="flex-1 text-sm"><span className="font-medium text-ink">Question {q.number}</span> <span className="text-muted-foreground">· {Number(q.marks)} marks</span></span>
              {(() => {
                const it = summary?.items.find((x) => x.exam_question_id === q.exam_question_id);
                const l = writtenLabel(it?.state, it?.score ?? 0, it?.max ?? Number(q.marks));
                return l ? <Badge tone={l.tone}>{l.text}</Badge> : <Badge tone={ev?.status === "completed" ? "green" : hasContent ? "warning" : "neutral"}>{label}</Badge>;
              })()}
              {q.answer?.id && hasContent ? (
                <Link href={`/dashboard/written/${q.answer.id}`} className="text-sm font-medium text-primary hover:underline">Open</Link>
              ) : windowOpen && canUpload(q) ? (
                <form action={ensureWrittenAnswerAction.bind(null, attemptId, q.exam_question_id)}>
                  <button type="submit" className="text-sm font-medium text-primary hover:underline">Upload handwritten pages</button>
                </form>
              ) : null}
            </li>
          );
        })}
      </ul>
    </section>
  );
}
