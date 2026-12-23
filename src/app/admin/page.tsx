import type { Metadata } from "next";
import { Suspense } from "react";
import Link from "next/link";
import { CheckCircle2, Circle } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import { EditorProgressCard, type EditorProgress } from "@/components/admin/editor-progress";
import { Alert } from "@/components/ui/alert";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { can, requirePermission } from "@/lib/auth/dal";
import { computeFunds, type FundsData } from "@/lib/ai/funds";
import { formatUsd } from "@/lib/ai/prices";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "Administration" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

type Counts = Record<"students" | "staff" | "questions_published" | "questions_in_review" | "source_documents" | "messages_new" | "orders_awaiting", number>;

/** The heaviest figures on this page: they arrive on their own, so nothing else waits for them. */
async function EditorProgressSection() {
  const { data } = await (await createClient()).rpc("admin_editor_progress");
  return <EditorProgressCard p={(data ?? null) as EditorProgress | null} />;
}

export default async function AdminOverview() {
  const user = await requirePermission("admin.access");
  const supabase = await createClient();
  const [{ data, error }, unverified, { data: online }, { data: subs }, { data: fundsData }, { data: cycleRows }] = await Promise.all([
    supabase.rpc("admin_overview_counts"),
    supabase.from("exam_papers").select("id", { count: "exact", head: true }).eq("verification_status", "unverified"),
    supabase.rpc("admin_online_now"),
    supabase.rpc("admin_subscriber_counts"),
    can(user, "ai.run") ? supabase.rpc("admin_ai_funds") : Promise.resolve({ data: null }),
    supabase.from("exam_cycles").select("name, pe_date, me_start_date, me_end_date").order("year", { ascending: false }).limit(1),
  ]);
  const cyc = cycleRows?.[0] ?? null;
  const missingDates = cyc ? ([["PE date", cyc.pe_date], ["ME starts", cyc.me_start_date], ["ME ends", cyc.me_end_date]] as [string, string | null][]).filter(([, v]) => !v).map(([k]) => k) : [];
  const funds = fundsData ? computeFunds(fundsData as FundsData) : null;
  const live = (online ?? null) as { online_15m: number; today: number; week: number } | null;
  const sub = (subs ?? null) as { pe: number; me: number } | null;
  const counts = (data ?? null) as Counts | null;

  const stats: [string, number | string | undefined, string?][] = [
    ["Students (free and subscribed)", counts?.students, "/admin/students"],
    ["Students online now (last 15 min)", live?.online_15m],
    ...(can(user, "ai.run") ? ([["AI funds left (estimate)", funds ? formatUsd(Math.max(funds.remaining, 0)) : "Not recorded", "/admin/ai-spend"]] as [string, string | number | undefined, string?][]) : []),
    ["Students active in 24 hours", live?.today],
    ["Students active in 7 days", live?.week],
    ["Published questions", counts?.questions_published],
    ["Questions awaiting review", counts?.questions_in_review],
    ["Recorded RCSC documents", counts?.source_documents],
    ["New support messages", counts?.messages_new, "/admin/messages"],
    ["Payments awaiting verification", counts?.orders_awaiting],
  ];

  // The real launch list (kept in step with docs/LAUNCH_CHECKLIST.md; Claude ticks the manual items when the founder finishes them).
  const inReview = counts?.questions_in_review ?? 0;
  const checklist: { done: boolean; label: string; href?: string; group: string }[] = [
    { group: "Payments", done: Boolean(cyc && missingDates.length === 0), label: "Exam dates set: PE date, ME starts, ME ends (from the RCSC announcement)", href: "/admin/exam-structure" },
    { group: "Questions", done: (unverified.count ?? 0) === 0, label: "All examination papers verified against an RCSC source", href: "/admin/exam-structure" },
    { group: "Questions", done: (counts?.questions_published ?? 0) > 0 && inReview === 0, label: `Every question reviewed and published (${inReview.toLocaleString("en")} still waiting)`, href: "/admin/questions?status=awaiting_review" },
    { group: "Questions", done: true, label: "10 fresh mocks for every ME paper of every subject (all written; editors still check them)", href: "/admin/exams" },
    { group: "Plans and money", done: true, label: "Supabase Pro plan (daily backups, no pausing)" },
    { group: "Plans and money", done: false, label: "Vercel Pro plan on launch day (before the first payment)" },
    { group: "Plans and money", done: false, label: "Supabase size: stay on Micro, go straight to XL when online-now nears 400 or before the exam weeks, then repeat the load test" },
    { group: "Plans and money", done: false, label: "AI: real answer test, spend limit raised, auto-reload ON at launch", href: "/admin/ai-spend" },
    { group: "Domain and e-mail", done: false, label: "Buy the domain and connect it in Vercel" },
    { group: "Domain and e-mail", done: false, label: "Own e-mail sender (Brevo or Resend) and test sign-up and password reset" },
    { group: "Payments", done: false, label: "Payment gateway (after talking to the bank)" },
    { group: "Payments", done: false, label: "Package prices and access periods confirmed", href: "/admin/packages" },
    { group: "Payments", done: false, label: "One real QR payment tested from start to finish", href: "/admin/commerce" },
    { group: "Legal", done: true, label: "Approve the terms, privacy notice and disclaimer" },
    { group: "Launch day", done: false, label: "Test on an iPhone and an Android phone with a student account" },
    { group: "Launch day", done: false, label: "Remove test accounts and test orders" },
    { group: "Launch day", done: false, label: "Remove the private access code (SITE_ACCESS_CODE) to open the site" },
  ];
  const doneCount = checklist.filter((c) => c.done).length;
  const groups = [...new Set(checklist.map((c) => c.group))];

  return (
    <>
      <PageTitle title={`Good day${user.fullName ? `, ${user.fullName.split(" ")[0]}` : ""}`} description="Overview of the Merit Guide platform." />
      {error ? <Alert tone="danger" className="mb-6">Overview figures could not be loaded.</Alert> : null}
      {cyc && missingDates.length ? (
        <Alert tone="warning" className="mb-6">
          <strong>{cyc.name}: exam dates not set</strong> ({missingDates.join(", ")}). Add them in <Link href="/admin/exam-structure" className="underline">Exam structure</Link> when RCSC announces them. The PE lock, package dates and the student data deletion date all depend on them.
        </Alert>
      ) : null}
      <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {stats.slice(0, 1).map(([label, value, href]) => {
          const body = (
            <Card className="h-full transition-colors hover:border-border-strong">
              <CardHeader>
                <p className="text-sm text-muted-foreground">{label}</p>
                <p className="text-3xl font-semibold tabular-nums text-ink">{value ?? "—"}</p>
                {href ? <p className="text-sm font-medium text-primary">See all students →</p> : null}
              </CardHeader>
            </Card>
          );
          return href ? <Link key={label} href={href}>{body}</Link> : <div key={label}>{body}</div>;
        })}
      </div>
      <div className="mt-4 grid grid-cols-2 gap-4 lg:grid-cols-3">
        {([["PE subscribers", sub?.pe], ["ME subscribers", sub?.me]] as [string, number | undefined][]).map(([label, value]) => (
          <Link key={label} href="/admin/commerce?tab=subscriptions">
            <Card className="h-full transition-colors hover:border-border-strong">
              <CardHeader>
                <p className="text-sm text-muted-foreground">{label}</p>
                <p className="text-3xl font-semibold tabular-nums text-ink">{value ?? "—"}</p>
                              </CardHeader>
            </Card>
          </Link>
        ))}
      </div>
      <div className="mt-4 grid gap-4 sm:grid-cols-2 lg:grid-cols-3">
        {stats.slice(1).map(([label, value, href]) => {
          const body = (
            <Card className="h-full transition-colors hover:border-border-strong">
              <CardHeader>
                <p className="text-sm text-muted-foreground">{label}</p>
                <p className="text-3xl font-semibold tabular-nums text-ink">{value ?? "—"}</p>
              </CardHeader>
            </Card>
          );
          return href ? <Link key={label} href={href}>{body}</Link> : <div key={label}>{body}</div>;
        })}
      </div>
      {can(user, "users.manage") ? <Suspense fallback={<div className="mt-8 h-64 animate-pulse rounded-xl bg-muted" role="status" aria-label="Loading editor progress" />}><EditorProgressSection /></Suspense> : null}
      <Card className="mt-8">
        <CardHeader>
          <CardTitle>Launch checklist ({doneCount} of {checklist.length} done)</CardTitle>
        </CardHeader>
        <CardContent>
          {groups.map((g) => (
            <div key={g} className="mb-5 last:mb-0">
              <p className="mb-2 text-xs font-semibold uppercase tracking-wide text-muted-foreground">{g}</p>
              <ul className="space-y-3">
                {checklist.filter((c) => c.group === g).map((c) => (
                  <li key={c.label} className="flex items-start gap-3 text-[15px]">
                    {c.done ? <CheckCircle2 className="mt-0.5 size-4 shrink-0 text-primary" aria-label="Done" /> : <Circle className="mt-0.5 size-4 shrink-0 text-subtle" aria-label="To do" />}
                    {c.href ? <Link href={c.href} className="hover:text-primary">{c.label}</Link> : <span>{c.label}</span>}
                  </li>
                ))}
              </ul>
            </div>
          ))}
        </CardContent>
      </Card>
    </>
  );
}
