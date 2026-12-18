/**
 * Desk editors (founder, 8 Dec 2026): "edit and save, and the question should go straight to my list, ready to publish".
 * After an editor saves a question it is sent for review (if it was a draft / AI-written / sent back) and verified, so it
 * waits in the founder's Verified list. Verification still needs the usual completeness (a correct option and an
 * explanation, or a model answer); if something is missing the edit stays saved and the editor is told what to add.
 * Questions already Verified or Published keep their status (an editor's edit of a live question is live at once).
 */
export type ReviewClient = {
  from: (table: "questions") => { select: (cols: string) => { eq: (c: string, v: string) => { maybeSingle: () => PromiseLike<{ data: { status: string; flagged: boolean } | null }> } } };
  rpc: (fn: "review_question" | "set_question_flag", args: Record<string, unknown>) => PromiseLike<{ error: { message: string } | null }>;
};

export type AutoVerifyOutcome = { state: "verified" | "unchanged" | "incomplete"; message: string };

const MESSAGES: [string, string][] = [
  ["MCQ_NEEDS_TWO_OPTIONS_ONE_CORRECT", "it needs at least two options and exactly one correct answer"],
  ["EXPLANATION_REQUIRED", "add an explanation"],
  ["MODEL_ANSWER_REQUIRED", "add a model answer"],
  ["SUBJECT_REQUIRED", "choose a subject"],
];

export async function autoVerifyAfterSave(db: ReviewClient, id: string): Promise<AutoVerifyOutcome> {
  const { data: q } = await db.from("questions").select("status, flagged").eq("id", id).maybeSingle();
  if (!q) return { state: "unchanged", message: "Question saved." };
  // Whoever edits and saves a flagged question has checked it, so the flag goes whatever the status is (founder, 18 Dec 2026:
  // edited PE questions kept coming back in the Flagged list because only draft questions lost the flag).
  const unflag = async () => { if (q.flagged) await db.rpc("set_question_flag", { _id: id, _flagged: false, _note: null }); };
  if (q.status === "verified") { await unflag(); return { state: "unchanged", message: "Saved. It is already verified and waiting for the founder to publish." }; }
  if (q.status === "published") { await unflag(); return { state: "unchanged", message: "Saved. This question is already published, so the change is live." }; }
  if (!["draft", "ai_generated", "revision_requested", "awaiting_review"].includes(q.status)) return { state: "unchanged", message: "Question saved." };

  const comment = "Edited and saved by the editor";
  if (q.status !== "awaiting_review") {
    const s = await db.rpc("review_question", { _id: id, _action: "submit", _comment: comment });
    if (s.error) return { state: "unchanged", message: "Question saved." };
  }
  const v = await db.rpc("review_question", { _id: id, _action: "verify", _comment: comment });
  if (v.error) {
    const why = MESSAGES.find(([k]) => v.error!.message.includes(k))?.[1];
    return { state: "incomplete", message: why ? `Saved, but not ready for the founder yet: ${why}.` : "Saved, but it could not be verified yet. Please check it and tap Verify." };
  }
  await unflag();
  return { state: "verified", message: "Saved and verified. It is now waiting for the founder to publish." };
}
