"use client";

import { useRouter } from "next/navigation";
import { useState, useTransition } from "react";
import { savePassageAction } from "@/app/admin/passages/actions";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input, Label, Textarea } from "@/components/ui/input";
import { STATUS_LABELS, STATUS_TONES } from "@/lib/admin/question-labels";
import type { PassageData } from "@/lib/editor/passage-data";

/** One passage, all its questions: edit everything, press one button (founder, 12 Dec 2026). */
export function PassageEditor({ data, base, canPublish, flash }: { data: PassageData; base: string; canPublish: boolean; flash?: string }) {
  const router = useRouter();
  const [passage, setPassage] = useState(data.passage);
  const [qs, setQs] = useState(data.questions.map((q) => ({ ...q, options: q.options.map((o) => ({ ...o })) })));
  const [pending, start] = useTransition();
  const [result, setResult] = useState<{ tone: "success" | "danger"; message: string; issues?: string[] } | null>(flash ? { tone: "success", message: flash } : null);

  const setQ = (i: number, patch: Partial<(typeof qs)[number]>) => setQs((s) => s.map((q, j) => (j === i ? { ...q, ...patch } : q)));
  const setOpt = (i: number, k: number, patch: Partial<{ body: string; is_correct: boolean }>) =>
    setQs((s) => s.map((q, j) => (j === i ? { ...q, options: q.options.map((o, m) => (m === k ? { ...o, ...patch } : patch.is_correct ? { ...o, is_correct: false } : o)) } : q)));

  const save = (mode: "stay" | "next" | "publish") => {
    setResult(null);
    start(async () => {
      const res = await savePassageAction({
        group: data.group, base, mode, passage,
        questions: qs.map((q) => ({ id: q.id, tail: q.tail, explanation: q.explanation, options: q.options.map((o) => ({ id: o.id, body: o.body, is_correct: o.is_correct })) })),
      });
      if (!res.ok) { setResult({ tone: "danger", message: res.message, issues: res.issues }); return; }
      if (res.url) { router.push(res.url); return; }
      setResult({ tone: "success", message: res.message });
      router.refresh();
    });
  };

  return (
    <div className="space-y-6">
      {result ? <Alert tone={result.tone}>{result.message}{result.issues?.length ? <ul className="mt-1 list-disc pl-5">{result.issues.map((t) => <li key={t}>{t}</li>)}</ul> : null}</Alert> : null}
      {data.passage || passage ? (
        <section className="space-y-2">
          <Label htmlFor="passage" className="text-base font-bold text-ink">The passage</Label>
          <p className="text-sm text-muted-foreground">Change it here once. It is saved into every question below.</p>
          <Textarea id="passage" value={passage} onChange={(e) => setPassage(e.target.value)} rows={12} className="text-[16px] leading-relaxed" />
        </section>
      ) : <p className="rounded-lg bg-muted p-3 text-sm text-muted-foreground">The passage of these questions is a picture, so there is no passage text to edit here.</p>}

      {qs.map((q, i) => (
        <section key={q.id} className="space-y-3 rounded-2xl border border-border p-4">
          <div className="flex flex-wrap items-center gap-2">
            <h3 className="font-bold text-ink">Question {i + 1}</h3>
            <Badge tone={STATUS_TONES[q.status]}>{STATUS_LABELS[q.status]}</Badge>
          </div>
          <Textarea aria-label={`Question ${i + 1}`} value={q.tail} onChange={(e) => setQ(i, { tail: e.target.value })} rows={3} className="text-[16px]" />
          {q.options.length ? (
            <fieldset className="space-y-2">
              <legend className="mb-1 text-sm font-medium text-ink">Options (tick the correct one)</legend>
              {q.options.map((o, k) => (
                <div key={o.id} className="flex items-center gap-2">
                  <input type="radio" name={`correct-${q.id}`} checked={o.is_correct} onChange={() => setOpt(i, k, { is_correct: true })} className="size-5 shrink-0 accent-[var(--primary)]" aria-label={`Option ${k + 1} is correct`} />
                  <Input aria-label={`Question ${i + 1}, option ${k + 1}`} value={o.body} onChange={(e) => setOpt(i, k, { body: e.target.value })} className="text-[16px]" />
                </div>
              ))}
            </fieldset>
          ) : null}
          <div className="space-y-1">
            <Label htmlFor={`exp-${q.id}`} className="text-sm">Explanation</Label>
            <Textarea id={`exp-${q.id}`} value={q.explanation} onChange={(e) => setQ(i, { explanation: e.target.value })} rows={2} className="text-[15px]" />
          </div>
        </section>
      ))}

      <div className="sticky bottom-0 -mx-4 space-y-2 border-t border-border bg-background/95 p-3 backdrop-blur sm:mx-0 sm:rounded-xl sm:border">
        {canPublish ? <Button type="button" className="w-full" onClick={() => save("publish")} disabled={pending}>{pending ? "Saving…" : "Save, publish and go to next passage"}</Button> : null}
        <div className="grid grid-cols-2 gap-2">
          <Button type="button" variant={canPublish ? "secondary" : "primary"} onClick={() => save("next")} disabled={pending}>{canPublish ? "Save, next passage" : "Save and go to next passage"}</Button>
          <Button type="button" variant="secondary" onClick={() => save("stay")} disabled={pending}>{canPublish ? "Save, stay here" : "Save and stay here"}</Button>
        </div>
      </div>
    </div>
  );
}
