import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";
import { runEvaluation, runTranscription } from "@/lib/written/runner";

/**
 * The AI queue worker, run by the database scheduler every minute while there is waiting work.
 * 1. Puts work stuck for more than 10 minutes back in the queue (or fails it after 3 tries, refunded).
 * 2. Starts the work that is due. Each item is claimed in the database first, so the limits (pause,
 *    per-student daily limit, daily budget, concurrency) hold and nothing runs twice.
 */
export async function runAiWorker(limit = 6): Promise<{ recovered: unknown; started: number }> {
  const db = createAdminClient();
  const { data: recovered } = await db.rpc("ai_recover_stale");
  const { data: due } = await db.rpc("ai_due_work", { _limit: limit });
  const items = ((due ?? []) as { kind: "evaluation" | "transcription"; id: string }[]).slice(0, limit);
  await Promise.all(items.map((w) => (w.kind === "evaluation" ? runEvaluation(w.id) : runTranscription(w.id)).catch((e) => {
    console.error("ai worker item failed", w.kind, w.id, e instanceof Error ? e.message : e);
  })));
  return { recovered, started: items.length };
}
