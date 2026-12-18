"use client";

import { useRouter } from "next/navigation";
import { useId, useState, useTransition } from "react";
import { ArrowDown, ArrowUp, Plus, Trash2 } from "lucide-react";
import { findSimilarAction, saveQuestionAction, type SimilarQuestion } from "@/app/admin/questions/actions";
import { Alert } from "@/components/ui/alert";
import { markWarning, type MarkCheck } from "@/lib/admin/mark-check";
import { Button } from "@/components/ui/button";
import { Field, FieldHint, Input, Label, Select, Textarea } from "@/components/ui/input";
import { TYPE_LABELS } from "@/lib/exam/types";
import { DIFFICULTIES, QUESTION_TYPES, type QuestionPayload } from "@/lib/validation/question";

type Option = { id: string | null; body: string; is_correct: boolean };
type Criterion = { id: string | null; label: string; description: string; max_marks: string };
type Ref = { citation: string; url: string };

export type EditorQuestion = {
  id: string | null;
  stage: "PE" | "ME";
  question_type: (typeof QUESTION_TYPES)[number];
  stem: string;
  explanation: string;
  model_answer: string;
  word_limit: string;
  subject_id: string;
  topic_id: string;
  paper_id: string;
  category_id: string;
  specialisation_id: string;
  subject_group_id: string;
  source_year: string;
  source_page: string;
  difficulty: (typeof DIFFICULTIES)[number];
  marks: string;
  estimated_seconds: string;
  is_free_sample: boolean;
  options: Option[];
  rubric: Criterion[];
  references: Ref[];
  key_points: { point: string; marks: string }[];
  alternative_answers: string;
};

export type EditorLookups = {
  subjects: { id: string; stage: string; name: string }[];
  topics: { id: string; subject_id: string; parent_id: string | null; name: string }[];
  papers: { id: string; stage: string; title: string; code: string; bank_scope?: string }[];
  categories: { id: string; name: string }[];
  specialisations: { id: string; name: string }[];
  groups: { id: string; name: string }[];
};

export function emptyQuestion(stage: "PE" | "ME" = "PE"): EditorQuestion {
  return {
    id: null,
    stage,
    question_type: stage === "PE" ? "mcq" : "essay",
    stem: "",
    explanation: "",
    model_answer: "",
    word_limit: "",
    subject_id: "",
    topic_id: "",
    paper_id: "",
    category_id: "",
    specialisation_id: "",
    subject_group_id: "",
    source_year: "",
    source_page: "",
    difficulty: "standard",
    marks: "1",
    estimated_seconds: "",
    is_free_sample: false,
    options: [
      { id: null, body: "", is_correct: true },
      { id: null, body: "", is_correct: false },
      { id: null, body: "", is_correct: false },
      { id: null, body: "", is_correct: false },
    ],
    rubric: [],
    references: [],
    key_points: [],
    alternative_answers: "",
  };
}

// After a save the page reloads the question and this editor is rebuilt (its key is the question's
// updated time), which used to wipe the "saved" message: staff thought nothing had happened and pressed
// Save again. The message is kept here, outside the component, and shown again after the rebuild.
let savedFlash: { id: string; message: string } | null = null;

/** The list this question was opened from; after a save the next question of that list opens (see src/lib/editor/next-question.ts). */
export type EditorQueue = { kind: "pe"; section: string; tab: "waiting" | "ready" | "flagged" | "published" } | { kind: "unit"; paper: string; spec: string; grp: string; tab: "waiting" | "ready" | "flagged" | "published" } | { kind: "desk"; desk: string; tab: string } | { kind: "bank"; f: { status: string; stage: string; type: string; difficulty: string; origin: string; subject: string; q: string } } | { kind: "review"; section: string; batch: string | null; show: "all" | "flagged" | "passed" };

