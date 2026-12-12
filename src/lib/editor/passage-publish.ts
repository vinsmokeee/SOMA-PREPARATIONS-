import "server-only";
import type { createClient } from "@/lib/supabase/server";

type Db = Awaited<ReturnType<typeof createClient>>;

/**
 * A PE reading passage must go live with all its questions (founder, 12 Dec 2026: "questions go as per format even when I
 * publish individually"). After one question of a passage is published, the others that are already checked (Verified)
 * are published too; questions that still need a check are counted so the person is told.
 */
export async function publishPassageMates(db: Db, id: string): Promise<{ published: number; notReady: number }> {
  const { data: q } = await db.from("questions").select("passage_group, stage").eq("id", id).maybeSingle();
  if (!q?.passage_group || q.stage !== "PE") return { published: 0, notReady: 0 };
  const { data: mates } = await db.from("questions").select("id, status").eq("passage_group", q.passage_group).neq("id", id).not("status", "in", "(rejected,archived)");
  let published = 0, notReady = 0;
  for (const m of mates ?? []) {
    if (m.status === "published") continue;
    if (m.status !== "verified") { notReady++; continue; }
    const { error } = await db.rpc("review_question", { _id: m.id, _action: "publish", _comment: null });
    if (error) notReady++; else published++;
  }
  return { published, notReady };
}

export function passageNote({ published, notReady }: { published: number; notReady: number }): string {
  const a = published ? ` ${published} other question${published === 1 ? "" : "s"} of the same passage ${published === 1 ? "was" : "were"} published too.` : "";
  const b = notReady ? ` ${notReady} question${notReady === 1 ? "" : "s"} of this passage still need${notReady === 1 ? "s" : ""} checking, so the passage will show fewer questions until ${notReady === 1 ? "it is" : "they are"} checked and published.` : "";
  return a + b;
}
