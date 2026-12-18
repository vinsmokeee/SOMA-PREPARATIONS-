"use server";

import { revalidatePath } from "next/cache";
import { redirect } from "next/navigation";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission, AuthorizationError, can, getActionUser } from "@/lib/auth/dal";
import { autoVerifyAfterSave, type ReviewClient } from "@/lib/editor/auto-verify";
import { getMyDesks } from "@/lib/editor/desks";
import { loadEditorQuestion, snapshotBeforeSave } from "@/lib/editor/edit-history";
import { passageNote as passagePublishNote, publishPassageMates } from "@/lib/editor/passage-publish";
import { syncPassage } from "@/lib/editor/passage-sync";
import { nextTarget, queueSchema, type NextTarget } from "@/lib/editor/next-question";
import { createClient } from "@/lib/supabase/server";
import { questionPayloadSchema, REVIEW_ACTIONS, type QuestionPayload } from "@/lib/validation/question";

export type SaveQuestionResult = { ok: true; id: string; message?: string; next?: NextTarget } | { ok: false; message: string; issues?: string[] };

const DB_MESSAGES: [string, string][] = [
  ["questions_content_hash_uniq", "A question with exactly the same wording already exists."],
  ["Only reviewers may", "Only reviewers can change the content of a verified or published question."],
  ["QUESTION_NOT_FOUND", "This question no longer exists."],
];

