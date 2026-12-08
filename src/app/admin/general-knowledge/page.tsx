import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { Badge } from "@/components/ui/badge";
import { Field, Input, Label, Textarea } from "@/components/ui/input";
import { requirePermission } from "@/lib/auth/dal";
import { GK_TOPICS, GK_TOPIC_LABELS } from "@/lib/gk";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";
import { gkBulkAction, gkEditAction, gkStatusAction } from "./actions";

export const metadata: Metadata = { title: "General knowledge" };

const STATUSES = [["draft", "Drafts"], ["verified", "Checked"], ["published", "Published"], ["rejected", "Rejected"]] as const;
const NEXT: Record<string, [string, string][]> = {
  draft: [["verify", "Mark as checked"], ["reject", "Reject"]],
  verified: [["publish", "Publish"], ["draft", "Back to draft"]],
  published: [["unpublish", "Take down"]],
  rejected: [["draft", "Back to draft"]],
};
type Row = { id: string; scope: string; topic: string; fact: string; explanation: string; source_title: string | null; source_url: string | null; ai_review: { note?: string; confidence?: string } | null };

export default async function GeneralKnowledgeAdminPage({ searchParams }: PageProps<"/admin/general-knowledge">) {
  await requirePermission("resources.manage", "/admin/general-knowledge");
  const sp = await searchParams;
  const status = (STATUSES.map((s) => s[0]) as string[]).includes(String(sp.status)) ? String(sp.status) : "draft";
  const topic = GK_TOPICS.some((t) => t[0] === sp.topic) ? String(sp.topic) : "";
  const db = await createClient();
  const [{ data: counts }, { data: rows }] = await Promise.all([
    db.from("gk_notes").select("status").limit(5000),
    (() => { let q = db.from("gk_notes").select("id, scope, topic, fact, explanation, source_title, source_url, ai_review").eq("status", status as "draft"); if (topic) q = q.eq("topic", topic); return q.order("topic").order("created_at").limit(100); })(),
  ]);
  const by: Record<string, number> = {};
  for (const r of counts ?? []) by[r.status] = (by[r.status] ?? 0) + 1;
  const list = (rows ?? []) as unknown as Row[];
  const total = by[status] ?? 0;
  let topicCount = total;
  if (topic) { const { count } = await db.from("gk_notes").select("id", { count: "exact", head: true }).eq("status", status as "draft").eq("topic", topic); topicCount = count ?? 0; }
  const href = (s: string, t: string) => `/admin/general-knowledge?status=${s}${t ? `&topic=${t}` : ""}`;
  return (
    <>
      <PageTitle title="General knowledge" description="Short notes for ME students. Each note is checked by a person before it is published. Students never see drafts." />
      <nav className="mb-3 flex flex-wrap gap-2" aria-label="Status">
        {STATUSES.map(([k, l]) => <Link key={k} href={href(k, topic)} className={cn("rounded-full border px-4 py-1.5 text-sm font-medium", status === k ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted")}>{l} ({by[k] ?? 0})</Link>)}
      </nav>
      <nav className="mb-6 flex flex-wrap gap-2" aria-label="Topic">
        <Link href={href(status, "")} className={cn("rounded-full border px-3 py-1 text-xs font-medium", !topic ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted")}>All topics</Link>
        {GK_TOPICS.map(([k, l]) => <Link key={k} href={href(status, k)} className={cn("rounded-full border px-3 py-1 text-xs font-medium", topic === k ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted")}>{l}</Link>)}
      </nav>
      {(status === "draft" || status === "verified") && topicCount > 0 ? (
        <section className="mb-6 max-w-2xl rounded-xl border border-border p-4">
          <p className="text-sm text-ink"><strong>{topicCount}</strong> {status === "draft" ? "drafts" : "checked notes"}{topic ? ` in ${GK_TOPIC_LABELS[topic]}` : ""}. {status === "draft" ? "After you have read them, mark all as checked." : "Publish them all so students can read them."}</p>
          <ActionForm action={gkBulkAction} submitLabel={status === "draft" ? `Mark all ${topicCount} as checked` : `Publish all ${topicCount}`} variant={status === "draft" ? "secondary" : "primary"} className="mt-3" confirm={status === "draft" ? `Mark ${topicCount} notes as checked?` : `Publish ${topicCount} notes to ME students?`}>
            <input type="hidden" name="op" value={status === "draft" ? "verify" : "publish"} /><input type="hidden" name="topic" value={topic} /><input type="hidden" name="expected" value={topicCount} />
          </ActionForm>
        </section>
      ) : null}
      {list.length === 0 ? <p className="text-sm text-muted-foreground">Nothing here.</p> : null}
      <ul className="space-y-3">
        {list.map((n) => (
          <li key={n.id} className="rounded-xl border border-border p-4">
            <div className="flex flex-wrap items-center gap-2">
              <Badge tone="solid">{n.scope}</Badge><Badge>{GK_TOPIC_LABELS[n.topic] ?? n.topic}</Badge>
              {n.ai_review?.confidence ? <Badge tone={n.ai_review.confidence === "high" ? "green" : "warning"}>{n.ai_review.confidence} confidence</Badge> : null}
            </div>
            <p className="mt-2 font-semibold text-ink">{n.fact}</p>
            <p className="mt-1 text-sm text-muted-foreground">{n.explanation}</p>
            <p className="mt-2 text-xs text-muted-foreground">
              Source: {n.source_url ? <a className="underline" href={n.source_url} target="_blank" rel="noopener noreferrer">{n.source_title ?? n.source_url}</a> : (n.source_title ?? "none")}
              {n.ai_review?.note ? ` · ${n.ai_review.note}` : ""}
            </p>
            <div className="mt-3 flex flex-wrap gap-2">
              {(NEXT[status] ?? []).map(([op, label]) => (
                <ActionForm key={op} action={gkStatusAction} submitLabel={label} variant={op === "reject" ? "danger" : "secondary"} className="space-y-0">
                  <input type="hidden" name="id" value={n.id} /><input type="hidden" name="op" value={op} />
                </ActionForm>
              ))}
            </div>
            <details className="mt-3">
              <summary className="cursor-pointer text-sm font-medium text-primary">Edit wording</summary>
              <ActionForm action={gkEditAction} submitLabel="Save wording" variant="secondary" className="mt-3">
                <input type="hidden" name="id" value={n.id} />
                <Field><Label htmlFor={`f-${n.id}`}>Fact</Label><Input id={`f-${n.id}`} name="fact" defaultValue={n.fact} className="h-10" /></Field>
                <Field><Label htmlFor={`e-${n.id}`}>Explanation</Label><Textarea id={`e-${n.id}`} name="explanation" defaultValue={n.explanation} rows={3} /></Field>
              </ActionForm>
            </details>
          </li>
        ))}
      </ul>
      {topicCount > list.length ? <p className="mt-4 text-sm text-muted-foreground">Showing the first {list.length} of {topicCount}. Choose a topic to see the rest.</p> : null}
    </>
  );
}
