import type { Metadata } from "next";
import { PageTitle } from "@/components/app/app-shell";
import { Alert } from "@/components/ui/alert";
import { Card, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, TBody, TD, TH, THead, TR } from "@/components/ui/table";
import { requirePermission } from "@/lib/auth/dal";
import { formatUsd, sumCost } from "@/lib/ai/prices";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "AI spend" };

type WeekRow = { week: string; kind: string; model: string; jobs: number; tin: number; tout: number };
type StudentRow = { user_id: string; name: string; week: string; model: string; jobs: number; tin: number; tout: number };
type ExamRow = { exam: string; paper: string; model: string; jobs: number; tin: number; tout: number };
type Spend = { weeks: WeekRow[]; students: StudentRow[]; exams: ExamRow[] };

const KIND_LABELS: Record<string, string> = {
  answer_feedback: "Marking written answers",
  answer_transcription: "Reading handwriting",
  question_generation: "Drafting questions",
  classification: "Sorting questions",
  current_affairs_notes: "Current-affairs notes",
  paper_analysis: "Paper analysis",
  question_extraction: "Question extraction",
};

function weekLabel(iso: string): string {
  const d = new Date(`${iso}T00:00:00Z`);
  const end = new Date(d.getTime() + 6 * 86400000);
  const f = (x: Date) => x.toLocaleDateString("en-GB", { day: "numeric", month: "short", timeZone: "UTC" });
  return `${f(d)} – ${f(end)}`;
}

function group<T>(rows: T[], key: (r: T) => string): Map<string, T[]> {
  const m = new Map<string, T[]>();
  for (const r of rows) {
    const k = key(r);
    m.set(k, [...(m.get(k) ?? []), r]);
  }
  return m;
}

