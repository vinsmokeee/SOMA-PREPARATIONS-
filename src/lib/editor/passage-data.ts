import "server-only";
import type { createClient } from "@/lib/supabase/server";
import { splitPassage } from "@/lib/editor/passages";

type Db = Awaited<ReturnType<typeof createClient>>;

export type PassageListRow = { passage_group: string; total: number; waiting: number; is_dzongkha: boolean; sample: string };

export async function listPassages(db: Db, waitingOnly = true): Promise<PassageListRow[]> {
  const { data } = await db.rpc("passage_list", { _waiting_only: waitingOnly });
  return (data ?? []) as PassageListRow[];
}

/** First readable lines of a passage for the list (the longest of its first blocks, not the "Read the passage" line). */
export function passageSnippet(sample: string): string {
  const first = sample.split(/\n{2,}/).slice(0, 4);
  const best = first.reduce((a, b) => (b.length > a.length ? b : a), "");
  return best.replace(/\s+/g, " ").slice(0, 140);
}

export type PassageQuestion = {
  id: string; status: string; tail: string; explanation: string; question_type: string;
  options: { id: string; body: string; is_correct: boolean }[];
};
export type PassageData = { group: string; passage: string; questions: PassageQuestion[]; version: string };

export async function loadPassage(db: Db, group: string): Promise<PassageData | null> {
  const { data: rows } = await db.from("questions")
    .select("id, stem, explanation, status, question_type, passage_position, updated_at")
    .eq("passage_group", group).not("status", "in", "(rejected,archived)")
    .order("passage_position", { ascending: true, nullsFirst: false }).order("created_at").order("id");
  if (!rows?.length) return null;
  const { data: opts } = await db.from("question_options").select("id, question_id, body, is_correct, position").in("question_id", rows.map((r) => r.id)).order("position");
  const { passage, tails } = splitPassage(rows.map((r) => r.stem));
  return {
    group, passage,
    version: rows.map((r) => r.updated_at).join("|"),
    questions: rows.map((r, i) => ({
      id: r.id, status: r.status, tail: tails[i], explanation: r.explanation ?? "", question_type: r.question_type,
      options: (opts ?? []).filter((o) => o.question_id === r.id).map((o) => ({ id: o.id, body: o.body, is_correct: o.is_correct })),
    })),
  };
}