export async function saveQuestionAction(payload: QuestionPayload, queue?: unknown, opts?: { publish?: boolean }): Promise<SaveQuestionResult> {
  try {
    await assertPermission("questions.create");
  } catch (e) {
    // Reviewers without questions.create may still edit content; so may desk editors (only their desk: RLS).
    const user = await getActionUser();
    const deskEditor = !!user && !!payload?.id && (await getMyDesks()).length > 0; // editors only edit existing questions
    if (!can(user, "questions.review") && !deskEditor) return { ok: false, message: e instanceof AuthorizationError ? e.message : "Not allowed." };
  }
  const parsed = questionPayloadSchema.safeParse(payload);
  if (!parsed.success) return { ok: false, message: "Please correct the following:", issues: [...new Set(parsed.error.issues.map((i) => i.message))] };
  const { id, options, rubric, references, key_points, alternative_answers, specialisation_id, subject_group_id, source_year, source_page, ...q } = parsed.data;
  const supabase = await createClient();
  // Every PE multiple-choice question has exactly 4 options, as in the real paper (current-affairs true/false items excepted).
  if (q.stage === "PE" && q.question_type === "mcq" && options.length !== 4) {
    let isCa = false;
    if (id) { const { data: o } = await supabase.from("questions").select("origin").eq("id", id).maybeSingle(); isCa = o?.origin === "current_affairs"; }
    if (!isCa) return { ok: false, message: "Please correct the following:", issues: ["A PE multiple-choice question has exactly 4 options, as in the real paper."] };
  }
  // The question that comes next in the list this one was opened from, looked up before saving (the saved question
  // may leave the list once it is verified).
  const parsedQueue = queueSchema.safeParse(queue);
  const next = id && parsedQueue.success ? await nextTarget(parsedQueue.data, id) : undefined;
  if (q.paper_id) {
    const { data: paper } = await supabase.from("exam_papers").select("bank_scope").eq("id", q.paper_id).maybeSingle();
    if (paper?.bank_scope === "specialisation" && !specialisation_id) return { ok: false, message: "Questions for this paper belong to one specialisation. Choose the specialisation." };
    if (paper?.bank_scope === "subject_group" && !specialisation_id && !subject_group_id) return { ok: false, message: "Questions for this paper need a Paper II group or a specialisation." };
  }
  // Passage questions: remember the stem as it was, to copy a changed passage to the other questions of the passage.
  let before: { stem: string; passage_group: string | null } | null = null;
  if (id) {
    const { data: b } = await supabase.from("questions").select("stem, passage_group").eq("id", id).maybeSingle();
    before = b;
    const actor0 = await getActionUser();
    await snapshotBeforeSave(supabase, id, actor0?.id ?? null);
  }
  const { data, error } = await supabase.rpc("save_question", {
    _id: id,
    _q: { ...q, word_limit: q.word_limit ?? "", estimated_seconds: q.estimated_seconds ?? "" },
    _options: q.question_type === "mcq" ? options : [],
    _rubric: q.question_type === "mcq" ? [] : rubric,
    _refs: references.filter((r) => r.citation),
  });
  if (error) {
    console.error("save_question failed", error.code, error.message);
    const known = DB_MESSAGES.find(([k]) => error.message.includes(k));
    return { ok: false, message: known?.[1] ?? "The question could not be saved." };
  }
  const { error: cErr } = await supabase.from("questions")
    .update({ specialisation_id, subject_group_id, source_year, source_page }).eq("id", data as string);
  if (cErr) {
    console.error("question classification failed", cErr.code, cErr.message);
    return { ok: false, message: "The question was saved, but its classification could not be saved." };
  }
  if (q.question_type !== "mcq") {
    const { error: gErr } = await supabase.rpc("save_question_guide", { _id: data as string, _key_points: key_points.filter((k) => k.point), _alternatives: alternative_answers });
    if (gErr) {
      console.error("save_question_guide failed", gErr.code, gErr.message);
      const known = DB_MESSAGES.find(([k]) => gErr.message.includes(k));
      return { ok: false, message: known?.[1] ?? "The question was saved, but its answer guide could not be saved." };
    }
  }
  // A desk editor (not founder or reviewer staff) who edits an existing question sends it straight to the founder's Verified list.
  // Founder, 10 Dec 2026: whoever edits and saves an existing question (an editor or the founder) has checked it, so it
  // goes straight to the founder's "ready to publish" list and nobody has to open it again.
  let message: string | undefined;
  let passageNote = "";
  if (before?.passage_group && before.stem !== q.stem) {
    const { data: sibs } = await supabase.from("questions").select("id, stem").eq("passage_group", before.passage_group).neq("id", data as string).limit(20);
    let changed = 0;
    for (const sib of sibs ?? []) {
      const stem = syncPassage(before.stem, q.stem, sib.stem);
      if (!stem) continue;
      const { data: done } = await supabase.from("questions").update({ stem }).eq("id", sib.id).select("id");
      if (done?.length) changed++;
    }
    if (changed) passageNote = ` The passage was also updated in ${changed} other question${changed === 1 ? "" : "s"} of this passage.`;
  }
  if (payload.id) {
    const actor = await getActionUser();
    if (actor) message = (await autoVerifyAfterSave(supabase as unknown as ReviewClient, data as string)).message;
    // Founder's one-tap "Save and publish" (12 Dec 2026).
    if (actor && opts?.publish && can(actor, "questions.publish")) {
      const { data: st } = await supabase.from("questions").select("status").eq("id", data as string).maybeSingle();
      if (st?.status === "verified") {
        const { error: pErr } = await supabase.rpc("review_question", { _id: data as string, _action: "publish", _comment: null });
        message = pErr ? `${message ?? "Saved."} It could not be published: ${REVIEW_MESSAGES[Object.keys(REVIEW_MESSAGES).find((k) => pErr.message.includes(k)) ?? ""] ?? "check it and publish from the Review box."}` : `Saved and published.${passagePublishNote(await publishPassageMates(supabase, data as string))}`;
      } else if (st?.status === "published") message = "Saved. It is published.";
    }
  }
  revalidatePath("/admin/questions");
  revalidatePath("/editor", "layout");
  return { ok: true, id: data as string, message: passageNote ? `${message ?? "Saved."}${passageNote}` : message, next };
}

/** Undo: puts an earlier saved version of a question back (the version it replaces is kept too, so an undo can be undone). */
export async function restoreVersionAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const parsed = z.object({ history_id: z.coerce.number().int().positive() }).safeParse({ history_id: formData.get("history_id") });
  if (!parsed.success) return { status: "error", message: "Invalid request." };
  const supabase = await createClient();
  const { data: h } = await supabase.from("question_edit_history").select("question_id, snapshot").eq("id", parsed.data.history_id).maybeSingle();
  if (!h) return { status: "error", message: "That earlier version is no longer available." };
  const snap = h.snapshot as NonNullable<Awaited<ReturnType<typeof loadEditorQuestion>>>;
  // Options and criteria that were deleted since get new ids; the rest keep theirs (students' saved choices point at them).
  const cur = await loadEditorQuestion(supabase, h.question_id);
  if (!cur) return { status: "error", message: "This question no longer exists." };
  const optIds = new Set(cur.options.map((o) => o.id));
  const rubIds = new Set(cur.rubric.map((r) => r.id));
  const payload = {
    ...snap,
    id: h.question_id,
    options: snap.options.map((o) => ({ ...o, id: o.id && optIds.has(o.id) ? o.id : null })),
    rubric: snap.rubric.map((r) => ({ ...r, id: r.id && rubIds.has(r.id) ? r.id : null })),
  } as unknown as QuestionPayload;
  const res = await saveQuestionAction(payload);
  if (!res.ok) return { status: "error", message: res.issues?.length ? res.issues.join(" ") : res.message };
  revalidatePath(`/admin/questions/${h.question_id}`);
  return { status: "success", message: "Earlier version put back." };
}