export default async function AiSpendPage() {
  await requirePermission("ai.run", "/admin/ai-spend");
  const db = await createClient();
  const { data, error } = await db.rpc("admin_ai_spend", { _weeks: 8 });
  const spend = (data ?? { weeks: [], students: [], exams: [] }) as Spend;

  const weeks = [...group(spend.weeks, (r) => r.week).entries()].sort((a, b) => (a[0] < b[0] ? 1 : -1));
  const latestWeek = weeks[0]?.[0];
  const thisWeek = latestWeek ? sumCost(weeks[0][1]) : { cost: 0, unpricedTokens: 0 };
  const total = sumCost(spend.weeks);
  const studentTotals = [...group(spend.students, (r) => r.user_id).entries()]
    .map(([id, rows]) => {
      const c = sumCost(rows);
      const latest = rows.filter((r) => r.week === latestWeek);
      return {
        id,
        name: rows[0].name,
        jobs: rows.reduce((n, r) => n + Number(r.jobs), 0),
        cost: c.cost,
        week: sumCost(latest).cost,
        weekJobs: latest.reduce((n, r) => n + Number(r.jobs), 0),
      };
    })
    .sort((a, b) => b.cost - a.cost);
  const examTotals = [...group(spend.exams, (r) => `${r.exam}||${r.paper}`).entries()]
    .map(([k, rows]) => {
      const [exam, paper] = k.split("||");
      return { exam, paper, jobs: rows.reduce((n, r) => n + Number(r.jobs), 0), cost: sumCost(rows).cost };
    })
    .sort((a, b) => b.cost - a.cost);
  const usd = (n: number) => formatUsd(n);

  return (
    <>
      <PageTitle
        title="AI spend"
        description="An estimate of what AI marking and drafting costs, by week, by student and by examination. It updates by itself. The exact bill and the credit balance are in the Anthropic console (platform.claude.com)."
      />
      {error ? <Alert tone="danger" className="mb-6">The figures could not be loaded.</Alert> : null}
      <div className="grid gap-4 sm:grid-cols-3">
        <Card>
          <CardHeader>
            <CardDescription>Latest week{latestWeek ? ` (${weekLabel(latestWeek)})` : ""}</CardDescription>
            <CardTitle className="text-2xl">{usd(thisWeek.cost)}</CardTitle>
          </CardHeader>
        </Card>
        <Card>
          <CardHeader>
            <CardDescription>Last 8 weeks</CardDescription>
            <CardTitle className="text-2xl">{usd(total.cost)}</CardTitle>
          </CardHeader>
        </Card>
        <Card>
          <CardHeader>
            <CardDescription>Average per week</CardDescription>
            <CardTitle className="text-2xl">{usd(weeks.length ? total.cost / weeks.length : 0)}</CardTitle>
          </CardHeader>
        </Card>
      </div>
      {total.unpricedTokens > 0 ? (
        <Alert tone="warning" className="mt-4">
          Some AI work used a model whose price is not set in the app, so it is counted as zero here (about {total.unpricedTokens.toLocaleString("en-GB")} tokens). Add its price in src/lib/ai/prices.ts.
        </Alert>
      ) : null}

      <h2 className="mt-8 mb-3 text-lg font-semibold text-ink">By week</h2>
      <Table>
        <THead>
          <TR><TH>Week (Mon–Sun)</TH><TH>What for</TH><TH className="text-right">AI calls</TH><TH className="text-right">Estimated cost</TH></TR>
        </THead>
        <TBody>
          {weeks.length === 0 ? <TR><TD colSpan={4} className="text-muted-foreground">No AI work recorded in the last 8 weeks.</TD></TR> : null}
          {weeks.flatMap(([w, rows]) => {
            const byKind = [...group(rows, (r) => r.kind).entries()];
            return byKind.map(([kind, kr], i) => (
              <TR key={`${w}-${kind}`}>
                <TD className="whitespace-nowrap">{i === 0 ? weekLabel(w) : ""}</TD>
                <TD>{KIND_LABELS[kind] ?? kind}</TD>
                <TD className="text-right tabular-nums">{kr.reduce((n, r) => n + Number(r.jobs), 0)}</TD>
                <TD className="text-right tabular-nums">{usd(sumCost(kr).cost)}</TD>
              </TR>
            ));
          })}
        </TBody>
      </Table>

      <h2 className="mt-8 mb-3 text-lg font-semibold text-ink">By examination</h2>
      <p className="mb-3 text-sm text-muted-foreground">Student marking and handwriting reading only, last 8 weeks. Shows which examinations use the most funds.</p>
      <Table>
        <THead>
          <TR><TH>Examination</TH><TH>Paper</TH><TH className="text-right">AI calls</TH><TH className="text-right">Estimated cost</TH></TR>
        </THead>
        <TBody>
          {examTotals.length === 0 ? <TR><TD colSpan={4} className="text-muted-foreground">Nothing yet.</TD></TR> : null}
          {examTotals.map((e) => (
            <TR key={`${e.exam}-${e.paper}`}>
              <TD title={e.exam}>{e.exam.length > 80 ? `${e.exam.slice(0, 80)}…` : e.exam}</TD>
              <TD className="text-muted-foreground">{e.paper || "—"}</TD>
              <TD className="text-right tabular-nums">{e.jobs}</TD>
              <TD className="text-right tabular-nums">{usd(e.cost)}</TD>
            </TR>
          ))}
        </TBody>
      </Table>

      <h2 className="mt-8 mb-3 text-lg font-semibold text-ink">By student</h2>
      <p className="mb-3 text-sm text-muted-foreground">Student marking and handwriting reading only. The highest spenders come first.</p>
      <Table>
        <THead>
          <TR><TH>Student</TH><TH className="text-right">Latest week</TH><TH className="text-right">Last 8 weeks</TH><TH className="text-right">AI calls (8 weeks)</TH></TR>
        </THead>
        <TBody>
          {studentTotals.length === 0 ? <TR><TD colSpan={4} className="text-muted-foreground">No student has used AI marking yet.</TD></TR> : null}
          {studentTotals.slice(0, 200).map((s) => (
            <TR key={s.id}>
              <TD>{s.name}</TD>
              <TD className="text-right tabular-nums">{usd(s.week)} <span className="text-muted-foreground">({s.weekJobs})</span></TD>
              <TD className="text-right tabular-nums">{usd(s.cost)}</TD>
              <TD className="text-right tabular-nums">{s.jobs}</TD>
            </TR>
          ))}
        </TBody>
      </Table>
    </>
  );
}
