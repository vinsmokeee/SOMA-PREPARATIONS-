import type { Metadata } from "next";
import Link from "next/link";
import { CheckCircle2 } from "lucide-react";
import { Button } from "@/components/ui/button";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { Container, Eyebrow, PageHeader } from "@/components/ui/container";
import { DefinitionRow, NotStated } from "@/components/site/definition-row";
import { Citations, DataUnavailable, FixtureDataNotice, NotOfficialNotice, VerificationBadge } from "@/components/site/official";
import { getExamStructure } from "@/lib/data/public";
import { citationsFor } from "@/lib/data/structure";
import { formatCutoffs } from "@/lib/exam/entry";
import type { ExamStructure } from "@/lib/data/types";

export const metadata: Metadata = {
  title: "Preliminary Examination (PE) preparation",
  description:
    "What the BCSE Preliminary Examination tests, according to official RCSC information, and how Merit Guide helps you prepare.",
};

export default async function PePage() {
  const result = await getExamStructure();

  return (
    <>
      <PageHeader
        eyebrow="Stage I of the BCSE"
        title="Preliminary Examination (PE)"
        description="The PE is the first stage of the Bhutan Civil Service Examination. It shortlists candidates for the Main Examination and ensures a minimum standard."
      >
        <div className="flex flex-col gap-3 sm:flex-row">
          <Button asChild size="lg">
            <Link href="/practice">Free PE practice</Link>
          </Button>
          <Button asChild size="lg" variant="secondary">
            <Link href="/packages">PE Premium</Link>
          </Button>
        </div>
      </PageHeader>

      <Container className="grid gap-12 py-12 sm:py-16 lg:grid-cols-[1fr_320px]">
        <div className="min-w-0 space-y-14">
          {result.ok ? <OfficialPe structure={result.data} source={result.source} /> : <DataUnavailable message={result.message} />}

          <section aria-labelledby="soma-pe">
            <Eyebrow>Merit Guide&apos;s preparation</Eyebrow>
            <h2 id="soma-pe" className="mt-2 font-serif text-2xl font-semibold sm:text-3xl">
              How Merit Guide prepares you for the PE
            </h2>
            <ul className="mt-6 grid gap-4 sm:grid-cols-2">
              {[
                ["Full-length timed simulations", "Sit complete practice examinations in a realistic, distraction-free environment with a visible countdown and automatic submission."],
                ["OMR shading practice", "The PE is answered on an OMR sheet. Merit Guide's mock tests use shading circles, OMR sketch practice shows you how to shade so a scanner reads it, and your coach explains any answer that would not be counted."],
                ["A coach after every test", "See where you lost marks, which sections to work on, and whether your pace was right."],
                ["Exam countdown and last-minute summary", "Enter your exam date for a daily countdown, and read a summary of your weak sections and past-paper mistakes the day before."],
                ["Section-wise and topic-wise practice", "Work on English, Dzongkha, Aptitude or Data Interpretation individually, plus current-affairs practice."],
                ["Explanations for every question", "Every Merit Guide question is checked by a reviewer and comes with a clear explanation."],
                ["Bhutan current affairs", "Concise, source-linked notes and practice questions on national and international developments."],
                ["Performance analytics", "Track accuracy, timing and weak topics across attempts, with suggested revision."],
              ].map(([title, body]) => (
                <li key={title} className="rounded-xl border border-border p-5">
                  <p className="flex items-center gap-2 font-semibold text-ink">
                    <CheckCircle2 className="size-4 text-primary" aria-hidden /> {title}
                  </p>
                  <p className="mt-2 text-sm leading-relaxed text-muted-foreground">{body}</p>
                </li>
              ))}
            </ul>
          </section>
        </div>

        <aside className="space-y-6 lg:sticky lg:top-24 lg:self-start">
          <NotOfficialNotice />
        </aside>
      </Container>
    </>
  );
}

