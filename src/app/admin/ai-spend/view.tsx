import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { SelectField, TextField } from "@/components/app/fields";
import { Alert } from "@/components/ui/alert";
import { computeFunds, type FundsData } from "@/lib/ai/funds";
import { Card, CardDescription, CardHeader, CardTitle } from "@/components/ui/card";
import { Table, TBody, TD, TH, THead, TR } from "@/components/ui/table";
import { formatUsd, sumCost } from "@/lib/ai/prices";
import { recordAiFundsAction } from "./actions";

export type WeekRow = { week: string; kind: string; model: string; jobs: number; tin: number; tout: number };
export type StudentRow = { user_id: string; name: string; week: string; model: string; jobs: number; tin: number; tout: number };
export type ExamRow = { exam: string; paper: string; model: string; jobs: number; tin: number; tout: number };
export type Spend = { weeks: WeekRow[]; students: StudentRow[]; exams: ExamRow[] };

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

export function AiSpendView({ spend, error, funds, canRecord }: { spend: Spend; error: boolean; funds: FundsData | null; canRecord: boolean }) {
  const state = funds ? computeFunds(funds) : null;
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
      <h2 className="mb-3 text-lg font-semibold text-ink">Funds</h2>
      {state ? (
        <>
          {state.level !== "ok" ? (
            <Alert tone={state.level === "empty" ? "danger" : "warning"} className="mb-4">
              {state.level === "empty"
                ? "The recorded funds are used up. AI marking will stop when the Anthropic credit runs out: add funds now."
                : "Funds are getting low. Add funds soon so AI marking does not stop."}
            </Alert>
          ) : null}
          <div className="grid gap-4 sm:grid-cols-3">
            <Card>
              <CardHeader>
                <CardDescription>Estimated funds left</CardDescription>
                <CardTitle className="text-2xl">{usd(Math.max(state.remaining, 0))}</CardTitle>
              </CardHeader>
            </Card>
            <Card>
              <CardHeader>
                <CardDescription>Spent since {new Date(funds?.baseline_at ?? "").toLocaleDateString("en-GB", { day: "numeric", month: "short", timeZone: "Asia/Thimphu" })}</CardDescription>
                <CardTitle className="text-2xl">{usd(state.spentSince)}</CardTitle>
              </CardHeader>
            </Card>
            <Card>
              <CardHeader>
                <CardDescription>At the last 4 weeks&apos; pace</CardDescription>
                <CardTitle className="text-2xl">{state.weeksLeft === null ? "No spending yet" : `about ${Math.max(Math.round(state.weeksLeft), 0)} weeks left`}</CardTitle>
              </CardHeader>
            </Card>
          </div>
        </>
      ) : (
        <Alert tone="warning" className="mb-4">No funds recorded yet. Record the money you add to the Anthropic account below, and this page will show how much is left.</Alert>
      )}
      {canRecord ? (
        <Card className="mt-4">
          <CardHeader>
            <CardTitle>Record funds</CardTitle>
            <CardDescription>
              After you add credit at platform.claude.com, enter it here. Now and then, check the balance in the Anthropic console and record it as &ldquo;Balance now&rdquo;: this corrects any small difference in the estimate.
            </CardDescription>
          </CardHeader>
          <div className="px-6 pb-6">
            <ActionForm action={recordAiFundsAction} submitLabel="Save" className="grid gap-4 sm:grid-cols-3">
              <SelectField name="kind" label="What happened" options={[{ value: "added", label: "I added funds" }, { value: "balance", label: "Balance now (from the Anthropic console)" }]} />
              <TextField type="number" step="0.01" name="amount_usd" label="Amount (US dollars)" required />
              <TextField name="note" label="Note (optional)" />
            </ActionForm>
          </div>
        </Card>
      ) : null}
      {funds && funds.entries.length > 0 ? (
        <Table className="mt-4">
          <THead>
            <TR><TH>When</TH><TH>What</TH><TH className="text-right">Amount</TH><TH>Note</TH></TR>
          </THead>
          <TBody>
            {funds.entries.map((e) => (
              <TR key={e.id}>
                <TD className="whitespace-nowrap tabular-nums text-muted-foreground">{new Date(e.created_at).toLocaleString("en-GB", { dateStyle: "medium", timeStyle: "short", timeZone: "Asia/Thimphu" })}</TD>
                <TD>{e.kind === "added" ? "Funds added" : "Balance read from console"}</TD>
                <TD className="text-right tabular-nums">{usd(Number(e.amount_usd))}</TD>
                <TD className="text-muted-foreground">{e.note ?? ""}</TD>
              </TR>
            ))}
          </TBody>
        </Table>
      ) : null}

      <h2 className="mt-8 mb-3 text-lg font-semibold text-ink">Spending</h2>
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
