import "server-only";
import type { EditorQuestion } from "@/components/admin/question-editor";
import type { createClient } from "@/lib/supabase/server";

type Db = Awaited<ReturnType<typeof createClient>>;
const KEEP = 30;

/** The question as the editor form holds it (also what an undo puts back). */
export async function loadEditorQuestion(db: Db, id: string): Promise<EditorQuestion | null> {
  const [{ data: q }, { data: options }, { data: rubric }, { data: refs }] = await Promise.all([
    db.from("questions").select("*").eq("id", id).maybeSingle(),
    db.from("question_options").select("id, body, is_correct, position").eq("question_id", id).order("position"),
    db.from("rubric_criteria").select("id, label, description, max_marks, position").eq("question_id", id).order("position"),
    db.from("question_references").select("citation, url").eq("question_id", id),
  ]);
  if (!q) return null;
  return {
    id: q.id, stage: q.stage, question_type: q.question_type, stem: q.stem, explanation: q.explanation ?? "", model_answer: q.model_answer ?? "",
    word_limit: q.word_limit?.toString() ?? "", subject_id: q.subject_id ?? "", topic_id: q.topic_id ?? "", paper_id: q.paper_id ?? "",
    category_id: q.category_id ?? "", specialisation_id: q.specialisation_id ?? "", subject_group_id: q.subject_group_id ?? "",
    source_year: q.source_year?.toString() ?? "", source_page: q.source_page?.toString() ?? "", difficulty: q.difficulty,
    marks: String(Number(q.marks)), estimated_seconds: q.estimated_seconds?.toString() ?? "", is_free_sample: q.is_free_sample,
    options: (options ?? []).map((o) => ({ id: o.id, body: o.body, is_correct: o.is_correct })),
    rubric: (rubric ?? []).map((r) => ({ id: r.id, label: r.label, description: r.description, max_marks: String(Number(r.max_marks)) })),
    references: (refs ?? []).map((r) => ({ citation: r.citation, url: r.url ?? "" })),
    key_points: ((q.key_points ?? []) as { point: string; marks: number | null }[]).map((k) => ({ point: k.point, marks: k.marks === null ? "" : String(k.marks) })),
    alternative_answers: q.alternative_answers ?? "",
  };
}

/** Keeps the question as it is right now, just before a save changes it. Never stops a save if it fails. */
export async function snapshotBeforeSave(db: Db, id: string, editorId: string | null): Promise<void> {
  try {
    const snap = await loadEditorQuestion(db, id);
    if (!snap || !editorId) return;
    const { data: last } = await db.from("question_edit_history").select("snapshot").eq("question_id", id).order("created_at", { ascending: false }).limit(1).maybeSingle();
    if (last && JSON.stringify(last.snapshot) === JSON.stringify(snap)) return;
    await db.from("question_edit_history").insert({ question_id: id, editor_id: editorId, snapshot: snap });
    const { data: old } = await db.from("question_edit_history").select("id").eq("question_id", id).order("created_at", { ascending: false }).range(KEEP, KEEP + 50);
    if (old?.length) await db.from("question_edit_history").delete().in("id", old.map((r) => r.id));
  } catch (e) {
    console.error("edit history snapshot failed", e);
  }
}
