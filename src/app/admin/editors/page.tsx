import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { EditorProgressCard, type EditorProgress } from "@/components/admin/editor-progress";
import { ActionForm } from "@/components/app/action-form";
import { Badge } from "@/components/ui/badge";
import { Input, Label } from "@/components/ui/input";
import { requirePermission } from "@/lib/auth/dal";
import { deskNameOf, getDesks, type Desk } from "@/lib/editor/desks";
import { createClient } from "@/lib/supabase/server";
import { formatDate } from "@/lib/utils";
import { grantDeskAction, revokeDeskAction } from "./actions";

export const metadata: Metadata = { title: "Editors" };

export default async function EditorsPage() {
  await requirePermission("users.manage", "/admin/editors");
  const db = await createClient();
  const desks = await getDesks();
  const [{ data }, { data: progress }] = await Promise.all([db.rpc("list_editors"), db.rpc("admin_editor_progress")]);
  const rows = (data ?? []) as { email: string; desk: string; status: string; since: string }[];
  return (
    <>
      <PageTitle title="Editors" description="Give a subject editor access to one desk. Editors only see and review the questions on their desk; publishing stays with you."
        actions={<Link href="/editor" className="text-sm font-medium text-primary hover:underline">Open the editor desks</Link>} />
      <section className="mb-8 max-w-xl rounded-2xl border border-border p-5">
        <h2 className="font-semibold text-ink">Add an editor</h2>
        <ActionForm action={grantDeskAction} submitLabel="Give access" className="mt-3 space-y-3">
          <div className="grid gap-1"><Label htmlFor="email">E-mail</Label><Input id="email" name="email" type="email" required placeholder="name@example.com" /></div>
          <div className="grid gap-3">
            <p className="text-sm font-medium text-ink">Subjects this editor can see (tick one or more)</p>
            <DeskBox title="Main desks" desks={desks.filter((d) => d.kind === "base")} open />
            <DeskBox title="Paper II: subject groups" note="One list shared by every subject in the group." desks={desks.filter((d) => d.kind === "group")} />
            <DeskBox title="Paper III: subjects" note="One list for a single subject." desks={desks.filter((d) => d.kind === "subject")} />
          </div>
        </ActionForm>
        <p className="mt-3 text-xs text-muted-foreground">If the person has no account yet, they get access as soon as they sign up with this e-mail. Editors open the desk at /editor.</p>
      </section>
      <div className="mb-8"><EditorProgressCard p={(progress ?? null) as EditorProgress | null} full /></div>
      <h2 className="mb-3 font-semibold text-ink">Current editors</h2>
      {rows.length === 0 ? <p className="text-sm text-muted-foreground">No editors yet.</p> : (
        <ul className="divide-y divide-border rounded-2xl border border-border">
          {rows.map((r) => (
            <li key={`${r.email}-${r.desk}`} className="flex flex-wrap items-center justify-between gap-3 p-4 text-sm">
              <span>
                <span className="font-medium text-ink">{r.email}</span> · {deskNameOf(desks, r.desk)}{" "}
                <Badge tone={r.status === "active" ? "green" : "neutral"}>{r.status === "active" ? "Active" : "Invited"}</Badge>
                <span className="block text-xs text-muted-foreground">since {formatDate(r.since)}</span>
              </span>
              <ActionForm action={revokeDeskAction} submitLabel="Remove" variant="secondary" confirm={`Remove ${r.email} from the ${deskNameOf(desks, r.desk)} desk?`}>
                <input type="hidden" name="email" value={r.email} /><input type="hidden" name="desk" value={r.desk} />
              </ActionForm>
            </li>
          ))}
        </ul>
      )}
    </>
  );
}

function DeskBox({ title, note, desks, open }: { title: string; note?: string; desks: Desk[]; open?: boolean }) {
  if (desks.length === 0) return null;
  return (
    <details open={open} className="rounded-xl border border-border">
      <summary className="cursor-pointer select-none px-4 py-3 text-sm font-semibold text-ink">{title} <span className="font-normal text-muted-foreground">({desks.length})</span></summary>
      <div className="grid gap-2 border-t border-border px-4 py-3">
        {note ? <p className="text-xs text-muted-foreground">{note}</p> : null}
        {desks.map((d) => (
          <label key={d.code} className="flex items-start gap-2 text-sm">
            <input type="checkbox" name="desk" value={d.code} className="mt-0.5 size-5 accent-[var(--primary)]" />
            <span><span className="font-medium text-ink">{d.name}</span>{d.kind === "base" ? <span className="block text-xs text-muted-foreground">{d.short}</span> : null}</span>
          </label>
        ))}
      </div>
    </details>
  );
}
