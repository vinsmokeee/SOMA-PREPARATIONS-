import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "ME by subject" };

type Unit = { paper_id: string; specialisation_id: string | null; subject_group_id: string | null; paper_code: string; paper_title: string; unit_name: string; waiting: number; flagged: number; published: number };

/** Every ME paper and subject in one list, so the founder can check and publish subject by subject (founder, 13 Dec 2026). */
export default async function SubjectsPage() {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) notFound();
  const db = await createClient();
  const { data } = await db.rpc("me_subject_units");
  const units = ((data ?? []) as Unit[]).map((u) => ({ ...u, waiting: Number(u.waiting), flagged: Number(u.flagged), published: Number(u.published) }));
  const papers = [...new Set(units.map((u) => u.paper_code))];
  return (
    <>
      <PageTitle title="ME by subject" description="Every ME paper and subject. Open one to tick and publish its waiting questions." />
      {papers.map((code) => {
        const list = units.filter((u) => u.paper_code === code);
        return (
          <section key={code} className="mb-8">
            <h2 className="mb-2 font-semibold text-ink">{list[0].paper_title}</h2>
            <ul className="divide-y divide-border rounded-2xl border border-border">
              {list.map((u) => {
                const sp = new URLSearchParams({ paper: u.paper_id, ...(u.specialisation_id ? { spec: u.specialisation_id } : {}), ...(u.subject_group_id ? { grp: u.subject_group_id } : {}) });
                return (
                  <li key={`${u.paper_id}-${u.specialisation_id}-${u.subject_group_id}`}>
                    <Link href={`/editor/subjects/list?${sp.toString()}`} className="flex items-center justify-between gap-3 p-4 hover:bg-muted">
                      <span className="font-medium text-ink">{u.unit_name}</span>
                      <span className="text-right text-xs text-muted-foreground">
                        <span className="font-bold tabular-nums text-ink">{u.waiting}</span> waiting
                        {u.flagged ? <> · <span className="tabular-nums">{u.flagged}</span> flagged</> : null} · <span className="tabular-nums">{u.published}</span> published
                      </span>
                    </Link>
                  </li>
                );
              })}
            </ul>
          </section>
        );
      })}
    </>
  );
}