export function QuestionEditor({ initial, lookups, readOnlyReason, queue, canPublish, markCheck }: { initial: EditorQuestion; lookups: EditorLookups; readOnlyReason?: string; queue?: EditorQueue; canPublish?: boolean; markCheck?: MarkCheck | null }) {
  const router = useRouter();
  // Radio buttons outside a form share one group per page by name. Next.js keeps the previous question's page alive while the next
  // one opens, so a fixed name made the new question's ticked answer vanish. Each editor gets its own group name.
  const radioName = useId();
  const [q, setQ] = useState<EditorQuestion>(initial);
  const [pending, start] = useTransition();
  const [result, setResult] = useState<{ tone: "success" | "danger"; message: string; issues?: string[] } | null>(() => {
    if (savedFlash && savedFlash.id === initial.id) {
      const m = savedFlash.message;
      savedFlash = null;
      return { tone: "success", message: m };
    }
    return null;
  });
  const [similar, setSimilar] = useState<SimilarQuestion[] | null>(null);

  const set = <K extends keyof EditorQuestion>(key: K, value: EditorQuestion[K]) => setQ((s) => ({ ...s, [key]: value }));
  const isMcq = q.question_type === "mcq";
  // Marks that do not match the subject's RCSC layout keep a question out of mocks: say so here, live as they type.
  const markWarn = markWarning(markCheck ?? null, q.marks, q.question_type);
  const subjects = lookups.subjects.filter((s) => s.stage === q.stage);
  const topics = lookups.topics.filter((t) => t.subject_id === q.subject_id);
  const papers = lookups.papers.filter((p) => p.stage === q.stage);
  const scope = lookups.papers.find((p) => p.id === q.paper_id)?.bank_scope ?? "common";
  const rubricTotal = q.rubric.reduce((s, r) => s + (Number(r.max_marks) || 0), 0);

  const save = (publish = false) => {
    setResult(null);
    const payload: QuestionPayload = {
      ...q,
      source_year: q.source_year,
      source_page: q.source_page,
      word_limit: q.word_limit,
      estimated_seconds: q.estimated_seconds,
      options: q.options,
      rubric: q.rubric.map((r) => ({ ...r, max_marks: r.max_marks })),
      references: q.references,
    } as unknown as QuestionPayload;
    start(async () => {
      const res = await saveQuestionAction(payload, queue, { publish });
      if (!res.ok) {
        setResult({ tone: "danger", message: res.message, issues: res.issues });
        return;
      }
      const message = res.message ?? "Changes saved.";
      setResult({ tone: "success", message });
      if (!q.id) router.replace(`/admin/questions/${res.id}?saved=1`);
      else if (res.next) {
        // Go on to the next question of the list; with none left, back to the list.
        router.push(res.next.url ?? res.next.listUrl);
      } else {
        savedFlash = { id: q.id, message };
        router.refresh();
      }
    });
  };

  const checkSimilar = () => {
    start(async () => setSimilar(await findSimilarAction(q.stem, q.id)));
  };

  const moveOption = (i: number, d: -1 | 1) => {
    const j = i + d;
    if (j < 0 || j >= q.options.length) return;
    const next = [...q.options];
    [next[i], next[j]] = [next[j], next[i]];
    set("options", next);
  };

  const disabled = Boolean(readOnlyReason) || pending;

  return (
    <div className="space-y-8">
      {readOnlyReason ? <Alert tone="warning">{readOnlyReason}</Alert> : null}
      {markWarn ? <Alert tone="warning" title={markWarn.title}>{markWarn.body}</Alert> : null}

      <Field>
        <Label htmlFor="stem">Question</Label>
        <Textarea id="stem" rows={5} value={q.stem} disabled={disabled} onChange={(e) => { set("stem", e.target.value); setSimilar(null); }} />
        <div className="flex flex-wrap items-center gap-3">
          <FieldHint>Plain text. Line breaks are kept.</FieldHint>
          <button type="button" onClick={checkSimilar} disabled={pending || q.stem.trim().length < 15} className="text-sm font-medium text-primary hover:underline disabled:opacity-40">
            Check for similar questions
          </button>
        </div>
        {similar !== null ? (
          similar.length === 0 ? (
            <p className="text-sm text-primary">No similar questions found in the bank.</p>
          ) : (
            <Alert tone="warning" title="Similar questions already in the bank">
              <ul className="mt-1 space-y-1">
                {similar.map((s) => (
                  <li key={s.id}>
                    <a href={`/admin/questions/${s.id}`} target="_blank" rel="noreferrer" className="text-primary underline">{s.stem.slice(0, 120)}</a>{" "}
                    <span className="text-xs">({Math.round(s.similarity * 100)}% similar · {s.status.replace("_", " ")})</span>
                  </li>
                ))}
              </ul>
            </Alert>
          )
        ) : null}
      </Field>

      {isMcq ? (
        <section>
          <p className="text-sm font-medium text-ink">Options</p>
          <p className="text-[13px] text-muted-foreground">Select the correct answer with the circle on the left.</p>
          <ol className="mt-3 space-y-2">
            {q.options.map((o, i) => (
              <li key={i} className="flex items-start gap-2">
                <label className="mt-2.5 flex items-center gap-2 text-sm font-semibold">
                  <input
                    type="radio"
                    name={`correct-${radioName}`}
                    checked={o.is_correct}
                    disabled={disabled}
                    onChange={() => set("options", q.options.map((x, j) => ({ ...x, is_correct: j === i })))}
                    className="size-4 accent-[var(--primary)]"
                    aria-label={`Option ${String.fromCharCode(65 + i)} is correct`}
                  />
                  {String.fromCharCode(65 + i)}
                </label>
                <Textarea
                  rows={1}
                  value={o.body}
                  disabled={disabled}
                  onChange={(e) => set("options", q.options.map((x, j) => (j === i ? { ...x, body: e.target.value } : x)))}
                  className="min-h-10 flex-1 py-2"
                  aria-label={`Option ${String.fromCharCode(65 + i)} text`}
                />
                <div className="flex shrink-0 flex-col">
                  <button type="button" disabled={disabled || i === 0} onClick={() => moveOption(i, -1)} className="rounded p-1 hover:bg-muted disabled:opacity-30" aria-label="Move up"><ArrowUp className="size-4" /></button>
                  <button type="button" disabled={disabled || i === q.options.length - 1} onClick={() => moveOption(i, 1)} className="rounded p-1 hover:bg-muted disabled:opacity-30" aria-label="Move down"><ArrowDown className="size-4" /></button>
                </div>
                <button type="button" disabled={disabled || q.options.length <= 2} onClick={() => set("options", q.options.filter((_, j) => j !== i))} className="mt-1.5 rounded p-1.5 text-muted-foreground hover:bg-muted hover:text-danger disabled:opacity-30" aria-label="Remove option">
                  <Trash2 className="size-4" />
                </button>
              </li>
            ))}
          </ol>
          {q.options.length < 8 ? (
            <Button type="button" variant="secondary" size="sm" className="mt-3" disabled={disabled} onClick={() => set("options", [...q.options, { id: null, body: "", is_correct: false }])}>
              <Plus /> Add option
            </Button>
          ) : null}
        </section>
      ) : (
        <section className="space-y-4">
          <div className="grid gap-4 sm:grid-cols-2">
            <Field>
              <Label htmlFor="words">Suggested length (words)</Label>
              <Input id="words" type="number" min="10" value={q.word_limit} disabled={disabled} onChange={(e) => set("word_limit", e.target.value)} className="h-10" />
            </Field>
          </div>
          <Field>
            <Label htmlFor="model">Model answer</Label>
            <Textarea id="model" rows={8} value={q.model_answer} disabled={disabled} onChange={(e) => set("model_answer", e.target.value)} />
            <FieldHint>Shown to students after they submit. Required before verification.</FieldHint>
          </Field>
          <div>
            <p className="text-sm font-medium text-ink">Marking rubric</p>
            <p className={rubricTotal && Math.abs(rubricTotal - Number(q.marks)) > 0.001 ? "text-[13px] font-medium text-warning" : "text-[13px] text-muted-foreground"}>
              Criteria total {rubricTotal} of {q.marks || 0} marks.
            </p>
            <ol className="mt-3 space-y-3">
              {q.rubric.map((r, i) => (
                <li key={i} className="grid gap-2 rounded-lg border border-border p-3 sm:grid-cols-[1fr_2fr_90px_auto]">
                  <Input value={r.label} disabled={disabled} placeholder="Criterion" aria-label="Criterion name" className="h-10" onChange={(e) => set("rubric", q.rubric.map((x, j) => (j === i ? { ...x, label: e.target.value } : x)))} />
                  <Input value={r.description} disabled={disabled} placeholder="What earns these marks" aria-label="Criterion description" className="h-10" onChange={(e) => set("rubric", q.rubric.map((x, j) => (j === i ? { ...x, description: e.target.value } : x)))} />
                  <Input type="number" min="0.5" step="0.5" value={r.max_marks} disabled={disabled} aria-label="Marks" className="h-10" onChange={(e) => set("rubric", q.rubric.map((x, j) => (j === i ? { ...x, max_marks: e.target.value } : x)))} />
                  <button type="button" disabled={disabled} onClick={() => set("rubric", q.rubric.filter((_, j) => j !== i))} className="rounded p-2 text-muted-foreground hover:bg-muted hover:text-danger" aria-label="Remove criterion"><Trash2 className="size-4" /></button>
                </li>
              ))}
            </ol>
            <Button type="button" variant="secondary" size="sm" className="mt-3" disabled={disabled} onClick={() => set("rubric", [...q.rubric, { id: null, label: "", description: "", max_marks: "" }])}>
              <Plus /> Add criterion
            </Button>
          </div>
          <div className="rounded-lg border border-border p-4">
            <p className="text-sm font-medium text-ink">Answer guide for AI evaluation</p>
            <p className="text-[13px] text-muted-foreground">Expected key points and accepted alternatives. Used only after this question is verified; never shown to students.</p>
            <ol className="mt-3 space-y-2">
              {q.key_points.map((k, i) => (
                <li key={i} className="grid gap-2 sm:grid-cols-[1fr_90px_auto]">
                  <Input value={k.point} disabled={disabled} placeholder="Key point the answer should make" aria-label="Key point" className="h-10" onChange={(e) => set("key_points", q.key_points.map((x, j) => (j === i ? { ...x, point: e.target.value } : x)))} />
                  <Input type="number" min="0.5" step="0.5" value={k.marks} disabled={disabled} placeholder="Marks" aria-label="Marks for this point (optional)" className="h-10" onChange={(e) => set("key_points", q.key_points.map((x, j) => (j === i ? { ...x, marks: e.target.value } : x)))} />
                  <button type="button" disabled={disabled} onClick={() => set("key_points", q.key_points.filter((_, j) => j !== i))} className="rounded p-2 text-muted-foreground hover:bg-muted hover:text-danger" aria-label="Remove key point"><Trash2 className="size-4" /></button>
                </li>
              ))}
            </ol>
            <Button type="button" variant="secondary" size="sm" className="mt-3" disabled={disabled} onClick={() => set("key_points", [...q.key_points, { point: "", marks: "" }])}>
              <Plus /> Add key point
            </Button>
            <Field className="mt-4">
              <Label htmlFor="alts">Accepted alternative answers or approaches (optional)</Label>
              <Textarea id="alts" rows={3} value={q.alternative_answers} disabled={disabled} onChange={(e) => set("alternative_answers", e.target.value)} />
            </Field>
          </div>
        </section>
      )}

      <Field>
        <Label htmlFor="explanation">Explanation {isMcq ? "(required before verification)" : "(optional)"}</Label>
        <Textarea id="explanation" rows={4} value={q.explanation} disabled={disabled} onChange={(e) => set("explanation", e.target.value)} />
        <FieldHint>Explain why the correct answer is right{isMcq ? " and why the others are not" : ""}. Shown after submission.</FieldHint>
      </Field>

      <details open={!q.id} className="rounded-xl border border-border p-4">
        <summary className="cursor-pointer text-sm font-semibold text-ink">More details (subject, paper, marks, sources)</summary>
        <div className="mt-4 space-y-8">
      <section className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <Field>
          <Label htmlFor="stage">Stage</Label>
          <Select id="stage" value={q.stage} disabled={disabled} onChange={(e) => setQ((s) => ({ ...s, stage: e.target.value as "PE" | "ME", subject_id: "", topic_id: "", paper_id: "" }))}>
            <option value="PE">PE — Preliminary</option>
            <option value="ME">ME — Main</option>
          </Select>
        </Field>
        <Field>
          <Label htmlFor="type">Question type</Label>
          <Select id="type" value={q.question_type} disabled={disabled} onChange={(e) => set("question_type", e.target.value as EditorQuestion["question_type"])}>
            {QUESTION_TYPES.map((t) => <option key={t} value={t}>{TYPE_LABELS[t]}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="marks">Marks</Label>
          <Input id="marks" type="number" min="0.5" step="0.5" value={q.marks} disabled={disabled} onChange={(e) => set("marks", e.target.value)} className="h-10" aria-invalid={markWarn ? true : undefined} aria-describedby={markWarn ? "marks-warn" : undefined} />
          {markWarn ? <p id="marks-warn" className="text-[13px] font-medium text-warning">Not the RCSC marks for this paper. See the note at the top.</p> : null}
        </Field>
        <Field>
          <Label htmlFor="difficulty">Difficulty</Label>
          <Select id="difficulty" value={q.difficulty} disabled={disabled} onChange={(e) => set("difficulty", e.target.value as EditorQuestion["difficulty"])}>
            <option value="foundation">Foundation</option>
            <option value="standard">Standard</option>
            <option value="advanced">Advanced</option>
          </Select>
        </Field>
      </section>

      <section className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <Field>
          <Label htmlFor="subject">Subject</Label>
          <Select id="subject" value={q.subject_id} disabled={disabled} onChange={(e) => setQ((s) => ({ ...s, subject_id: e.target.value, topic_id: "" }))}>
            <option value="">— Choose —</option>
            {subjects.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="topic">Topic</Label>
          <Select id="topic" value={q.topic_id} disabled={disabled || !q.subject_id} onChange={(e) => set("topic_id", e.target.value)}>
            <option value="">— None —</option>
            {topics.map((t) => <option key={t.id} value={t.id}>{t.parent_id ? `— ${t.name}` : t.name}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="paper">Paper</Label>
          <Select id="paper" value={q.paper_id} disabled={disabled} onChange={(e) => set("paper_id", e.target.value)}>
            <option value="">— Any —</option>
            {papers.map((p) => <option key={p.id} value={p.id}>{p.title}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="category">ME category</Label>
          <Select id="category" value={q.category_id} disabled={disabled || q.stage === "PE"} onChange={(e) => set("category_id", e.target.value)}>
            <option value="">— All —</option>
            {lookups.categories.map((c) => <option key={c.id} value={c.id}>{c.name}</option>)}
          </Select>
        </Field>
      </section>

      <section className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
        <Field>
          <Label htmlFor="spec">Technical specialisation</Label>
          <Select id="spec" value={q.specialisation_id} disabled={disabled || q.stage === "PE"} onChange={(e) => set("specialisation_id", e.target.value)}>
            <option value="">{scope === "specialisation" ? "— Required for this paper —" : "— Not specific —"}</option>
            {lookups.specialisations.map((s) => <option key={s.id} value={s.id}>{s.name}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="group">Subject group</Label>
          <Select id="group" value={q.subject_group_id} disabled={disabled || scope !== "subject_group"} onChange={(e) => set("subject_group_id", e.target.value)}>
            <option value="">— None —</option>
            {lookups.groups.map((g) => <option key={g.id} value={g.id}>{g.name}</option>)}
          </Select>
        </Field>
        <Field>
          <Label htmlFor="source_year">Source year</Label>
          <Input id="source_year" type="number" min="1990" max="2100" value={q.source_year} disabled={disabled} onChange={(e) => set("source_year", e.target.value)} className="h-10" />
          <FieldHint>For questions from or based on a past paper.</FieldHint>
        </Field>
        <Field>
          <Label htmlFor="source_page">Source page</Label>
          <Input id="source_page" type="number" min="1" value={q.source_page} disabled={disabled} onChange={(e) => set("source_page", e.target.value)} className="h-10" />
        </Field>
      </section>

      <section>
        <p className="text-sm font-medium text-ink">Sources and references</p>
        <p className="text-[13px] text-muted-foreground">Cite where facts can be checked, e.g. an Act, an RCSC announcement or official statistics.</p>
        <ul className="mt-3 space-y-2">
          {q.references.map((r, i) => (
            <li key={i} className="grid gap-2 sm:grid-cols-[2fr_2fr_auto]">
              <Input value={r.citation} disabled={disabled} placeholder="Citation" aria-label="Citation" className="h-10" onChange={(e) => set("references", q.references.map((x, j) => (j === i ? { ...x, citation: e.target.value } : x)))} />
              <Input value={r.url} disabled={disabled} placeholder="https://…" aria-label="Link" className="h-10" onChange={(e) => set("references", q.references.map((x, j) => (j === i ? { ...x, url: e.target.value } : x)))} />
              <button type="button" disabled={disabled} onClick={() => set("references", q.references.filter((_, j) => j !== i))} className="rounded p-2 text-muted-foreground hover:bg-muted hover:text-danger" aria-label="Remove reference"><Trash2 className="size-4" /></button>
            </li>
          ))}
        </ul>
        <Button type="button" variant="secondary" size="sm" className="mt-3" disabled={disabled} onClick={() => set("references", [...q.references, { citation: "", url: "" }])}>
          <Plus /> Add reference
        </Button>
      </section>

      <section className="grid gap-4 sm:grid-cols-2">
        <Field>
          <Label htmlFor="est">Estimated answering time (seconds)</Label>
          <Input id="est" type="number" min="5" value={q.estimated_seconds} disabled={disabled} onChange={(e) => set("estimated_seconds", e.target.value)} className="h-10" />
        </Field>
        <label className="flex items-center gap-2 self-end pb-2 text-sm">
          <input type="checkbox" checked={q.is_free_sample} disabled={disabled} onChange={(e) => set("is_free_sample", e.target.checked)} className="size-4 accent-[var(--primary)]" />
          Suitable as a free sample question
        </label>
      </section>

        </div>
      </details>

      {result ? (
        <Alert tone={result.tone} title={result.message}>
          {result.issues?.length ? <ul className="list-disc pl-5">{result.issues.map((m) => <li key={m}>{m}</li>)}</ul> : null}
        </Alert>
      ) : null}

      <div className="sticky bottom-0 -mx-4 border-t border-border bg-background/95 px-4 py-3 backdrop-blur sm:mx-0 sm:px-0">
        <div className="flex flex-wrap gap-2">
          {canPublish && q.id ? <Button type="button" onClick={() => save(true)} disabled={disabled} size="lg">{pending ? "Saving…" : queue ? "Save, publish and go to next" : "Save and publish"}</Button> : null}
          <Button type="button" variant={canPublish && q.id ? "secondary" : "primary"} onClick={() => save(false)} disabled={disabled} size="lg">
            {pending ? "Saving…" : q.id ? (queue ? "Save and go to next" : "Save changes") : "Create question"}
          </Button>
        </div>
      </div>
    </div>
  );
}
