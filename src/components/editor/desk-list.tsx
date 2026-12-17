"use client";

import Link from "next/link";
import { useRouter } from "next/navigation";
import { useState, useTransition } from "react";
import { bulkRemoveAction, bulkReviewAction } from "@/app/admin/questions/actions";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { STATUS_LABELS, STATUS_TONES } from "@/lib/admin/question-labels";
import { TYPE_LABELS } from "@/lib/exam/types";

export type DeskRow = { id: string; stage: string; question_type: string; stem: string; status: string; flagged: boolean; flag_note: string | null;
  needs_answer: boolean; subject: string | null; paper: string | null; specialisation: string | null; source_year: number | null };

/** The editor desk list. People who may publish (the founder) can tick questions and verify + publish them in one tap (founder, 13 Dec 2026). */
export function DeskList({ rows, desk, tab, canPublish, linkBase, linkQuery, canRemove = false }: { rows: DeskRow[]; desk: string; tab: string; canPublish: boolean; linkBase?: string; linkQuery?: string; canRemove?: boolean }) {
  const router = useRouter();
  const [selected, setSelected] = useState<Set<string>>(new Set());
  const [result, setResult] = useState<{ tone: "success" | "warning"; message: string; details: string[] } | null>(null);
  const [pending, start] = useTransition();
  // With "Remove" (current-affairs list) published questions can be ticked too: they are archived, not deleted.
  const pickable = canRemove ? rows : rows.filter((r) => r.status !== "published");
  const toPublish = rows.filter((r) => selected.has(r.id) && r.status !== "published").map((r) => r.id);
  const all = pickable.length > 0 && pickable.every((r) => selected.has(r.id));
  const toggle = (id: string) => setSelected((s) => { const n = new Set(s); if (n.has(id)) n.delete(id); else n.add(id); return n; });
  const remove = () => {
    const ids = [...selected];
    if (!ids.length || !window.confirm(`Remove ${ids.length} question${ids.length === 1 ? "" : "s"}? They are taken out of practice (not deleted) and can be brought back from the Question bank.`)) return;
    start(async () => {
      const r = await bulkRemoveAction({ ids });
      setResult({ tone: r.failed.length ? "warning" : "success", message: `${r.done} removed${r.failed.length ? `, ${r.failed.length} not changed` : ""}.`, details: r.failed.slice(0, 10).map((f) => f.message) });
      setSelected(new Set());
      router.refresh();
    });
  };
  const run = () => {
    const ids = toPublish;
    if (!ids.length) return;
    const flagged = rows.filter((r) => ids.includes(r.id) && (r.flagged || r.needs_answer)).length;
    const warn = flagged ? `\n\n${flagged} of them ${flagged === 1 ? "is" : "are"} flagged or need an answer.` : "";
    if (!window.confirm(`Verify and publish ${ids.length} question${ids.length === 1 ? "" : "s"} for students?${warn}`)) return;
    start(async () => {
      const r = await bulkReviewAction({ ids, action: "approve" });
      const byId = new Map(rows.map((x) => [x.id, x.stem.slice(0, 60)]));
      setResult({ tone: r.failed.length ? "warning" : "success", message: `${r.done} published${r.failed.length ? `, ${r.failed.length} not changed` : ""}.`, details: r.failed.slice(0, 10).map((f) => `${byId.get(f.id)}… — ${f.message}`) });
      setSelected(new Set());
      router.refresh();
    });
  };
  return (
    <div className="space-y-3">
      {canPublish && pickable.length > 0 ? (
        <div className="sticky top-16 z-10 flex flex-wrap items-center gap-3 rounded-xl border border-border bg-background/95 p-3 text-sm shadow-sm backdrop-blur">
          <label className="flex items-center gap-2">
            <input type="checkbox" className="size-5 accent-[var(--primary)]" checked={all} onChange={(e) => setSelected(e.target.checked ? new Set(pickable.map((r) => r.id)) : new Set())} />
            Select all on this page
          </label>
          <span className="text-muted-foreground">{selected.size} selected</span>
          <span className="flex-1" />
          {canRemove ? <Button type="button" size="sm" variant="secondary" onClick={remove} disabled={pending || selected.size === 0}>{`Remove ${selected.size || ""}`.trim()}</Button> : null}
          {toPublish.length || !canRemove ? <Button type="button" size="sm" onClick={run} disabled={pending || toPublish.length === 0}>{pending ? "Working…" : `Verify and publish ${toPublish.length || ""}`.trim()}</Button> : null}
        </div>
      ) : null}
      {result ? (
        <Alert tone={result.tone} title={result.message}>
          {result.details.length ? <ul className="list-disc pl-5">{result.details.map((d) => <li key={d}>{d}</li>)}</ul> : null}
        </Alert>
      ) : null}
      <ul className="divide-y divide-border rounded-2xl border border-border">
        {rows.map((r) => (
          <li key={r.id} className="flex items-start gap-3 hover:bg-muted">
            {canPublish && (canRemove || r.status !== "published") ? (
              <input type="checkbox" className="ml-4 mt-5 size-5 shrink-0 accent-[var(--primary)]" checked={selected.has(r.id)} aria-label="Select question" onChange={() => toggle(r.id)} />
            ) : canPublish ? <span className="ml-4 size-5 shrink-0" /> : null}
            <Link href={linkBase ? `${linkBase}/${r.id}${linkQuery ? `?${linkQuery}` : ""}` : `/editor/${desk}/q/${r.id}?tab=${tab}`} className={canPublish ? "block min-w-0 flex-1 py-4 pr-4" : "block min-w-0 flex-1 p-4"}>
              <span className="flex flex-wrap items-center gap-2 text-xs text-muted-foreground">
                <Badge tone={STATUS_TONES[r.status]}>{STATUS_LABELS[r.status]}</Badge>
                {r.flagged ? <Badge tone="warning">Flagged</Badge> : null}
                {r.needs_answer ? <Badge tone="danger">Needs answer</Badge> : null}
                <span>{r.stage} · {[r.paper ?? r.subject, r.specialisation, r.source_year].filter(Boolean).join(" · ")} · {TYPE_LABELS[r.question_type as keyof typeof TYPE_LABELS] ?? r.question_type}</span>
              </span>
              <span className="mt-1 line-clamp-2 block text-ink">{r.stem}</span>
              {r.flagged && r.flag_note ? <span className="mt-1 line-clamp-2 block text-xs text-warning">Why flagged: {r.flag_note}</span> : null}
            </Link>
          </li>
        ))}
      </ul>
    </div>
  );
}
