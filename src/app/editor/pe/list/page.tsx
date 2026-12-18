import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { DeskList, type DeskRow } from "@/components/editor/desk-list";
import { bankQueueQuery } from "@/lib/editor/next-question";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "PE section list" };

const WAITING = ["awaiting_review", "draft", "ai_generated"];
const TABS = [{ key: "waiting", label: "Waiting" }, { key: "ready", label: "Ready to publish" }, { key: "flagged", label: "Flagged" }, { key: "published", label: "Published" }] as const;
const PAGE = 50;

/** One PE section's questions (not current affairs): tick to publish or remove (founder, 18 Dec 2026). */
export default async function PeListPage({ searchParams }: PageProps<"/editor/pe/list">) {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const sp = await searchParams;
  const section = typeof sp.section === "string" && /^[0-9a-f-]{36}$/.test(sp.section) ? sp.section : "";
  if (!section) notFound();
  const tab = TABS.find((t) => t.key === sp.tab)?.key ?? "waiting";
  const page = Math.max(1, Number(typeof sp.page === "string" ? sp.page : "1") || 1);
  const db = await createClient();
  const { data: sub } = await db.from("subjects").select("name").eq("id", section).eq("stage", "PE").maybeSingle();
  if (!sub) notFound();
  let q = db.from("questions")
    .select("id, stage, question_type, stem, status, flagged, flag_note, source_year, subjects(name)", { count: "exact" })
    .eq("stage", "PE").eq("subject_id", section).neq("origin", "current_affairs").eq("question_type", "mcq")
    .order("updated_at", { ascending: false }).order("id", { ascending: false }).range((page - 1) * PAGE, page * PAGE - 1);
  q = tab === "published" ? q.eq("status", "published") : tab === "ready" ? q.eq("status", "verified") : q.in("status", WAITING);
  if (tab === "flagged") q = db.from("questions")
    .select("id, stage, question_type, stem, status, flagged, flag_note, source_year, subjects(name)", { count: "exact" })
    .eq("stage", "PE").eq("subject_id", section).neq("origin", "current_affairs").eq("question_type", "mcq").eq("flagged", true).in("status", [...WAITING, "verified", "published"])
    .order("updated_at", { ascending: false }).order("id", { ascending: false }).range((page - 1) * PAGE, page * PAGE - 1);
  const { data, count, error } = await q;
  type Raw = Pick<DeskRow, "id" | "stage" | "question_type" | "stem" | "status" | "flagged" | "flag_note" | "source_year"> & { subjects: { name: string } | null };
  const rows: DeskRow[] = ((data ?? []) as unknown as Raw[]).map((r) => ({ ...r, paper: null, specialisation: null, subject: r.subjects?.name ?? null, needs_answer: false }));
  const total = count ?? 0;
  const pages = Math.max(1, Math.ceil(total / PAGE));
  const href = (t: string, p = 1) => `/editor/pe/list?${new URLSearchParams({ section, tab: t, ...(p > 1 ? { page: String(p) } : {}) }).toString()}`;
  const bankStatus = tab === "published" ? "published" : tab === "ready" ? "verified" : "awaiting_review";
  return (
    <>
      <PageTitle title={`PE · ${sub.name}`} description="Tick questions and publish them, or remove them. Open a question to edit it first." actions={<Link href="/editor/pe" className="text-sm font-medium text-primary hover:underline">All sections</Link>} />
      <nav className="mb-4 flex flex-wrap gap-2 text-sm" aria-label="Lists">
        {TABS.map((t) => (
          <Link key={t.key} href={href(t.key)} aria-current={t.key === tab ? "page" : undefined}
            className={cn("rounded-full border px-3 py-1", t.key === tab ? "border-primary bg-primary text-primary-foreground" : "border-border-strong hover:bg-muted")}>{t.label}</Link>
        ))}
      </nav>
      {error ? <p className="text-sm text-danger">Questions could not be loaded.</p> : null}
      <p className="mb-3 text-sm text-muted-foreground">{total} question{total === 1 ? "" : "s"}{pages > 1 ? ` · page ${page} of ${pages}` : ""}. Removed questions are not deleted; they stay in the Question bank as rejected or archived.</p>
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">Nothing here.</p> : (
        <DeskList rows={rows} desk="pe" tab={tab} canPublish canRemove linkBase="/admin/questions"
          linkQuery={bankQueueQuery({ stage: "PE", subject: section, status: bankStatus })} />
      )}
      {pages > 1 ? (
        <nav className="mt-6 flex items-center justify-between text-sm" aria-label="Pages">
          {page > 1 ? <Link href={href(tab, page - 1)} className="font-medium text-primary hover:underline">← Previous</Link> : <span />}
          {page < pages ? <Link href={href(tab, page + 1)} className="font-medium text-primary hover:underline">Next →</Link> : <span />}
        </nav>
      ) : null}
    </>
  );
}
