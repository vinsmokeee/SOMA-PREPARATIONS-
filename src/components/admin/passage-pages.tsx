import Link from "next/link";
import { notFound } from "next/navigation";
import { ChevronLeft } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import { PassageEditor } from "@/components/admin/passage-editor";
import { Badge } from "@/components/ui/badge";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { listPassages, loadPassage, passageSnippet } from "@/lib/editor/passage-data";
import { createClient } from "@/lib/supabase/server";

/** The list of passages still to do, Dzongkha first (it needs the most careful check). */
export async function PassageListView({ base, title, all = false }: { base: string; title: string; all?: boolean }) {
  const db = await createClient();
  const rows = await listPassages(db, !all);
  const dz = rows.filter((r) => r.is_dzongkha);
  const other = rows.filter((r) => !r.is_dzongkha);
  const section = (name: string, list: typeof rows) => list.length === 0 ? null : (
    <section className="mb-8">
      <h2 className="mb-2 font-bold text-ink">{name} <span className="font-normal text-muted-foreground">({list.length})</span></h2>
      <ul className="divide-y divide-border rounded-2xl border border-border">
        {list.map((r) => (
          <li key={r.passage_group}>
            <Link href={`${base}/${r.passage_group}`} className="block p-4 hover:bg-muted">
              <span className="flex flex-wrap items-center gap-2 text-sm">
                {r.waiting > 0 ? <Badge tone="warning">{r.waiting} to check</Badge> : <Badge tone="green">Published</Badge>}
                <span className="text-muted-foreground">{r.total} questions</span>
              </span>
              <span className="mt-1 block text-[15px] text-ink [overflow-wrap:anywhere]">{passageSnippet(r.sample)}…</span>
            </Link>
          </li>
        ))}
      </ul>
    </section>
  );
  return (
    <>
      <PageTitle title={title} description="Each passage opens with all its questions together, so you correct it once. Dzongkha comes first." />
      <nav className="mb-4 flex gap-2 text-sm" aria-label="Show">
        <Link href={base} className={`rounded-full border px-3 py-1 ${all ? "border-border-strong hover:bg-muted" : "border-primary bg-primary text-primary-foreground"}`}>Still to check</Link>
        <Link href={`${base}?all=1`} className={`rounded-full border px-3 py-1 ${all ? "border-primary bg-primary text-primary-foreground" : "border-border-strong hover:bg-muted"}`}>All, including published</Link>
      </nav>
      {rows.length === 0 ? <p className="text-sm text-muted-foreground">No passages waiting. Everything is published. Tap &ldquo;All, including published&rdquo; to edit one again.</p> : null}
      {section("Dzongkha passages", dz)}
      {section("English passages", other)}
    </>
  );
}

export async function PassageView({ base, group, done }: { base: string; group: string; done?: boolean }) {
  const user = await getCurrentUser();
  const db = await createClient();
  const data = await loadPassage(db, group);
  if (!data) notFound();
  return (
    <>
      <Link href={base} className="inline-flex items-center gap-1 text-sm font-medium text-muted-foreground hover:text-ink">
        <ChevronLeft className="size-4" aria-hidden /> All passages
      </Link>
      <div className="mt-3">
        <PageTitle title="Passage and its questions" description={`${data.questions.length} questions share this passage. Edit anything here, then press one Save.`} />
      </div>
      <PassageEditor key={data.version} data={data} base={base} canPublish={!!user && can(user, "questions.publish")} flash={done ? "Saved. This is the next passage." : undefined} />
    </>
  );
}
