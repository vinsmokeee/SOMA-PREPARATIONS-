import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { DeskList, type DeskRow } from "@/components/editor/desk-list";
import { bankQueueQuery } from "@/lib/editor/next-question";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "Current affairs questions" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

/**
 * Current-affairs questions in one list, like "ME by subject" (founder, 17 Dec 2026): tick to publish or remove.
 * Same order as the Question bank (newest change first), so Save -> next question follows this list.
 */
const TABS = [
  { key: "waiting", label: "PE · waiting", stage: "PE", status: "ai_generated" },
  { key: "published", label: "PE · published", stage: "PE", status: "published" },
  { key: "written", label: "ME written · published", stage: "ME", status: "published" },
] as const;
const PAGE = 50;

export default async function CurrentAffairsQuestionsPage({ searchParams }: PageProps<"/editor/current-affairs">) {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const sp = await searchParams;
  const tab = TABS.find((t) => t.key === sp.tab) ?? TABS[0];
  const page = Math.max(1, Number(typeof sp.page === "string" ? sp.page : "1") || 1);
  const db = await createClient();
  const [{ data, count, error }, ...counts] = await Promise.all([
    db.from("questions")
      .select("id, stage, question_type, stem, status, flagged, flag_note, ca_items(title)", { count: "exact" })
      .eq("origin", "current_affairs").eq("stage", tab.stage).eq("status", tab.status)
      .order("updated_at", { ascending: false }).order("id", { ascending: false })
      .range((page - 1) * PAGE, page * PAGE - 1),
    ...TABS.map((t) => db.from("questions").select("id", { count: "exact", head: true }).eq("origin", "current_affairs").eq("stage", t.stage).eq("status", t.status)),
  ]);
  type Raw = Pick<DeskRow, "id" | "stage" | "question_type" | "stem" | "status" | "flagged" | "flag_note"> & { ca_items: { title: string } | null };
  const rows: DeskRow[] = ((data ?? []) as unknown as Raw[]).map((r) => ({ ...r, paper: r.ca_items?.title ?? "Current affairs", specialisation: null, subject: null, needs_answer: false, source_year: null }));
  const total = count ?? 0;
  const pages = Math.max(1, Math.ceil(total / PAGE));
  const href = (t: string, p = 1) => `/editor/current-affairs?${new URLSearchParams({ tab: t, ...(p > 1 ? { page: String(p) } : {}) }).toString()}`;
  return (
    <>
      <PageTitle title="Current affairs questions" description="Tick questions to publish them or remove them. Open a question to read its story and edit it." actions={<Link href="/admin/current-affairs?tab=stories" className="text-sm font-medium text-primary hover:underline">Stories</Link>} />
      <nav className="mb-4 flex flex-wrap gap-2 text-sm" aria-label="Lists">
        {TABS.map((t, i) => (
          <Link key={t.key} href={href(t.key)} aria-current={t.key === tab.key ? "page" : undefined}
            className={cn("rounded-full border px-3 py-1", t.key === tab.key ? "border-primary bg-primary text-primary-foreground" : "border-border-strong hover:bg-muted")}>
            {t.label} <span className="tabular-nums">({counts[i]?.count ?? 0})</span>
          </Link>
        ))}
      </nav>
      {error ? <p className="text-sm text-danger">Questions could not be loaded.</p> : null}
      <p className="mb-3 text-sm text-muted-foreground">{total} question{total === 1 ? "" : "s"}{pages > 1 ? ` · page ${page} of ${pages}` : ""}. Removed questions are not deleted; they stay in the Question bank as rejected or archived.</p>
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">Nothing here.</p> : (
        <DeskList rows={rows} desk="current-affairs" tab={tab.key} canPublish canRemove linkBase="/admin/questions"
          linkQuery={bankQueueQuery({ origin: "current_affairs", stage: tab.stage, status: tab.status })} />
      )}
      {pages > 1 ? (
        <nav className="mt-6 flex items-center justify-between text-sm" aria-label="Pages">
          {page > 1 ? <Link href={href(tab.key, page - 1)} className="font-medium text-primary hover:underline">← Previous</Link> : <span />}
          {page < pages ? <Link href={href(tab.key, page + 1)} className="font-medium text-primary hover:underline">Next →</Link> : <span />}
        </nav>
      ) : null}
    </>
  );
}
