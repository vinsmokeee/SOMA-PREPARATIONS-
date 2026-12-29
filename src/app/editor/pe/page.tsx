import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { PageTitle } from "@/components/app/app-shell";
import { can, getCurrentUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { getMyDesks } from "@/lib/editor/desks";
import DeskPage from "../[desk]/page";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "PE questions" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

/** The four PE sections, in the order of the real paper (founder, 18 Dec 2026: "Make a PE question menu"). */
const PE_SECTIONS = ["english-communication", "logic-analytical-problem-solving", "data-interpretation", "dzongkha-communication"] as const;
const WAITING = ["awaiting_review", "draft", "ai_generated"];
const nf = (n: number) => n.toLocaleString("en");

export default async function PeQuestionsPage({ searchParams }: PageProps<"/editor/pe">) {
  const me = await getCurrentUser();
  if (!me || !can(me, "questions.publish")) {
    // This address is also the PE desk's own address: an editor assigned to the PE desk gets their desk here, not "Page not found".
    if (me && (await getMyDesks()).includes("pe")) return <DeskPage params={Promise.resolve({ desk: "pe" })} searchParams={searchParams} />;
    notFound();
  }
  const db = await createClient();
  const { data: subs } = await db.from("subjects").select("id, name, slug, sort_order").eq("stage", "PE").in("slug", [...PE_SECTIONS]).order("sort_order");
  const sections = (subs ?? []).sort((a, b) => PE_SECTIONS.indexOf(a.slug as (typeof PE_SECTIONS)[number]) - PE_SECTIONS.indexOf(b.slug as (typeof PE_SECTIONS)[number]));
  // Current-affairs questions have their own page; everything here is the regular PE bank (4 small counts per section).
  const rows = await Promise.all(sections.map(async (s) => {
    const mine = () => db.from("questions").select("id", { count: "exact", head: true }).eq("stage", "PE").eq("subject_id", s.id).neq("origin", "current_affairs").eq("question_type", "mcq");
    const [w, p, fl, r] = await Promise.all([
      mine().in("status", WAITING),
      mine().eq("status", "published"),
      mine().eq("flagged", true).in("status", [...WAITING, "verified", "published"]),
      mine().eq("status", "verified"),
    ]);
    return { ...s, waiting: w.count ?? 0, published: p.count ?? 0, flagged: fl.count ?? 0, ready: r.count ?? 0 };
  }));
  const total = rows.reduce((a, r) => ({ waiting: a.waiting + r.waiting, ready: a.ready + r.ready, published: a.published + r.published }), { waiting: 0, ready: 0, published: 0 });
  return (
    <>
      <PageTitle title="PE questions" description="Pick a section, tick its waiting questions and publish them. Current-affairs questions are on their own page." />
      <dl className="mb-8 grid grid-cols-3 divide-x divide-border rounded-2xl border border-border bg-background py-4 text-center">
        {[{ l: "Waiting", v: total.waiting, c: "text-primary" }, { l: "Ready to publish", v: total.ready, c: "text-success" }, { l: "Published", v: total.published, c: "text-ink" }].map((s) => (
          <div key={s.l}><dd className={cn("text-xl font-semibold tabular-nums sm:text-2xl", s.c)}>{nf(s.v)}</dd><dt className="mt-0.5 text-xs text-muted-foreground">{s.l}</dt></div>
        ))}
      </dl>
      <ul className="space-y-3">
        {rows.map((s) => (
          <li key={s.id}>
            <Link href={`/editor/pe/list?section=${s.id}`} className="flex items-center gap-3 rounded-2xl border border-border bg-background px-5 py-4 transition-colors hover:bg-muted">
              <span className="min-w-0 flex-1">
                <span className="block text-[15px] font-medium text-ink">{s.name}</span>
                <span className="mt-0.5 block text-xs text-muted-foreground">
                  {nf(s.published)} published{s.flagged ? <> · <span className="text-warning">{nf(s.flagged)} flagged</span></> : null}
                </span>
              </span>
              {s.ready > 0
                ? <span className="shrink-0 rounded-full bg-success-soft px-3 py-1 text-xs font-semibold tabular-nums text-success">{nf(s.ready)} ready</span>
                : s.waiting === 0
                ? <span className="shrink-0 rounded-full bg-success-soft px-3 py-1 text-xs font-medium text-success">All done</span>
                : <span className="shrink-0 rounded-full bg-primary-soft px-3 py-1 text-xs font-semibold tabular-nums text-primary">{nf(s.waiting)} waiting</span>}
              <span aria-hidden className="text-muted-foreground">›</span>
            </Link>
          </li>
        ))}
      </ul>
      <p className="mt-6 text-sm text-muted-foreground"><Link href="/editor/current-affairs" className="font-medium text-primary hover:underline">Current affairs questions</Link></p>
    </>
  );
}