function OfficialPe({ structure, source }: { structure: ExamStructure; source: "database" | "fixture" }) {
  const pe = structure.papers.find((p) => p.stage === "PE");
  const sections = structure.sections.filter((s) => s.paper_id === pe?.id);
  const official = pe?.params_source === "official";
  const cutoffs = structure.cutoffs ?? [];
  const exempt = structure.categories.filter((c) => c.pe_exempt);
  const technical = structure.categories.find((c) => c.code === "technical");
  const currentCycle = structure.cycles.find((c) => c.verification_status === "official_verified");
  const citations = citationsFor(structure, [
    pe?.source_document_id,
    structure.framework?.source_document_id,
    currentCycle?.source_document_id,
  ]);

  return (
    <section aria-labelledby="official-pe" className="space-y-6">
      <FixtureDataNotice source={source} />
      <div className="flex flex-wrap items-center gap-3">
        <Eyebrow>Official information</Eyebrow>
        {pe ? <VerificationBadge status={pe.verification_status} /> : null}
      </div>
      <h2 id="official-pe" className="font-serif text-2xl font-semibold sm:text-3xl">
        What the PE tests
      </h2>
      <p className="leading-relaxed text-muted-foreground">
        According to the RCSC, the PE consists of objective-type questions, common to all categories of graduates. It
        tests English and Dzongkha communication skills, logic, analytical ability and problem-solving, data
        interpretation, and general awareness.
      </p>
      {sections.length ? (
        <>
          <p className="leading-relaxed text-muted-foreground">Merit Guide&apos;s PE practice is organised in {sections.length} sections:</p>
          <ul className="grid gap-3 sm:grid-cols-2">
            {sections.map((s) => (
              <li key={s.id} className="flex items-start gap-3 rounded-lg border border-border px-4 py-3">
                <CheckCircle2 className="mt-0.5 size-4 shrink-0 text-primary" aria-hidden />
                <span className="text-[15px] font-medium text-ink">
                  {s.title}
                  {s.question_count ? <span className="font-normal text-muted-foreground"> · {s.question_count} questions</span> : null}
                </span>
              </li>
            ))}
          </ul>
        </>
      ) : null}

      <Card>
        <CardHeader>
          <CardTitle>Key rules</CardTitle>
        </CardHeader>
        <CardContent>
          <dl className="divide-y divide-border text-[15px]">
            <DefinitionRow label="Answer format">
              Objective type, answered on an Optical Mark Reader (OMR) answer sheet
            </DefinitionRow>
            <DefinitionRow label="Who sits the PE">Common to all categories of graduates, except those exempted</DefinitionRow>
            {exempt.length > 0 || technical?.description ? (
              <DefinitionRow label="Exemptions">
                {exempt.map((c) => c.name).join(", ")}
                {technical?.description ? (
                  <span className="mt-1 block text-muted-foreground">{technical.description}</span>
                ) : null}
              </DefinitionRow>
            ) : null}
            <DefinitionRow label="Qualifying for the ME">
              {currentCycle?.pe_cutoff_note ?? "Candidates must achieve the minimum cut-off decided by the Commission."}
              {cutoffs.length ? (
                <span className="mt-1 block text-muted-foreground">
                  For reference only, past cut-offs: {formatCutoffs(cutoffs)}. The RCSC sets the cut-off each year.
                </span>
              ) : null}
            </DefinitionRow>
            <DefinitionRow label="Duration">
              {pe?.duration_minutes ? <ParamValue official={official}>{`${pe.duration_minutes} minutes`}</ParamValue> : <NotStated />}
            </DefinitionRow>
            <DefinitionRow label="Number of questions">{pe?.question_count ? <ParamValue official={official}>{pe.question_count}</ParamValue> : <NotStated />}</DefinitionRow>
            <DefinitionRow label="Total marks">{pe?.max_marks ? <ParamValue official={official}>{pe.max_marks}</ParamValue> : <NotStated />}</DefinitionRow>
          </dl>
        </CardContent>
      </Card>

      <Citations citations={citations} />
    </section>
  );
}

/** A number Merit Guide uses for practice that an RCSC document has not confirmed is labelled as such. */
function ParamValue({ official, children }: { official: boolean; children: React.ReactNode }) {
  return (
    <>
      {children}
      {official ? null : <span className="mt-1 block text-sm text-muted-foreground">Merit Guide&apos;s practice format; not stated in the recorded RCSC announcement.</span>}
    </>
  );
}
