import type { Metadata } from "next";
import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { Badge } from "@/components/ui/badge";
import { Field, Input, Label } from "@/components/ui/input";
import { requirePermission } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { runRetentionAction, setRetentionSwitchAction } from "./actions";

export const metadata: Metadata = { title: "Student data deletion" };

type Preview = {
  enabled: boolean; due_date: string | null; is_due: boolean; students_to_close: number; attempts: number; answers: number; generated_exams: number;
  notifications: number; kept_orders: number; kept_payments: number; kept_subscriptions: number; already_closed: number;
};

export default async function RetentionPage() {
  const user = await requirePermission("users.manage", "/admin/retention");
  if (!user.isSuperAdmin) {
    return (<><PageTitle title="Student data deletion" /><p className="mt-4 text-sm text-muted-foreground">Only the main administrator can open this page.</p></>);
  }
  const db = await createClient();
  const { data: cycles } = await db.from("exam_cycles").select("id, name, year, me_start_date, me_end_date").order("year", { ascending: false });
  const rows: { id: string; name: string; me_end_date: string | null; me_start_date: string | null; p: Preview | null }[] = [];
  for (const c of cycles ?? []) {
    const { data } = await db.rpc("admin_retention_preview", { _cycle: c.id });
    rows.push({ id: c.id, name: c.name, me_end_date: c.me_end_date, me_start_date: c.me_start_date, p: (data as Preview | null) ?? null });
  }
  const enabled = rows.find((r) => r.p)?.p?.enabled ?? false;
  return (
    <>
      <PageTitle title="Student data deletion" description="After the ME exams, student learning data and personal details are deleted. Records needed for tax stay." />
      <section className="mt-6 max-w-2xl rounded-xl border border-border p-5">
        <h2 className="font-semibold text-ink">Safety switch: <Badge tone={enabled ? "warning" : "outline"}>{enabled ? "ON" : "OFF"}</Badge></h2>
        <p className="mt-1 text-sm text-muted-foreground">While OFF, nothing can be deleted. Even when ON, deletion needs the due date, a matching count and the typed words below. Nothing runs by itself.</p>
        <ActionForm action={setRetentionSwitchAction} submitLabel={enabled ? "Turn the switch OFF" : "Turn the switch ON"} variant={enabled ? "primary" : "danger"} className="mt-3"
          confirm={enabled ? undefined : "Turn the deletion switch ON? Nothing is deleted yet."}>
          <input type="hidden" name="enabled" value={enabled ? "false" : "true"} />
        </ActionForm>
      </section>
      <section className="mt-6 max-w-2xl rounded-xl border border-border p-5 text-sm text-ink">
        <h2 className="font-semibold">What is kept and what goes</h2>
        <p className="mt-2"><strong>Kept (tax and accounts):</strong> orders, payments and payment proofs, refunds, subscription history, coupon use, the activity log, and a private copy of each student&rsquo;s name, e-mail, phone and district.</p>
        <p className="mt-2"><strong>Kept for the future (anonymous):</strong> counts only: how many exams and questions each student did and how many were right. No name, e-mail or phone.</p>
        <p className="mt-2"><strong>Deleted:</strong> every answer, mark and attempt, exams the student generated, study plans, revision lists, notifications, achievements, devices, sign-in history, support messages. The profile is blanked and the login is closed (the student can never sign in again).</p>
        <p className="mt-2 text-muted-foreground">Staff accounts and students who joined a later exam year are never touched.</p>
      </section>
      {rows.map((r) => (
        <section key={r.id} className="mt-6 max-w-2xl rounded-xl border border-border p-5">
          <h2 className="font-semibold text-ink">{r.name}</h2>
          {!r.p ? <p className="mt-2 text-sm text-muted-foreground">Could not load the preview.</p> : (
            <>
              <p className="mt-1 text-sm text-muted-foreground">
                Deletion date: <strong className="text-ink">{r.p.due_date ?? "not set (set “ME ends” in Exam structure)"}</strong>{" "}
                {r.p.due_date ? (r.p.is_due ? <Badge tone="warning">date reached</Badge> : <Badge tone="outline">not yet</Badge>) : null}
              </p>
              <ul className="mt-3 list-disc space-y-1 pl-5 text-sm text-ink">
                <li><strong>{r.p.students_to_close}</strong> student accounts would be closed ({r.p.already_closed} already closed)</li>
                <li>{r.p.attempts} exam attempts and {r.p.answers} answers would be deleted, {r.p.generated_exams} generated exams, {r.p.notifications} notifications</li>
                <li>Kept for tax: {r.p.kept_orders} orders, {r.p.kept_payments} payments, {r.p.kept_subscriptions} subscription records</li>
              </ul>
              {r.p.students_to_close > 0 && r.p.is_due && r.p.enabled ? (
                <ActionForm action={runRetentionAction} submitLabel={`Delete data of up to 200 of ${r.p.students_to_close} students`} variant="danger" className="mt-4"
                  confirm={`Permanently delete the data of up to 200 of ${r.p.students_to_close} students? This cannot be undone.`}>
                  <input type="hidden" name="cycle" value={r.id} /><input type="hidden" name="expected" value={r.p.students_to_close} />
                  <Field><Label htmlFor={`c-${r.id}`}>Type DELETE STUDENT DATA to confirm</Label><Input id={`c-${r.id}`} name="confirm" autoComplete="off" className="h-10" /></Field>
                </ActionForm>
              ) : <p className="mt-3 text-sm text-muted-foreground">The delete button appears only when the switch is ON, the date is reached and there are students left.</p>}
            </>
          )}
        </section>
      ))}
    </>
  );
}