const REVIEW_MESSAGES: Record<string, string> = {
  INVALID_TRANSITION: "That action is not possible from the question's current status.",
  COMMENT_REQUIRED: "Please add a comment explaining what needs to change.",
  MCQ_NEEDS_TWO_OPTIONS_ONE_CORRECT: "A multiple-choice question needs at least two options and exactly one correct answer.",
  EXPLANATION_REQUIRED: "Add an explanation before verifying.",
  MODEL_ANSWER_REQUIRED: "Add a model answer before verifying.",
  SUBJECT_REQUIRED: "Choose a subject before verifying.",
  "a subject-paper question needs its specialisation": "Choose the specialisation (subject) before publishing a Paper III question.",
  "a group-paper question needs its subject group": "Choose the Paper II subject group before publishing.",
  "an ME question needs marks above 0": "Give the question marks above 0 before publishing.",
  "an ME multiple-choice question has exactly 4 options": "An ME multiple-choice question must have exactly 4 options before publishing.",
  "an ME question needs its paper": "Choose the ME paper before publishing.",
  "the specialisation is not in that subject group": "The specialisation and the Paper II subject group do not match.",
  QUESTION_IN_PUBLISHED_EXAM: "This question is in a published examination. Unpublish the examination first.",
  "Missing permission": "You do not have permission for this action.",
};

export async function reviewQuestionAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const parsed = z
    .object({ id: z.uuid(), action: z.enum(REVIEW_ACTIONS), comment: z.string().trim().max(2000).optional() })
    .safeParse({ id: formData.get("id"), action: formData.get("action"), comment: formData.get("comment") ?? undefined });
  if (!parsed.success) return { status: "error", message: "Invalid request." };
  const user = await getActionUser();
  if (!user || !(can(user, "questions.create") || can(user, "questions.review") || can(user, "questions.publish") || (await getMyDesks()).length > 0)) {
    return { status: "error", message: "You do not have permission for this action." };
  }
  const supabase = await createClient();
  const { error } = await supabase.rpc("review_question", { _id: parsed.data.id, _action: parsed.data.action, _comment: parsed.data.comment ?? null });
  if (error) {
    const key = Object.keys(REVIEW_MESSAGES).find((k) => error.message.includes(k));
    return { status: "error", message: key ? REVIEW_MESSAGES[key] : "The status could not be changed." };
  }
  revalidatePath("/admin/questions");
  revalidatePath(`/admin/questions/${parsed.data.id}`);
  revalidatePath("/editor", "layout");
  // A passage goes live as a whole.
  let note = "";
  if (parsed.data.action === "publish") note = passagePublishNote(await publishPassageMates(supabase, parsed.data.id));
  // Approving, publishing or rejecting from a list: go straight to the next question of that list.
  if (["verify", "publish", "reject"].includes(parsed.data.action)) {
    const raw = formData.get("queue");
    const queue = typeof raw === "string" ? queueSchema.safeParse(safeJson(raw)) : null;
    if (queue?.success) {
      const next = await nextTarget(queue.data, parsed.data.id);
      redirect(next.url ?? next.listUrl);
    }
  }
  return { status: "success", message: `Status updated.${note}` };
}

function safeJson(s: string): unknown {
  try { return JSON.parse(s); } catch { return null; }
}

export type SimilarQuestion = { id: string; stem: string; status: string; similarity: number };

export async function findSimilarAction(stem: string, excludeId: string | null): Promise<SimilarQuestion[]> {
  if (typeof stem !== "string" || stem.trim().length < 15) return [];
  const supabase = await createClient();
  const { data } = await supabase.rpc("find_similar_questions", { _stem: stem.slice(0, 2000), _exclude: excludeId });
  return (data ?? []) as SimilarQuestion[];
}

