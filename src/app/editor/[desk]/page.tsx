import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { STATUS_LABELS, STATUS_TONES } from "@/lib/admin/question-labels";
import { TYPE_LABELS } from "@/lib/exam/types";
import { deskName, getDeskCounts, getMyDesks, isDesk, isTab, TABS } from "@/lib/editor/desks";
import { getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "Editor desk" };

type Row = { id: string; stage: string; question_type: string; stem: string; status: string; flagged: boolean; flag_note: string | null;
  needs_answer: boolean; subject: string | null; paper: string | null; specialisation: string | null; source_year: number | null };
const str = (v: unknown) => (typeof v === "string" ? v : "");

export default async function DeskPage({ params, searchParams }: PageProps<"/editor/[desk]">) {
  const { desk } = await params;
  if (!isDesk(desk)) notFound();
  if (!(await getMyDesks()).includes(desk)) notFound();
  const sp = await searchParams;
  const tab = isTab(sp.tab) ? sp.tab : "flagged";
  const q = str(sp.q).trim().slice(0, 100);
  const page = Math.max(1, Number(str(sp.page)) || 1);
  const me = await getCurrentUser();
  // Published questions are gone from editors' lists (founder, 12 Dec 2026); the founder still sees every tab.
  const tabs = me?.isSuperAdmin ? TABS : TABS.filter((t) => t.key !== "published");
  const db = await createClient();
  const [counts, { data, error }] = await Promise.all([
    getDeskCounts(desk),
    db.rpc("desk_questions", { _desk: desk, _tab: tab, _q: q, _page: page }),
  ]);
  const res = (data ?? { total: 0, rows: [] }) as { total: number; rows: Row[] };
  const pages = Math.max(1, Math.ceil(res.total / 50));
  const href = (t: string, p = 1) => `/editor/${desk}?${new URLSearchParams({ tab: t, ...(q ? { q } : {}), ...(p > 1 ? { page: String(p) } : {}) }).toString()}`;
  const current = TABS.find((t) => t.key === tab)!;

  return (
    <>
      <PageTitle title={deskName(desk)} description={current.hint} actions={<Link href={`/editor/${desk}/passages`} className="text-sm font-medium text-primary hover:underline">Reading passages</Link>} />
      <nav className="mb-4 flex flex-wrap gap-2 text-sm" aria-label="Lists">
        {tabs.map((t) => (
          <Link key={t.key} href={href(t.key)} aria-current={t.key === tab ? "page" : undefined}
            className={cn("rounded-full border px-3 py-1", t.key === tab ? "border-primary bg-primary text-primary-foreground" : "border-border-strong hover:bg-muted")}>
            {t.label} <span className="tabular-nums opacity-80">{counts[t.key]}</span>
          </Link>
        ))}
      </nav>
      <form className="mb-4 flex gap-2" role="search">
        <input type="hidden" name="tab" value={tab} />
        <Input name="q" defaultValue={q} placeholder="Search question text" aria-label="Search question text" className="h-10" />
        <Button type="submit" variant="secondary" className="h-10">Search</Button>
      </form>
      {error ? <p className="text-sm text-danger">Questions could not be loaded.</p> : null}
      <p className="mb-3 text-sm text-muted-foreground">{res.total} question{res.total === 1 ? "" : "s"}{pages > 1 ? ` · page ${page} of ${pages}` : ""}. Questions are grouped by paper and year.</p>
      {res.rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">Nothing here.</p> : (
        <ul className="divide-y divide-border rounded-2xl border border-border">
          {res.rows.map((r) => (
            <li key={r.id}>
              <Link href={`/editor/${desk}/q/${r.id}?tab=${tab}`} className="block p-4 hover:bg-muted">
                <span className="flex flex-wrap items-center gap-2 text-xs text-muted-foreground">
                  <Badge tone={STATUS_TONES[r.status]}>{STATUS_LABELS[r.status]}</Badge>
                  {r.flagged ? <Badge tone="warning">Flagged</Badge> : null}
                  {r.needs_answer ? <Badge tone="danger">Needs answer</Badge> : null}
                  <span>{r.stage} · {[r.paper ?? r.subject, r.specialisation, r.source_year].filter(Boolean).join(" · ")} · {TYPE_LABELS[r.question_type as keyof typeof TYPE_LABELS] ?? r.question_type}</span>
                </span>
                <span className="mt-1 line-clamp-2 block text-ink">{r.stem}</span>
                {r.flagged && r.flag_note ? <span className="mt-1 line-clamp-2 block text-xs text-warning">Why flagged: {r.flag_note}</span> : null}
              </Link>
            </li>
          ))}
        </ul>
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
