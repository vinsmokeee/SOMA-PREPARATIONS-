import type { Metadata } from "next";
import { CheckCircle2, CircleAlert, XCircle } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import { ActionForm } from "@/components/app/action-form";
import { can, requirePermission } from "@/lib/auth/dal";
import { isSupabaseConfigured } from "@/lib/env";
import { createAdminClient } from "@/lib/supabase/admin";
import { createClient } from "@/lib/supabase/server";
import { formatDate, requestTimeMs } from "@/lib/utils";
import { SentryTest } from "@/components/admin/sentry-test";
import { testAiAction } from "./actions";

export const metadata: Metadata = { title: "Setup status" };

type State = "ok" | "missing" | "warning";
type Check = { label: string; state: State; detail: string; fix?: string };

export default async function StatusPage() {
  const user = await requirePermission("admin.access", "/admin/status");
  const checks: Check[] = [];

  checks.push(isSupabaseConfigured()
    ? { label: "Database connection", state: "ok", detail: "Supabase URL and public key are set." }
    : { label: "Database connection", state: "missing", detail: "Supabase is not configured.", fix: "Set NEXT_PUBLIC_SUPABASE_URL and NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY in Vercel." });

  // Server key: needed for automatic current affairs and AI marking. Checked by a harmless read.
  let secretOk = false;
  if (process.env.SUPABASE_SECRET_KEY) {
    try {
      const { error } = await createAdminClient().from("ca_scheduler").select("id").limit(1);
      secretOk = !error;
    } catch { secretOk = false; }
  }
  checks.push(secretOk
    ? { label: "Database server key", state: "ok", detail: "SUPABASE_SECRET_KEY is set and works." }
    : { label: "Database server key", state: "missing", detail: process.env.SUPABASE_SECRET_KEY ? "SUPABASE_SECRET_KEY is set but was rejected." : "SUPABASE_SECRET_KEY is not set.", fix: "Copy the secret key from Supabase → Project Settings → API Keys into Vercel, then redeploy." });

  const aiKey = Boolean(process.env.ANTHROPIC_API_KEY);
  checks.push(aiKey
    ? { label: "AI key", state: "ok", detail: "ANTHROPIC_API_KEY is set. Use “Test AI” below to confirm it works." }
    : { label: "AI key", state: "missing", detail: "ANTHROPIC_API_KEY is not set. AI drafting, answer marking, and current-affairs notes and questions are switched off until it is added.", fix: "Buy credit at platform.claude.com, create an API key, add it to Vercel as ANTHROPIC_API_KEY (Secret), then redeploy." });

  checks.push(process.env.NEXT_PUBLIC_SITE_URL
    ? { label: "Site address", state: "ok", detail: `NEXT_PUBLIC_SITE_URL is ${process.env.NEXT_PUBLIC_SITE_URL}.` }
    : { label: "Site address", state: "warning", detail: "NEXT_PUBLIC_SITE_URL is not set; email links may point to the wrong address." });

  // Current affairs health (staff with ca.manage only).
  if (can(user, "ca.manage")) {
    const db = await createClient();
    const [{ data: lastRun }, { count: waiting }, { count: failing }] = await Promise.all([
      db.from("ca_runs").select("status, started_at, trigger").neq("status", "skipped").order("started_at", { ascending: false }).limit(1).maybeSingle(),
      db.from("ca_articles").select("id", { count: "exact", head: true }).eq("state", "new"),
      db.from("ca_sources").select("id", { count: "exact", head: true }).eq("is_active", true).gte("consecutive_failures", 3),
    ]);
    const hoursAgo = lastRun ? (requestTimeMs() - new Date(lastRun.started_at).getTime()) / 3.6e6 : Infinity;
    checks.push(!lastRun
      ? { label: "Current-affairs schedule", state: "missing", detail: "No collection run has happened yet.", fix: "The schedule runs every 3 hours once the database server key is set." }
      : { label: "Current-affairs schedule", state: hoursAgo <= 4 ? "ok" : "warning", detail: `Last run ${formatDate(lastRun.started_at)} (${lastRun.trigger}, ${lastRun.status}).${hoursAgo > 4 ? " That is more than 4 hours ago — check the schedule." : ""}` });
    checks.push({
      label: "Articles waiting for AI", state: (waiting ?? 0) > 0 && !aiKey ? "warning" : "ok",
      detail: `${waiting ?? 0} collected article${waiting === 1 ? "" : "s"} waiting to be sorted and written up${aiKey ? "." : " — this starts once the AI key is added."}`,
    });
    if (failing) checks.push({ label: "News sources", state: "warning", detail: `${failing} active source${failing === 1 ? " is" : "s are"} failing repeatedly.`, fix: "Admin → Current affairs → Sources: change the feed address or turn the source off." });
  }

  // Abuse protection (rate limits) and the optional CAPTCHA.
  const { data: abuse } = await (await createClient()).rpc("abuse_summary", { _days: 7 });
  const ab = (abuse ?? { mode: "log", rules: [] }) as { mode: string; rules: { rule: string; events: number; blocked: number }[] };
  const would = ab.rules.reduce((n, r) => n + r.events, 0);
  checks.push(ab.mode === "enforce"
    ? { label: "Abuse protection", state: "ok", detail: `Rate limits are ON. ${would} attempt${would === 1 ? "" : "s"} over a limit in the last 7 days${would ? ` (${ab.rules.map((r) => `${r.rule}: ${r.events}`).join(", ")})` : ""}.` }
    : { label: "Abuse protection", state: "warning", detail: `Rate limits are in LOG-ONLY mode: they record what they would block but block nothing. ${would} attempt${would === 1 ? "" : "s"} would have been blocked in the last 7 days${would ? ` (${ab.rules.map((r) => `${r.rule}: ${r.events}`).join(", ")})` : ""}.`, fix: "Claude switches them on after a few days of log without real students affected." });
  checks.push(process.env.NEXT_PUBLIC_TURNSTILE_SITE_KEY && process.env.TURNSTILE_SECRET_KEY
    ? { label: "CAPTCHA (Turnstile)", state: "ok", detail: "Switched on for sign-up, password reset and the contact form." }
    : { label: "CAPTCHA (Turnstile)", state: "warning", detail: "Not switched on yet (optional, free). Bots can still try the sign-up and contact forms, but the rate limits slow them.", fix: "Create a free Cloudflare Turnstile site, then add NEXT_PUBLIC_TURNSTILE_SITE_KEY and TURNSTILE_SECRET_KEY in Vercel and redeploy." });

  // Monitoring (phase 5): the same check the uptime monitor reads at /api/health, and recent server errors.
  type Health = { ok: boolean; problems: string[]; details?: Record<string, number> };
  const health: Health | null = secretOk
    ? (((await createAdminClient().rpc("system_health")).data as Health | null) ?? null)
    : null;
  checks.push(!health
    ? { label: "Health check", state: "warning", detail: "Could not run the health check (needs the database server key)." }
    : health.ok
      ? { label: "Health check", state: "ok", detail: `All fine: AI queue, scheduled jobs, error rate and database size (${health.details?.database_mb ?? "?"} MB). The same check answers at /api/health for an uptime monitor.` }
      : { label: "Health check", state: "warning", detail: `Problems: ${health.problems.map((p) => p.replace(/_/g, " ")).join(", ")}. Super admins get a notification once a day per problem.`, fix: "See docs/MONITORING.md for what each problem means and what to do." });
  const { data: bk } = await (await createClient()).rpc("backup_status");
  const backup = (bk ?? {}) as { finished_at?: string; ok?: boolean; tables?: number; table_rows?: number; files?: number; last_ok_at?: string | null };
  const backupAgeH = backup.last_ok_at ? (requestTimeMs() - new Date(backup.last_ok_at).getTime()) / 3.6e6 : Infinity;
  checks.push(!backup.finished_at
    ? { label: "Off-site backup", state: "warning", detail: "Not set up yet. Supabase keeps 7 days of database backups, but not the uploaded files and not outside Supabase.", fix: "Create the private backup repository and its four secrets (docs/RESTORE_RUNBOOK.md, part A)." }
    : backupAgeH <= 36
      ? { label: "Off-site backup", state: "ok", detail: `Last good backup ${formatDate(backup.last_ok_at!)}: ${backup.tables} tables, ${backup.table_rows} rows, ${backup.files} files, restore drill passed.${backup.ok ? "" : " The latest run failed; see the backup repository's Actions tab."}` }
      : { label: "Off-site backup", state: "warning", detail: `No good backup for ${Number.isFinite(backupAgeH) ? Math.round(backupAgeH) + " hours" : "ever"}.`, fix: "Open the backup repository on GitHub -> Actions and read the failed run." });
  const { data: errs } = await (await createClient()).rpc("app_errors_summary", { _days: 7 });
  const errors = (errs ?? { last_hour: 0, groups: [] }) as {
    last_hour: number;
    groups: { fingerprint: string; source: string; route: string | null; route_type: string | null; message: string | null; digest: string | null; n: number; last_seen: string }[];
  };

  const Icon = { ok: CheckCircle2, missing: XCircle, warning: CircleAlert };
  const tone = { ok: "text-primary", missing: "text-danger", warning: "text-warning" };

  return (
    <>
      <PageTitle title="Setup status" description="What is connected and working. Values of keys are never shown." />
      <ul className="divide-y divide-border rounded-xl border border-border">
        {checks.map((c) => {
          const I = Icon[c.state];
          return (
            <li key={c.label} className="flex gap-3 p-4">
              <I className={`mt-0.5 size-5 shrink-0 ${tone[c.state]}`} aria-label={c.state} />
              <div className="text-sm">
                <p className="font-medium text-ink">{c.label}</p>
                <p className="text-muted-foreground">{c.detail}</p>
                {c.fix && c.state !== "ok" ? <p className="mt-1 text-foreground"><span className="font-medium">How to fix:</span> {c.fix}</p> : null}
              </div>
            </li>
          );
        })}
      </ul>
      <section className="mt-6 rounded-xl border border-border p-5">
        <h2 className="font-semibold text-ink">Recent errors (last 7 days)</h2>
        <p className="mt-1 text-sm text-muted-foreground">
          Website errors and blocked browser content, grouped. {errors.last_hour} in the last hour. Nothing personal is stored.
        </p>
        {errors.groups.length === 0 ? (
          <p className="mt-3 text-sm text-foreground">No errors recorded.</p>
        ) : (
          <ul className="mt-3 divide-y divide-border text-sm">
            {errors.groups.map((g) => (
              <li key={`${g.source}-${g.fingerprint}`} className="py-2">
                <p className="font-medium text-ink break-words">{g.message ?? "(no message)"}</p>
                <p className="text-muted-foreground">
                  {g.source === "csp" ? "Browser policy" : `Server ${g.route_type ?? ""}`.trim()} · {g.route ?? "-"} · {g.n} time{g.n === 1 ? "" : "s"} · last {formatDate(g.last_seen)}
                  {g.digest ? ` · ref ${g.digest}` : ""}
                </p>
              </li>
            ))}
          </ul>
        )}
      </section>
      <section className="mt-6 max-w-xl rounded-xl border border-border p-5">
        <h2 className="font-semibold text-ink">Crash reports (Sentry)</h2>
        <p className="mt-1 text-sm text-muted-foreground">
          {process.env.NEXT_PUBLIC_SENTRY_DSN ? "Switched on. Sends one harmless test error from this browser and one from the server, so you can see them arrive in Sentry." : "Switched off in this version of the site (it is on in the live site only)."}
        </p>
        <SentryTest />
      </section>
      {can(user, "ai.run") ? (
        <section className="mt-6 max-w-xl rounded-xl border border-border p-5">
          <h2 className="font-semibold text-ink">Test the AI connection</h2>
          <p className="mt-1 text-sm text-muted-foreground">Sends one tiny request (costs well under one US cent) and shows whether the AI answered.</p>
          <ActionForm action={testAiAction} submitLabel="Test AI" className="mt-3" />
        </section>
      ) : null}
    </>
  );
}
