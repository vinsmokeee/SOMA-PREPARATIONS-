import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { ChevronLeft } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { QuestionEditor, type EditorQuestion } from "@/components/admin/question-editor";
import { Badge } from "@/components/ui/badge";
import { Textarea } from "@/components/ui/input";
import { can, requireUser } from "@/lib/auth/dal";
import { loadQuestionLookups, STATUS_LABELS, STATUS_TONES } from "@/lib/admin/question-lookups";
import { deskNameOf, getDesks, getMyDesks, isDesk, isTab } from "@/lib/editor/desks";
import { Alert } from "@/components/ui/alert";
import { createClient } from "@/lib/supabase/server";
import { formatDate } from "@/lib/utils";
import { EditHistory } from "@/components/admin/edit-history";
import { parseMarkCheck } from "@/lib/admin/mark-check";
import { reviewQuestionAction } from "@/app/admin/questions/actions";
import { setFlagAction } from "../../../actions";

export const metadata: Metadata = { title: "Review question" };

type Act = { action: string; label: string; variant: "primary" | "secondary" | "danger"; needsComment?: boolean; publish?: boolean };
const ACTIONS: Record<string, Act[]> = {
  draft: [{ action: "submit", label: "Send for review", variant: "secondary" }, { action: "reject", label: "Reject", variant: "danger", needsComment: true }],
  ai_generated: [{ action: "submit", label: "Send for review", variant: "secondary" }, { action: "reject", label: "Reject", variant: "danger", needsComment: true }],
  revision_requested: [{ action: "submit", label: "Send for review", variant: "secondary" }, { action: "reject", label: "Reject", variant: "danger", needsComment: true }],
  rejected: [{ action: "submit", label: "Send for review again", variant: "secondary" }],
  awaiting_review: [
    { action: "verify", label: "Verify (it is correct)", variant: "primary" },
    { action: "request_revision", label: "Needs changes", variant: "secondary", needsComment: true },
    { action: "reject", label: "Reject", variant: "danger", needsComment: true },
  ],
  verified: [{ action: "publish", label: "Publish for students", variant: "primary", publish: true }, { action: "request_revision", label: "Needs changes", variant: "secondary", needsComment: true }],
  published: [{ action: "unpublish", label: "Unpublish", variant: "secondary", publish: true }],
  archived: [],
};

