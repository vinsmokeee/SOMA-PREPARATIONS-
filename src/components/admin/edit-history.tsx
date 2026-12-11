import { ActionForm } from "@/components/app/action-form";
import { restoreVersionAction } from "@/app/admin/questions/actions";
import { createClient } from "@/lib/supabase/server";
import { formatDate } from "@/lib/utils";

/** "Undo": the earlier saved versions of a question, newest first. The top one is the version just before the last save. */
export async function EditHistory({ questionId, locked }: { questionId: string; locked?: boolean }) {
  const db = await createClient();
  const { data } = await db.from("question_edit_history").select("id, editor_id, created_at, snapshot").eq("question_id", questionId).order("created_at", { ascending: false }).limit(10);
  const rows = data ?? [];
  const ids = [...new Set(rows.map((r) => r.editor_id).filter(Boolean))] as string[];
  const { data: people } = ids.length ? await db.from("profiles").select("id, full_name").in("id", ids) : { data: [] };
  const name = (id: string | null) => (people ?? []).find((p) => p.id === id)?.full_name || "an editor";
  return (
    <section className="rounded-xl border border-border p-4 text-sm">
      <h2 className="font-semibold text-ink">Undo / earlier versions</h2>
      {rows.length === 0 ? <p className="mt-2 text-muted-foreground">No earlier versions yet. Each save keeps the version before it here.</p> : (
        <ul className="mt-3 space-y-4">
          {rows.map((r, i) => {
            const stem = ((r.snapshot as { stem?: string } | null)?.stem ?? "").replace(/\s+/g, " ");
            return (
              <li key={r.id}>
                <span className="block text-ink">{i === 0 ? "Before the last save" : "Earlier version"}</span>
                <span className="block text-xs text-muted-foreground">Replaced on {formatDate(r.created_at)} by {name(r.editor_id)}</span>
                <span className="mt-1 block line-clamp-2 text-xs text-muted-foreground">{stem.slice(-160)}</span>
                {locked ? null : (
                  <ActionForm action={restoreVersionAction} submitLabel={i === 0 ? "Undo last edit" : "Put this version back"} variant="secondary" confirm="Put this earlier version back? The version now showing is kept too, so you can undo this." className="mt-2">
                    <input type="hidden" name="history_id" value={String(r.id)} />
                  </ActionForm>
                )}
              </li>
            );
          })}
        </ul>
      )}
    </section>
  );
}
