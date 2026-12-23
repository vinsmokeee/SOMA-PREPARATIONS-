import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { DeskList, type DeskRow } from "@/components/editor/desk-list";
import { unitQueueQuery } from "@/lib/editor/next-question";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "ME subject list" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

const WAITING = ["awaiting_review", "draft", "ai_generated"];
const TABS = [{ key: "waiting", label: "Waiting" }, { key: "ready", label: "Ready to publish" }, { key: "flagged", label: "Flagged" }, { key: "published", label: "Published" }] as const;
const uuid = (v: unknown) => (typeof v === "string" && /^[0-9a-f-]{36}$/.test(v) ? v : "");
const PAGE = 50;

export default async function SubjectListPage({ searchParams }: PageProps<"/editor/subjects/list">) {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const sp = await searchParams;
  const paper = uuid(sp.paper), spec = uuid(sp.spec), grp = uuid(sp.grp);
  if (!paper) notFound();
  const tab = TABS.find((t) => t.key === sp.tab)?.key ?? "waiting";
  const page = Math.max(1, Number(typeof sp.page === "string" ? sp.page : "1") || 1);
  const db = await createClient();
  let q = db.from("questions")
    .select("id, stage, question_type, stem, status, flagged, flag_note, source_year, exam_papers(title), specialisations(name), subject_groups(name)", { count: "exact" })
    .eq("stage", "ME").eq("paper_id", paper)
    .order("created_at").order("id").range((page - 1) * PAGE, page * PAGE - 1);
  q = spec ? q.eq("specialisation_id", spec) : q.is("specialisation_id", null);
  q = grp ? q.eq("subject_group_id", grp) : q.is("subject_group_id", null);
  q = tab === "published" ? q.eq("status", "published") : tab === "ready" ? q.eq("status", "verified") : tab === "flagged" ? q.eq("flagged", true).in("status", [...WAITING, "verified", "published"]) : q.in("status", WAITING);
  const { data, count, error } = await q;
  type Raw = Omit<DeskRow, "paper" | "specialisation" | "subject" | "needs_answer"> & { exam_papers: { title: string } | null; specialisations: { name: string } | null; subject_groups: { name: string } | null };
  const raw = (data ?? []) as unknown as Raw[];
  const rows: DeskRow[] = raw.map((r) => ({ ...r, paper: r.exam_papers?.title ?? null, specialisation: r.specialisations?.name ?? r.subject_groups?.name ?? null, subject: null, needs_answer: false }));
  const title = raw[0] ? `${raw[0].specialisations?.name ?? raw[0].subject_groups?.name ?? "Whole paper"} · ${raw[0].exam_papers?.title ?? ""}` : "ME subject list";
  const total = count ?? 0;
  const pages = Math.max(1, Math.ceil(total / PAGE));
  const base = { paper, ...(spec ? { spec } : {}), ...(grp ? { grp } : {}) };
  const href = (t: string, p = 1) => `/editor/subjects/list?${new URLSearchParams({ ...base, tab: t, ...(p > 1 ? { page: String(p) } : {}) }).toString()}`;
  return (
    <>
      <PageTitle title={title} description="Tick questions and publish them. Open a question to edit it first." actions={<Link href="/editor/subjects" className="text-sm font-medium text-primary hover:underline">All subjects</Link>} />
      <nav className="mb-4 flex flex-wrap gap-2 text-sm" aria-label="Lists">
        {TABS.map((t) => (
          <Link key={t.key} href={href(t.key)} aria-current={t.key === tab ? "page" : undefined}
            className={cn("rounded-full border px-3 py-1", t.key === tab ? "border-primary bg-primary text-primary-foreground" : "border-border-strong hover:bg-muted")}>{t.label}</Link>
        ))}
      </nav>
      {error ? <p className="text-sm text-danger">Questions could not be loaded.</p> : null}
      <p className="mb-3 text-sm text-muted-foreground">{total} question{total === 1 ? "" : "s"}{pages > 1 ? ` · page ${page} of ${pages}` : ""}.</p>
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">Nothing here.</p> : <DeskList rows={rows} desk="subjects" tab={tab} canPublish linkBase="/admin/questions" linkQuery={unitQueueQuery(paper, spec, grp, tab)} />}
      {pages > 1 ? (
        <nav className="mt-6 flex items-center justify-between text-sm" aria-label="Pages">
          {page > 1 ? <Link href={href(tab, page - 1)} className="font-medium text-primary hover:underline">← Previous</Link> : <span />}
          {page < pages ? <Link href={href(tab, page + 1)} className="font-medium text-primary hover:underline">Next →</Link> : <span />}
        </nav>
      ) : null}
    </>
  );
}
