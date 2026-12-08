import type { Metadata } from "next";
import { GkAdminView, GK_STATUSES, type GkAdminRow } from "@/components/admin/gk-admin-view";
import { requirePermission } from "@/lib/auth/dal";
import { GK_TOPICS } from "@/lib/gk";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "General knowledge" };

export default async function GeneralKnowledgeAdminPage({ searchParams }: PageProps<"/admin/general-knowledge">) {
  await requirePermission("resources.manage", "/admin/general-knowledge");
  const sp = await searchParams;
  const status = (GK_STATUSES.map((s) => s[0]) as string[]).includes(String(sp.status)) ? String(sp.status) : "draft";
  const topic = GK_TOPICS.some((t) => t[0] === sp.topic) ? String(sp.topic) : "";
  const db = await createClient();
  const [{ data: counts }, { data: rows }] = await Promise.all([
    db.from("gk_notes").select("status").limit(5000),
    (() => { let q = db.from("gk_notes").select("id, scope, topic, fact, explanation, source_title, source_url, ai_review").eq("status", status as "draft"); if (topic) q = q.eq("topic", topic); return q.order("topic").order("created_at").limit(100); })(),
  ]);
  const by: Record<string, number> = {};
  for (const r of counts ?? []) by[r.status] = (by[r.status] ?? 0) + 1;
  let topicCount = by[status] ?? 0;
  if (topic) { const { count } = await db.from("gk_notes").select("id", { count: "exact", head: true }).eq("status", status as "draft").eq("topic", topic); topicCount = count ?? 0; }
  return <GkAdminView status={status} topic={topic} by={by} list={(rows ?? []) as unknown as GkAdminRow[]} topicCount={topicCount} />;
}
