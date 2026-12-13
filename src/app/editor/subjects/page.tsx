import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "ME by subject" };

type Unit = { paper_id: string; specialisation_id: string | null; subject_group_id: string | null; paper_code: string; paper_title: string; unit_name: string; waiting: number; flagged: number; published: number };

const CATEGORY: Record<string, string> = { general: "General", technical: "Technical", dzongkha: "Dzongkha category", bed: "B.Ed" };
const ROMAN = ["", "I", "II", "III"];
/** "me-technical-3" -> "Technical · Paper III" */
function paperLabel(code: string) {
  const [, cat, n] = code.split("-");
  return `${CATEGORY[cat] ?? cat} · Paper ${ROMAN[Number(n)] ?? n}`;
}
const nf = (n: number) => n.toLocaleString("en");

/** Every ME paper and subject in one list, so the founder can check and publish subject by subject (founder, 13 Dec 2026). */
export default async function SubjectsPage() {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const db = await createClient();
  const { data } = await db.rpc("me_subject_units");
  const units = ((data ?? []) as Unit[]).map((u) => ({ ...u, waiting: Number(u.waiting), flagged: Number(u.flagged), published: Number(u.published) }));
  const papers = [...new Set(units.map((u) => u.paper_code))];
  const total = units.reduce((a, u) => ({ waiting: a.waiting + u.waiting, flagged: a.flagged + u.flagged, published: a.published + u.published }), { waiting: 0, flagged: 0, published: 0 });
  return (
    <>
      <PageTitle title="ME by subject" description="Pick a subject, tick its waiting questions and publish." />
      <dl className="mb-8 grid grid-cols-3 gap-3 text-center">
        {[{ l: "Waiting", v: total.waiting, c: "bg-primary-soft text-primary" }, { l: "Flagged", v: total.flagged, c: "bg-warning-soft/60 text-ink" }, { l: "Published", v: total.published, c: "bg-muted text-ink" }].map((s) => (
          <div key={s.l} className={cn("rounded-2xl p-3", s.c)}>
            <dd className="text-xl font-bold tabular-nums sm:text-2xl">{nf(s.v)}</dd>
            <dt className="text-xs opacity-80">{s.l}</dt>
          </div>
        ))}
      </dl>
      <div className="space-y-8">
        {papers.map((code) => {
          const list = units.filter((u) => u.paper_code === code);
          return (
            <section key={code} aria-labelledby={`p-${code}`}>
              <h2 id={`p-${code}`} className="px-1">
                <span className="block text-xs font-semibold uppercase tracking-wide text-muted-foreground">{paperLabel(code)}</span>
                <span className="block text-base font-bold text-ink">{list[0].paper_title}</span>
              </h2>
              <ul className="mt-2 divide-y divide-border overflow-hidden rounded-2xl border border-border bg-background">
                {list.map((u) => {
                  const sp = new URLSearchParams({ paper: u.paper_id, ...(u.specialisation_id ? { spec: u.specialisation_id } : {}), ...(u.subject_group_id ? { grp: u.subject_group_id } : {}) });
                  const done = u.waiting === 0;
                  const name = u.unit_name === "Whole paper" ? "All questions in this paper" : u.unit_name;
                  return (
                    <li key={`${u.paper_id}-${u.specialisation_id}-${u.subject_group_id}`}>
                      <Link href={`/editor/subjects/list?${sp.toString()}`} className="flex items-center gap-3 px-4 py-3.5 hover:bg-muted">
                        <span className="min-w-0 flex-1">
                          <span className={cn("block font-medium", done ? "text-muted-foreground" : "text-ink")}>{name}</span>
                          <span className="mt-0.5 block text-xs text-muted-foreground">
                            {nf(u.published)} published{u.flagged ? <> · <span className="font-medium text-warning">{nf(u.flagged)} flagged</span></> : null}
                          </span>
                        </span>
                        {done ? (
                          <span className="shrink-0 rounded-full bg-success-soft px-2.5 py-1 text-xs font-semibold text-success">All done</span>
                        ) : (
                          <span className="shrink-0 rounded-full bg-primary-soft px-2.5 py-1 text-xs font-bold tabular-nums text-primary">{nf(u.waiting)} waiting</span>
                        )}
                        <span aria-hidden className="shrink-0 text-muted-foreground">›</span>
                      </Link>
                    </li>
                  );
                })}
              </ul>
            </section>
          );
        })}
      </div>
    </>
  );
}