export type ImportRowResult = { row: number; ok: boolean; message: string; id?: string };

/** Imports already-validated CSV rows as drafts (max 50 per call). */
export async function importQuestionsAction(rows: { row: number; payload: QuestionPayload }[]): Promise<ImportRowResult[]> {
  const user = await getActionUser();
  if (!can(user, "questions.create")) return rows.map((r) => ({ row: r.row, ok: false, message: "Not allowed." }));
  const out: ImportRowResult[] = [];
  for (const { row, payload } of rows.slice(0, 50)) {
    const res = await saveQuestionAction(payload);
    out.push(res.ok ? { row, ok: true, message: "Imported as draft", id: res.id } : { row, ok: false, message: res.issues?.join("; ") || res.message });
  }
  return out;
}

const bulkSchema = z.object({ ids: z.array(z.uuid()).min(1).max(200), action: z.enum([...REVIEW_ACTIONS, "approve"]) });

/** "approve" = take the question through every step it still needs (submit, verify, publish). */
const STEPS_TO_PUBLISH: Record<string, string[]> = {
  draft: ["submit", "verify", "publish"], ai_generated: ["submit", "verify", "publish"], revision_requested: ["submit", "verify", "publish"],
  rejected: ["submit", "verify", "publish"], awaiting_review: ["verify", "publish"], verified: ["publish"],
};

/** Applies a review action to many questions; each is checked individually. */
export async function bulkReviewAction(input: z.input<typeof bulkSchema>): Promise<{ done: number; failed: { id: string; message: string }[] }> {
  const parsed = bulkSchema.safeParse(input);
  if (!parsed.success) return { done: 0, failed: [] };
  if (["request_revision", "reject"].includes(parsed.data.action)) return { done: 0, failed: parsed.data.ids.map((id) => ({ id, message: "This action needs a comment; use it on individual questions." })) };
  const supabase = await createClient();
  let done = 0;
  const failed: { id: string; message: string }[] = [];
  for (const id of parsed.data.ids) {
    let error: { message: string } | null = null;
    if (parsed.data.action === "approve") {
      const { data: cur } = await supabase.from("questions").select("status").eq("id", id).maybeSingle();
      const steps = STEPS_TO_PUBLISH[cur?.status ?? ""] ?? [];
      if (!steps.length) error = { message: "NOT_ALLOWED" };
      for (const step of steps) {
        const r = await supabase.rpc("review_question", { _id: id, _action: step, _comment: null });
        if (r.error) { error = r.error; break; }
      }
    } else {
      error = (await supabase.rpc("review_question", { _id: id, _action: parsed.data.action, _comment: null })).error;
    }
    if (error) {
      const key = Object.keys(REVIEW_MESSAGES).find((k) => error.message.includes(k));
      const expired = error.message === "NOT_ALLOWED"; // the question could not even be read: usually the sign-in has expired
      failed.push({ id, message: key ? REVIEW_MESSAGES[key] : expired ? "Could not be opened. Please refresh the page (you may need to sign in again) and try again." : `Could not be changed (${error.message.slice(0, 80)}).` });
    } else {
      done++;
      if (parsed.data.action === "publish" || parsed.data.action === "approve") await publishPassageMates(supabase, id);
    }
  }
  revalidatePath("/admin/questions");
  return { done, failed };
}

/** Publishes every Verified question that matches the Question bank filters (founder, 12 Dec 2026: fewer clicks). Up to 1,000 at a time. */
export async function publishVerifiedFilteredAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const user = await getActionUser();
  if (!can(user, "questions.publish")) return { status: "error", message: "Only the founder can publish." };
  const f = (k: string) => { const v = formData.get(k); return typeof v === "string" ? v : ""; };
  const supabase = await createClient();
  let query = supabase.from("questions").select("id").eq("status", "verified").order("updated_at", { ascending: false }).limit(1000);
  if (["PE", "ME"].includes(f("stage"))) query = query.eq("stage", f("stage"));
  if (/^[a-z_]{2,30}$/.test(f("type"))) query = query.eq("question_type", f("type"));
  if (["foundation", "standard", "advanced"].includes(f("difficulty"))) query = query.eq("difficulty", f("difficulty"));
  if (["original", "ai_generated", "historical_official", "current_affairs"].includes(f("origin"))) query = query.eq("origin", f("origin"));
  if (/^[0-9a-f-]{36}$/.test(f("subject"))) query = query.eq("subject_id", f("subject"));
  const text = f("q").trim().slice(0, 100);
  if (text) query = query.ilike("stem", `%${text.replace(/[%_\\]/g, (m) => `\\${m}`)}%`);
  const { data } = await query;
  const r = await bulkReviewAction({ ids: (data ?? []).map((x) => x.id as string), action: "publish" });
  revalidatePath("/admin/questions");
  return { status: r.failed.length ? "error" : "success", message: `${r.done} published${r.failed.length ? `, ${r.failed.length} could not be published (${r.failed[0].message})` : ""}.` };
}

