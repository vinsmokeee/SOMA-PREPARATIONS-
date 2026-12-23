import type { Metadata } from "next";
import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { Badge } from "@/components/ui/badge";
import { Input, Label } from "@/components/ui/input";
import { requirePermission } from "@/lib/auth/dal";
import { deskNameOf, getDesks, type Desk } from "@/lib/editor/desks";
import { createClient } from "@/lib/supabase/server";
import { formatDate } from "@/lib/utils";
import { grantDeskAction, revokeDeskAction } from "./actions";

export const metadata: Metadata = { title: "Editors" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

/** What the founder sees in the list: the subject, and "(Paper II)" for a subject group shared by several subjects. */
const label = (d: Desk) => (d.kind === "group" ? `${d.name} (Paper II)` : d.name);

export default async function EditorsPage() {
  await requirePermission("users.manage", "/admin/editors");
  const db = await createClient();
  const desks = await getDesks();
  const { data } = await db.rpc("list_editors");
  const rows = (data ?? []) as { email: string; desk: string; status: string; since: string }[];
  // Subjects with every question published are marked "Done" so the founder knows they need no more editing.
  const { data: prog } = await db.rpc("desk_progress");
  const progress = new Map(((prog ?? []) as { desk: string; waiting: number; published: number }[]).map((r) => [r.desk, r]));
  const list = [...desks].sort((a, b) => label(a).localeCompare(label(b)));
  return (
    <>
      <PageTitle title="Editors" description="Type the editor's e-mail, tick their subjects and give access. Editors can edit and save; you publish." />
      <section className="mb-8 max-w-xl rounded-2xl border border-border p-5">
        <ActionForm action={grantDeskAction} submitLabel="Give access" className="space-y-4">
          <div className="grid gap-1"><Label htmlFor="email">Editor e-mail</Label><Input id="email" name="email" type="email" required placeholder="name@example.com" /></div>
          <fieldset className="grid gap-3">
            <legend className="mb-1 text-sm font-medium text-ink">Subjects (tick one or more)</legend>
            {list.map((d) => (
              <label key={d.code} className="flex items-center gap-3 text-[15px] text-ink">
                <input type="checkbox" name="desk" value={d.code} className="size-5 shrink-0 accent-[var(--primary)]" />
                <span className="flex flex-wrap items-center gap-x-2">
                  {label(d)}
                  {(() => {
                    const p = progress.get(d.code);
                    return p && p.waiting === 0 && p.published > 0 ? <span className="rounded-full bg-success-soft px-2 py-0.5 text-xs font-semibold text-success">Done · {p.published.toLocaleString("en")} published</span> : null;
                  })()}
                </span>
              </label>
            ))}
          </fieldset>
        </ActionForm>
        <p className="mt-4 text-xs text-muted-foreground">If the person has no account yet, they get access as soon as they sign up with this e-mail.</p>
      </section>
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
              <ActionForm action={revokeDeskAction} submitLabel="Remove" variant="secondary" confirm={`Remove ${r.email} from ${deskNameOf(desks, r.desk)}?`}>
                <input type="hidden" name="email" value={r.email} /><input type="hidden" name="desk" value={r.desk} />
              </ActionForm>
            </li>
          ))}
        </ul>
      )}
    </>
  );
}
