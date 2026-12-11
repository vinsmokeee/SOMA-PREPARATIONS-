"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import { saveQuestionAction } from "@/app/admin/questions/actions";
import { can, getActionUser } from "@/lib/auth/dal";
import { autoVerifyAfterSave, type ReviewClient } from "@/lib/editor/auto-verify";
import { listPassages, loadPassage } from "@/lib/editor/passage-data";
import { loadEditorQuestion } from "@/lib/editor/edit-history";
import { joinPassage } from "@/lib/editor/passages";
import { createClient } from "@/lib/supabase/server";
import type { QuestionPayload } from "@/lib/validation/question";

const inputSchema = z.object({
  group: z.string().regex(/^[a-z0-9-]{3,60}$/),
  base: z.string().regex(/^\/(admin|editor\/[a-z]+)\/passages$/),
  mode: z.enum(["stay", "next", "publish"]),
  passage: z.string().max(20000),
  questions: z.array(z.object({
    id: z.uuid(),
    tail: z.string().max(20000),
    explanation: z.string().max(10000),
    options: z.array(z.object({ id: z.uuid().nullable(), body: z.string().max(2000), is_correct: z.boolean() })).max(8),
  })).min(1).max(30),
});

export type SavePassageResult = { ok: true; message: string; url: string | null } | { ok: false; message: string; issues?: string[] };

/**
 * Saves a whole passage in one go: the passage text goes into every question, each question keeps its own wording,
 * options and explanation. Every question of the passage is then checked as done (verified); the founder's
 * "publish" mode also publishes them. Returns where to go next.
 */
export async function savePassageAction(raw: unknown): Promise<SavePassageResult> {
  const parsed = inputSchema.safeParse(raw);
  if (!parsed.success) return { ok: false, message: "Invalid request." };
  const { group, base, mode, passage, questions } = parsed.data;
  const user = await getActionUser();
  if (!user) return { ok: false, message: "Your session has expired. Please sign in again." };
  if (mode === "publish" && !can(user, "questions.publish")) return { ok: false, message: "Only the founder can publish." };
  const db = await createClient();
  const current = await loadPassage(db, group);
  if (!current) return { ok: false, message: "This passage no longer exists." };
  const ids = new Set(current.questions.map((q) => q.id));
  if (questions.some((q) => !ids.has(q.id))) return { ok: false, message: "The passage changed while you were editing. Reload the page and try again." };
  const waiting = (await listPassages(db, true)).map((p) => p.passage_group);
  const at = waiting.indexOf(group);

  let saved = 0;
  const problems: string[] = [];
  for (const [i, q] of questions.entries()) {
    const cur = await loadEditorQuestion(db, q.id);
    if (!cur) continue;
    const have = new Set(cur.options.map((o) => o.id));
    const stem = joinPassage(passage, q.tail);
    const options = cur.question_type === "mcq" ? q.options.map((o) => ({ id: o.id && have.has(o.id) ? o.id : null, body: o.body, is_correct: o.is_correct })) : [];
    const same = stem === cur.stem && q.explanation.trim() === cur.explanation.trim()
      && JSON.stringify(options.map((o) => [o.id, o.body.trim(), o.is_correct])) === JSON.stringify(cur.options.map((o) => [o.id, o.body.trim(), o.is_correct]));
    if (same) continue;
    const res = await saveQuestionAction({ ...cur, stem, explanation: q.explanation, options } as unknown as QuestionPayload);
    if (!res.ok) { problems.push(`Question ${i + 1}: ${res.issues?.join(" ") || res.message}`); continue; }
    saved++;
  }
  if (problems.length) return { ok: false, message: "Some questions could not be saved:", issues: problems };

  // Everything on the page has now been looked at: send each question on, the same way a single save does.
  for (const q of questions) await autoVerifyAfterSave(db as unknown as ReviewClient, q.id);
  let published = 0;
  if (mode === "publish") {
    for (const q of questions) {
      const { error } = await db.rpc("review_question", { _id: q.id, _action: "publish", _comment: null });
      if (error) problems.push(error.message); else published++;
    }
  }
  revalidatePath("/admin/questions");
  revalidatePath("/editor", "layout");
  revalidatePath(`${base}/${group}`);
  const nextGroup = mode === "stay" ? null : ((at >= 0 ? waiting[at + 1] : waiting[0]) ?? null);
  const message = mode === "publish"
    ? `Saved and published ${published} question${published === 1 ? "" : "s"}.${problems.length ? ` ${problems.length} could not be published.` : ""}`
    : `Saved${saved ? ` (${saved} question${saved === 1 ? "" : "s"} changed)` : " (nothing was changed)"}. The passage is checked.`;
  return { ok: true, message, url: mode === "stay" ? null : nextGroup ? `${base}/${nextGroup}?done=1` : base };
}
