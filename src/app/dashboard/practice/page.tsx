import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { PracticeBuilder, QuickPractice } from "@/components/student/practice-builder";
import { Alert } from "@/components/ui/alert";
import { redirect } from "next/navigation";
import { can, requireUser } from "@/lib/auth/dal";
import { loadExamState } from "@/lib/student/exam-state";
import { allowedStages, practiceStage } from "@/lib/student/practice-stage";
import type { PracticeOptions } from "@/lib/analytics";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "Practice" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

export default async function PracticePage({ searchParams }: PageProps<"/dashboard/practice">) {
  const user = await requireUser("/dashboard/practice");
  const sp = await searchParams;
  // A student practises only the exam they are in (PE or ME), never the other one (founder, 19 Dec 2026).
  const state = await loadExamState(user.id);
  const allowed = allowedStages(state.started, can(user, "users.manage"));
  const stage = practiceStage(sp.stage, allowed, state.lastStage);
  if (!stage) redirect("/dashboard?choose=1");
  const supabase = await createClient();
  const [{ data, error }, { data: access }, { data: peOver }] = await Promise.all([
    supabase.rpc("practice_options", { _stage: stage }),
    supabase.rpc("has_stage_access", { _stage: "PE" }),
    supabase.rpc("pe_is_over"),
  ]);
  const options = data as PracticeOptions | null;

  return (
    <>
      <PageTitle title="Practice" description="Build a short practice set by subject, topic and difficulty. Results feed into your performance analytics." />
      {allowed.length > 1 ? <nav className="mb-6 flex gap-2" aria-label="Stage">
        {allowed.map((s) => (
          <Link key={s} href={`/dashboard/practice?stage=${s}`} className={cn("rounded-full border px-4 py-1.5 text-sm font-medium", stage === s ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted")}>
            {s === "PE" ? "Preliminary (PE)" : "Main (ME)"}
          </Link>
        ))}
      </nav> : null}
      {stage === "PE" && peOver ? (
        <Alert tone="info" className="mb-6">
          The PE for this year is over, so PE Premium is now closed. Your results and history are kept. Continue with the ME.
        </Alert>
      ) : null}
      {stage === "PE" && !access && !peOver ? (
        <Alert tone="info" className="mb-6">
          Free accounts get <b>one 25-question test a day</b> in BCSE style.{" "}
          <Link href="/dashboard/exams?stage=PE" className="font-semibold underline">Take today’s free test</Link>.
          Practice by section and topic is part of PE Premium.
        </Alert>
      ) : null}
      {stage === "ME" ? (
        <Alert tone="info" className="mb-6">
          Practice sets use objective questions. For written ME practice with AI feedback, open <Link href="/dashboard/written" className="font-medium underline">Written answers</Link> or sit an ME paper from <Link href="/dashboard/exams?stage=ME" className="font-medium underline">Examinations</Link>.
        </Alert>
      ) : null}
      {error || !options ? (
        <Alert tone="danger">Practice options could not be loaded. Please try again.</Alert>
      ) : (
        <div className="grid gap-8 lg:grid-cols-[1fr_300px]">
          <section className="rounded-xl border border-border p-5 sm:p-6">
            <PracticeBuilder stage={stage} options={options} />
          </section>
          <aside className="space-y-4">
            <div className="rounded-xl border border-border p-5">
              <p className="font-semibold text-ink">Review my mistakes</p>
              <p className="mt-1 text-sm text-muted-foreground">
                {options.mistakes ? `${options.mistakes} question${options.mistakes === 1 ? "" : "s"} you last answered incorrectly.` : "Nothing to review — questions you get wrong will appear here."}
              </p>
              {options.mistakes ? <div className="mt-3"><QuickPractice stage={stage} mode="mistakes" label="Retry my mistakes" /></div> : null}
            </div>
            <div className="rounded-xl border border-border p-5 text-sm text-muted-foreground">
              <p className="font-semibold text-ink">How sets are chosen</p>
              <p className="mt-1">Merit Guide picks questions you have not seen first, then ones you got wrong, then the rest — in random order.</p>
            </div>
          </aside>
        </div>
      )}
    </>
  );
}