export default async function EditorQuestionPage({ params, searchParams }: PageProps<"/editor/[desk]/q/[id]">) {
  const { desk, id } = await params;
  const user = await requireUser(`/editor/${desk}/q/${id}`);
  if (!(await isDesk(desk)) || !/^[0-9a-f-]{36}$/i.test(id) || !(await getMyDesks()).includes(desk)) notFound();
  const sp = await searchParams;
  const back = `/editor/${desk}${typeof sp.tab === "string" ? `?tab=${encodeURIComponent(sp.tab)}` : ""}`;
  const db = await createClient();
  const [{ data: q }, { data: options }, { data: rubric }, { data: refs }, { data: reviews }, lookups, { data: markRaw }] = await Promise.all([
    db.from("questions").select("*").eq("id", id).maybeSingle(),
    db.from("question_options").select("id, body, is_correct, position").eq("question_id", id).order("position"),
    db.from("rubric_criteria").select("id, label, description, max_marks, position").eq("question_id", id).order("position"),
    db.from("question_references").select("citation, url").eq("question_id", id),
    db.from("content_reviews").select("id, action, from_status, to_status, comment, created_at").eq("entity_type", "question").eq("entity_id", id).order("created_at", { ascending: false }),
    loadQuestionLookups(),
    db.rpc("question_mark_check", { _id: id }),
  ]);
  if (!q || !(q.desks as string[]).includes(desk)) notFound();
  const initial: EditorQuestion = {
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
  const canPublish = can(user, "questions.publish");
  const actions = (ACTIONS[q.status] ?? []).filter((a) => !a.publish || canPublish);
  const issues = ((q.ai_review as { issues?: string[] } | null)?.issues ?? []).filter(Boolean);

  return (
    <>
      <Link href={back} className="inline-flex items-center gap-1 text-sm font-medium text-muted-foreground hover:text-ink">
        <ChevronLeft className="size-4" aria-hidden /> {deskNameOf(await getDesks(), desk)}
      </Link>
      <div className="mt-3">
        <PageTitle title="Review question" description={
          <span className="inline-flex flex-wrap items-center gap-2">
            <Badge tone={STATUS_TONES[q.status]}>{STATUS_LABELS[q.status]}</Badge>
            {q.flagged ? <Badge tone="warning">Flagged</Badge> : null}
            <span>Version {q.version} · updated {formatDate(q.updated_at)}{q.source_year ? ` · BCSE ${q.source_year}` : ""}</span>
          </span>
        } />
      </div>
      {sp.next === "1" ? <Alert tone="success" className="mb-4">Saved. It is now waiting for the founder to publish. This is the next question.</Alert> : null}
      {q.image_url ? (
        <figure className="mb-6">
          {/* eslint-disable-next-line @next/next/no-img-element -- static past-paper image */}
          <img src={q.image_url} alt="Figure shown with this question" className="w-full max-w-2xl rounded-xl keep-white bg-white ring-1 ring-border" />
        </figure>
      ) : null}
      {q.passage_group ? (
        <p className="mb-4 rounded-lg bg-primary-soft p-3 text-sm text-ink">
          This question belongs to a reading passage. <Link href={`/editor/${desk}/passages/${q.passage_group}`} className="font-semibold text-primary hover:underline">Edit the whole passage with all its questions together</Link>.
        </p>
      ) : null}
      <div className="grid gap-8 grid-cols-[minmax(0,1fr)] xl:grid-cols-[minmax(0,1fr)_320px]">
        <QuestionEditor key={q.updated_at} initial={initial} lookups={lookups} canPublish={canPublish} markCheck={parseMarkCheck(markRaw)} queue={{ kind: "desk", desk, tab: isTab(sp.tab) ? sp.tab : "flagged" }} />
        <aside className="min-w-0 space-y-6 [overflow-wrap:anywhere] xl:sticky xl:top-8 xl:self-start">
          <section className={q.flagged ? "rounded-xl border border-warning/40 bg-warning-soft/40 p-4 text-sm" : "rounded-xl border border-border p-4 text-sm"}>
            <h2 className="font-semibold text-ink">{q.flagged ? "Flagged: please check" : "Not flagged"}</h2>
            {q.flagged && q.flag_note ? <p className="mt-1 whitespace-pre-wrap">{q.flag_note}</p> : null}
            {q.flagged ? (
              <ActionForm action={setFlagAction} submitLabel="Looks correct: remove flag" variant="secondary" className="mt-3">
                <input type="hidden" name="id" value={q.id} /><input type="hidden" name="desk" value={desk} /><input type="hidden" name="flagged" value="0" />
              </ActionForm>
            ) : (
              <ActionForm action={setFlagAction} submitLabel="Flag for checking" variant="secondary" className="mt-3 space-y-2">
                <input type="hidden" name="id" value={q.id} /><input type="hidden" name="desk" value={desk} /><input type="hidden" name="flagged" value="1" />
                <Textarea name="note" rows={2} placeholder="What should be checked? (optional)" aria-label="Flag note" className="min-h-16 text-sm" />
              </ActionForm>
            )}
          </section>
          <section className="rounded-xl border border-border p-4">
            <h2 className="font-semibold text-ink">Review</h2>
            {actions.length === 0 ? <p className="mt-2 text-sm text-muted-foreground">No actions at this status.</p> : null}
            <div className="mt-3 space-y-3">
              {actions.map((a) => (
                <ActionForm key={`${a.action}-${q.updated_at}`} action={reviewQuestionAction} submitLabel={a.label} variant={a.variant} className="space-y-2">
                  <input type="hidden" name="id" value={q.id} />
                  <input type="hidden" name="action" value={a.action} />
                  {a.needsComment ? <Textarea name="comment" rows={2} placeholder="What needs to change? (required)" aria-label={`Comment for ${a.label}`} className="min-h-16 text-sm" /> : null}
                </ActionForm>
              ))}
            </div>
            <p className="mt-3 text-xs text-muted-foreground">Save your edits first, then verify. Multiple-choice questions need one correct option and an explanation; written questions need a model answer. Publishing stays with the founder; published questions go to their own subject and paper.</p>
          </section>
          {issues.length ? (
            <section className="rounded-xl border border-border p-4 text-sm">
              <h2 className="font-semibold text-ink">Notes from loading</h2>
              <ul className="mt-2 list-disc space-y-1 pl-5 text-muted-foreground">{issues.map((t, i) => <li key={i}>{t}</li>)}</ul>
            </section>
          ) : null}
          <EditHistory questionId={q.id} />
          <section className="rounded-xl border border-border p-4 text-sm">
            <h2 className="font-semibold text-ink">History</h2>
            {(reviews ?? []).length === 0 ? <p className="mt-2 text-muted-foreground">No review activity yet.</p> : (
              <ul className="mt-2 space-y-2">
                {(reviews ?? []).map((r) => (
                  <li key={r.id}>
                    <span className="text-ink">{r.action === "comment" ? "Note" : `${STATUS_LABELS[r.from_status ?? ""] ?? "—"} → ${STATUS_LABELS[r.to_status ?? ""] ?? "—"}`}</span>
                    <span className="block text-xs text-muted-foreground">{formatDate(r.created_at)}</span>
                    {r.comment ? <span className="block whitespace-pre-wrap text-muted-foreground">“{r.comment}”</span> : null}
                  </li>
                ))}
              </ul>
            )}
          </section>
        </aside>
      </div>
    </>
  );
}
