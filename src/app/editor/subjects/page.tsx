import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "ME by subject" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

type Unit = { paper_id: string; specialisation_id: string | null; subject_group_id: string | null; paper_code: string; paper_title: string; unit_name: string; waiting: number; flagged: number; published: number; ready: number };

const CATEGORY: Record<string, string> = { general: "General", technical: "Technical", dzongkha: "Dzongkha category", bed: "B.Ed" };
const ROMAN = ["", "I", "II", "III"];
/** "me-technical-3" -> "Technical · Paper III" */
function paperLabel(code: string) {
  const [, cat, n] = code.split("-");
  return `${CATEGORY[cat] ?? cat} · Paper ${ROMAN[Number(n)] ?? n}`;
}
const nf = (n: number) => n.toLocaleString("en");

/** Every ME paper and subject in one list, so the founder can check and publish subject by subject (founder, 13 Dec 2026). */
export default async function SubjectsPage({ searchParams }: PageProps<"/editor/subjects">) {
  const onlyReady = (await searchParams).show === "ready";
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const db = await createClient();
  const { data } = await db.rpc("me_subject_units");
  const all = ((data ?? []) as Unit[]).map((u) => ({ ...u, waiting: Number(u.waiting), flagged: Number(u.flagged), published: Number(u.published), ready: Number(u.ready) }));
  // "Ready to publish" box: only the subjects that have saved questions, opening straight on that tab.
  const units = onlyReady ? all.filter((u) => u.ready > 0) : all;
  const papers = [...new Set(units.map((u) => u.paper_code))];
  const total = all.reduce((a, u) => ({ waiting: a.waiting + u.waiting, ready: a.ready + u.ready, published: a.published + u.published }), { waiting: 0, ready: 0, published: 0 });
  const Pill = ({ u }: { u: Unit }) => u.ready > 0
    ? <span className="shrink-0 rounded-full bg-success-soft px-3 py-1 text-xs font-semibold tabular-nums text-success">{nf(u.ready)} ready</span>
    : u.waiting === 0
    ? <span className="shrink-0 rounded-full bg-success-soft px-3 py-1 text-xs font-medium text-success">All done</span>
    : <span className="shrink-0 rounded-full bg-primary-soft px-3 py-1 text-xs font-semibold tabular-nums text-primary">{nf(u.waiting)} waiting</span>;
  const Meta = ({ u }: { u: Unit }) => (
    <span className="mt-0.5 block text-xs text-muted-foreground">
      {u.waiting ? `${nf(u.waiting)} waiting · ` : ""}{nf(u.published)} published{u.flagged ? <> · <span className="text-warning">{nf(u.flagged)} flagged</span></> : null}
    </span>
  );
  const href = (u: Unit) => `/editor/subjects/list?${new URLSearchParams({ paper: u.paper_id, ...(u.specialisation_id ? { spec: u.specialisation_id } : {}), ...(u.subject_group_id ? { grp: u.subject_group_id } : {}), ...(onlyReady ? { tab: "ready" } : {}) }).toString()}`;
  return (
    <>
      <PageTitle title={onlyReady ? "Ready to publish" : "ME by subject"} description={onlyReady ? "Subjects with questions saved by an editor. Pick one to see them." : "Pick a subject, tick its waiting questions and publish."} />
      {onlyReady ? <Link href="/editor/subjects" className="mb-4 inline-block text-sm font-medium text-primary hover:underline">← All subjects</Link> : null}
      <dl className="mb-8 grid grid-cols-3 divide-x divide-border rounded-2xl border border-border bg-background py-4 text-center">
        {[{ l: "Waiting", v: total.waiting, c: "text-primary", to: null }, { l: "Ready to publish", v: total.ready, c: "text-success", to: onlyReady ? "/editor/subjects" : "/editor/subjects?show=ready" }, { l: "Published", v: total.published, c: "text-ink", to: null }].map((s) => {
          const inner = (
            <>
              <dd className={cn("text-xl font-semibold tabular-nums sm:text-2xl", s.c)}>{nf(s.v)}</dd>
              <dt className="mt-0.5 text-xs text-muted-foreground">{s.l}{s.to ? " ›" : ""}</dt>
            </>
          );
          return s.to ? <Link key={s.l} href={s.to} className="block rounded-xl transition-colors hover:bg-muted">{inner}</Link> : <div key={s.l}>{inner}</div>;
        })}
      </dl>
      {units.length === 0 ? <p className="text-sm text-muted-foreground">Nothing saved by editors is waiting to be published.</p> : null}
      <div className="space-y-5">
        {papers.map((code) => {
          const list = units.filter((u) => u.paper_code === code);
          const head = (
            <>
              <span className="block text-[11px] font-medium uppercase tracking-wider text-muted-foreground">{paperLabel(code)}</span>
              <span className="mt-1 block text-[15px] font-medium leading-snug text-ink">{list[0].paper_title}</span>
            </>
          );
          if (list.length === 1) {
            const u = list[0];
            return (
              <Link key={code} href={href(u)} className="block rounded-2xl border border-border bg-background px-5 py-4 transition-colors hover:bg-muted">
                <span className="flex items-start justify-between gap-3">
                  <span className="min-w-0">{head}<Meta u={u} /></span>
                  <span className="mt-1 flex items-center gap-2"><Pill u={u} /><span aria-hidden className="text-muted-foreground">›</span></span>
                </span>
              </Link>
            );
          }
          return (
            <section key={code} className="overflow-hidden rounded-2xl border border-border bg-background" aria-label={list[0].paper_title}>
              <h2 className="px-5 pb-3 pt-4">{head}</h2>
              <ul className="divide-y divide-border border-t border-border">
                {list.map((u) => (
                  <li key={`${u.paper_id}-${u.specialisation_id}-${u.subject_group_id}`}>
                    <Link href={href(u)} className="flex items-center gap-3 px-5 py-3 transition-colors hover:bg-muted">
                      <span className="min-w-0 flex-1">
                        <span className={cn("block text-[15px]", u.waiting === 0 ? "text-muted-foreground" : "text-ink")}>{u.unit_name}</span>
                        <Meta u={u} />
                      </span>
                      <Pill u={u} />
                      <span aria-hidden className="text-muted-foreground">›</span>
                    </Link>
                  </li>
                ))}
              </ul>
            </section>
          );
        })}
      </div>
    </>
  );
}