/** Past-paper questions whose answers Claude checked with high confidence, still awaiting review. */
async function checkedPastPaperIds(supabase: Awaited<ReturnType<typeof createClient>>): Promise<string[]> {
  // Dzongkha answers always need a Dzongkha speaker, so they are never part of this one-tap publish.
  const { data: dz } = await supabase.from("subjects").select("id").eq("slug", "dzongkha-communication").maybeSingle();
  let query = supabase.from("questions").select("id").eq("origin", "historical_official").eq("status", "awaiting_review");
  if (dz?.id) query = query.neq("subject_id", dz.id);
  const { data: qs } = await query;
  const ids = (qs ?? []).map((q) => q.id as string);
  if (!ids.length) return [];
  const { data: notes } = await supabase.from("content_reviews").select("entity_id").eq("entity_type", "question").eq("action", "comment")
    .like("comment", "%Answer confidence: high.%").in("entity_id", ids);
  return [...new Set((notes ?? []).map((n) => n.entity_id as string))];
}

export async function countCheckedPastPapers(): Promise<number> {
  const supabase = await createClient();
  return (await checkedPastPaperIds(supabase)).length;
}

/** One tap for the founder: verify and publish the past-paper questions Claude checked with high confidence. */
export async function publishCheckedPastPapersAction(): Promise<ActionState> {
  try { await assertPermission("questions.publish"); } catch { return { status: "error", message: "Only users who can publish questions can do this." }; }
  const supabase = await createClient();
  const ids = await checkedPastPaperIds(supabase);
  let done = 0;
  for (const id of ids) {
    const v = await supabase.rpc("review_question", { _id: id, _action: "verify", _comment: "Answer checked by Claude (high confidence); approved by the founder." });
    if (v.error) continue;
    const p = await supabase.rpc("review_question", { _id: id, _action: "publish", _comment: null });
    if (!p.error) done++;
  }
  revalidatePath("/admin/questions");
  return { status: done ? "success" : "error", message: done ? `${done} past-paper questions are now published for students.` : "Nothing was published. Please try again." };
}

const removeSchema = z.object({ ids: z.array(z.uuid()).min(1).max(200) });

/**
 * "Remove" on the current-affairs list (founder, 17 Dec 2026: "remove those unnecessary"): unpublished questions are
 * rejected, published ones archived. Nothing is deleted; students' answers stay. Each question is checked by review_question.
 */
export async function bulkRemoveAction(input: z.input<typeof removeSchema>): Promise<{ done: number; failed: { id: string; message: string }[] }> {
  const user = await getActionUser();
  const parsed = removeSchema.safeParse(input);
  if (!parsed.success || !can(user, "questions.publish")) return { done: 0, failed: (input.ids ?? []).map((id) => ({ id, message: "Not allowed." })) };
  const supabase = await createClient();
  let done = 0;
  const failed: { id: string; message: string }[] = [];
  for (const id of parsed.data.ids) {
    const { data: cur } = await supabase.from("questions").select("status").eq("id", id).maybeSingle();
    const action = cur?.status === "published" ? "archive" : "reject";
    const { error } = await supabase.rpc("review_question", { _id: id, _action: action, _comment: "Removed from the current-affairs list." });
    if (error) failed.push({ id, message: `Could not be removed (${error.message.slice(0, 80)}).` });
    else done++;
  }
  revalidatePath("/editor/current-affairs");
  revalidatePath("/editor/pe");
  revalidatePath("/admin/questions");
  return { done, failed };
}
