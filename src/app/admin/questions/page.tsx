import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { QuestionList, type ListRow } from "@/components/admin/question-list";
import { Button } from "@/components/ui/button";
import { Input, Select } from "@/components/ui/input";
import { can, requirePermission } from "@/lib/auth/dal";
import { STATUS_LABELS } from "@/lib/admin/question-labels";
import { TYPE_LABELS } from "@/lib/exam/types";
import { createClient } from "@/lib/supabase/server";
import { QUESTION_TYPES } from "@/lib/validation/question";
import { bankQueueQuery } from "@/lib/editor/next-question";
import { ActionForm } from "@/components/app/action-form";
import { countCheckedPastPapers, publishCheckedPastPapersAction, publishVerifiedFilteredAction, refreshPublishFirstAction } from "./actions";

export const metadata: Metadata = { title: "Question bank" };

const STATUSES = ["awaiting_review", "draft", "revision_requested", "verified", "published", "rejected", "archived", "ai_generated"];
const PAGE_SIZE = 50;
const str = (v: unknown) => (typeof v === "string" ? v : "");

export const maxDuration = 120;

export default async function QuestionsPage({ searchParams }: PageProps<"/admin/questions">) {
  const user = await requirePermission("admin.access", "/admin/questions");
  const p = await searchParams;
  const status = STATUSES.includes(str(p.status)) ? str(p.status) : "";
  const stage = p.stage === "PE" || p.stage === "ME" ? p.stage : "";
  const type = (QUESTION_TYPES as readonly string[]).includes(str(p.type)) ? str(p.type) : "";
  const difficulty = ["foundation", "standard", "advanced"].includes(str(p.difficulty)) ? str(p.difficulty) : "";
  const origin = ["original", "ai_generated", "historical_official", "current_affairs"].includes(str(p.origin)) ? str(p.origin) : "";
  const subject = /^[0-9a-f-]{36}$/.test(str(p.subject)) ? str(p.subject) : "";
  const q = str(p.q).trim().slice(0, 100);
  const first = str(p.first) === "1" ? "1" : "";
  const page = Math.max(1, Number(str(p.page)) || 1);

  const db = await createClient();
  const checked = await countCheckedPastPapers();
  let query = db
    .from("questions")
    .select(`id, stage, question_type, stem, status, difficulty, origin, updated_at, subjects(name)${first ? ", publish_first_picks!inner(question_id)" : ""}`, { count: "exact" })
    .order("updated_at", { ascending: false })
    .range((page - 1) * PAGE_SIZE, page * PAGE_SIZE - 1);
  query = status ? query.eq("status", status) : query.neq("status", "archived");
  if (stage) query = query.eq("stage", stage);
  if (type) query = query.eq("question_type", type);
  if (difficulty) query = query.eq("difficulty", difficulty);
  if (origin) query = query.eq("origin", origin);
  if (subject) query = query.eq("subject_id", subject);
  if (q) query = query.ilike("stem", `%${q.replace(/[%_\\]/g, (m) => `\\${m}`)}%`);
  const [{ data, error, count }, counts, subjects, firstLeft] = await Promise.all([
    query,
    db.rpc("question_status_counts"),
    db.from("subjects").select("id, stage, name").eq("is_active", true).order("sort_order"),
    db.from("publish_first_picks").select("question_id, questions!inner(status)", { count: "exact", head: true }).in("questions.status", ["awaiting_review", "draft", "ai_generated", "verified"]),
  ]);
  const rows: ListRow[] = ((data ?? []) as unknown as (Omit<ListRow, "subject"> & { subjects: { name: string } | null })[]).map(({ subjects: s, ...r }) => ({ ...r, subject: s?.name ?? null }));
  const byStatus = new Map<string, number>();
  for (const r of (counts.data ?? []) as { status: string; n: number }[]) byStatus.set(r.status, Number(r.n));
  const pages = Math.max(1, Math.ceil((count ?? 0) / PAGE_SIZE));
  const qs = (n: number) => {
    const sp = new URLSearchParams(Object.entries({ status, stage, type, difficulty, origin, subject, q, first }).filter(([, v]) => v) as [string, string][]);
    sp.set("page", String(n));
    return `/admin/questions?${sp.toString()}`;
  };

  return (
    <>
      <PageTitle
        title="Question bank"
        description="Every question goes Draft → Awaiting review → Verified → Published. Nothing reaches students until it is published."
        actions={
          <>
            <Button asChild variant="secondary"><Link href="/admin/questions/repeated">Repeated questions</Link></Button>
            <Button asChild variant="secondary"><Link href="/admin/questions/import">Import CSV</Link></Button>
            <Button asChild><Link href="/admin/questions/new">New question</Link></Button>
          </>
        }
      />
      {checked > 0 ? (
        <section className="mb-6 rounded-2xl bg-primary-soft p-4 ring-1 ring-primary/20">
          <h2 className="font-bold text-ink">{checked} past-paper questions are ready to publish</h2>
          <p className="mt-1 text-sm text-ink">These are English, Aptitude and Data Interpretation questions from the BCSE 2010 and 2011 papers. Claude worked out each answer and explanation and is highly confident they are correct. Questions it was less sure about, and all Dzongkha questions, are not included.</p>
          <ActionForm action={publishCheckedPastPapersAction} submitLabel={`Publish these ${checked} questions`} className="mt-3"
            confirm={`Publish ${checked} past-paper questions for students?`} />
        </section>
      ) : null}
      {(firstLeft.count ?? 0) > 0 || first ? (
        <section className="mb-6 rounded-2xl bg-primary-soft p-4 ring-1 ring-primary/20">
          <h2 className="font-bold text-ink">Publish first: {firstLeft.count ?? 0} questions still to check</h2>
          <p className="mt-1 text-sm text-ink">These are the fewest ME questions that give every paper and subject its first full mock. Check these before the rest. Some need an expert (Traditional Medicine, Microbiology, Biotechnology, Buddhist Studies).</p>
          <div className="mt-3 flex flex-wrap gap-2">
            <Button asChild><Link href="/admin/questions?first=1&status=awaiting_review">Open the list</Link></Button>
            {can(user, "questions.publish") ? <ActionForm action={refreshPublishFirstAction} submitLabel="Rebuild the list" /> : null}
          </div>
        </section>
      ) : null}
      <div className="mb-4 flex flex-wrap gap-2 text-sm">
        {["awaiting_review", "verified", "published", "draft", "revision_requested"].map((s) => (
          <Link key={s} href={`/admin/questions?status=${s}`} className="rounded-full border border-border-strong px-3 py-1 hover:bg-muted">
            {STATUS_LABELS[s]} <span className="tabular-nums text-muted-foreground">{byStatus.get(s) ?? 0}</span>
          </Link>
        ))}
      </div>
      <form className="mb-6 grid gap-2 sm:grid-cols-2 lg:grid-cols-4" role="search">
        <Input name="q" defaultValue={q} placeholder="Search question text" aria-label="Search question text" className="h-10 lg:col-span-2" />
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Status
          <Select name="status" defaultValue={status} aria-label="Status" className="h-10">
          <option value="">All except archived</option>
          {STATUSES.map((s) => <option key={s} value={s}>{STATUS_LABELS[s]}</option>)}
        </Select></label>
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Exam
          <Select name="stage" defaultValue={stage} aria-label="Stage" className="h-10">
          <option value="">PE and ME</option><option value="PE">PE</option><option value="ME">ME</option>
        </Select></label>
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Subject
          <Select name="subject" defaultValue={subject} aria-label="Subject" className="h-10">
          <option value="">All subjects</option>
          {(subjects.data ?? []).map((s) => <option key={s.id} value={s.id}>{s.stage} · {s.name}</option>)}
        </Select></label>
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Question type
          <Select name="type" defaultValue={type} aria-label="Type" className="h-10">
          <option value="">All types</option>
          {QUESTION_TYPES.map((t) => <option key={t} value={t}>{TYPE_LABELS[t]}</option>)}
        </Select></label>
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Difficulty
          <Select name="difficulty" defaultValue={difficulty} aria-label="Difficulty" className="h-10">
          <option value="">Any difficulty</option><option value="foundation">Foundation</option><option value="standard">Standard</option><option value="advanced">Advanced</option>
        </Select></label>
        <label className="grid gap-1 text-xs font-semibold text-muted-foreground">Where it came from
          <Select name="origin" defaultValue={origin} aria-label="Origin" className="h-10">
          <option value="">Any origin</option><option value="original">Original (Merit Guide)</option><option value="historical_official">Past paper</option><option value="ai_generated">AI-assisted</option><option value="current_affairs">Current affairs</option>
        </Select></label>
        {first ? <input type="hidden" name="first" value="1" /> : null}
        <Button type="submit" variant="secondary" className="h-10 lg:col-span-4 lg:w-40">Filter</Button>
      </form>
      {error ? <p className="text-sm text-danger">Questions could not be loaded.</p> : null}
      {status === "verified" && (count ?? 0) > 0 && can(user, "questions.publish") ? (
        <ActionForm action={publishVerifiedFilteredAction} submitLabel={`Publish all ${count} in this list`} confirm={`Publish all ${count} verified questions in this list for students?`} className="mb-4 rounded-xl border border-primary/30 bg-primary-soft p-4">
          <p className="text-sm text-ink">Happy with everything here? One tap publishes the whole list (up to 1,000 at a time), not only this page.</p>
          {(["stage", "type", "difficulty", "origin", "subject", "q"] as const).map((k) => <input key={k} type="hidden" name={k} value={{ stage, type, difficulty, origin, subject, q }[k]} />)}
        </ActionForm>
      ) : null}
      <p className="mb-3 text-sm text-muted-foreground">{count ?? 0} question{count === 1 ? "" : "s"}{pages > 1 ? ` · page ${page} of ${pages}` : ""}</p>
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">No questions match.</p> : <QuestionList key={status} rows={rows} status={status} canPublish={can(user, "questions.publish")} queueQuery={bankQueueQuery({ status, stage, type, difficulty, origin, subject, q, first })} />}
      {pages > 1 ? (
        <nav className="mt-6 flex items-center justify-between text-sm" aria-label="Pages">
          {page > 1 ? <Link href={qs(page - 1)} className="font-medium text-primary hover:underline">← Previous</Link> : <span />}
          {page < pages ? <Link href={qs(page + 1)} className="font-medium text-primary hover:underline">Next →</Link> : <span />}
        </nav>
      ) : null}
    </>
  );
}
