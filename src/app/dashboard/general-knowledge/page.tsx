import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { requireUser } from "@/lib/auth/dal";
import { GK_TOPICS, type GkNote } from "@/lib/gk";
import { createClient } from "@/lib/supabase/server";
import { cn } from "@/lib/utils";

export const metadata: Metadata = { title: "General knowledge" };

export default async function GeneralKnowledgePage({ searchParams }: PageProps<"/dashboard/general-knowledge">) {
  await requireUser("/dashboard/general-knowledge");
  const sp = await searchParams;
  const topic = GK_TOPICS.find((t) => t[0] === sp.topic)?.[0] ?? "";
  const scope = sp.scope === "Bhutan" || sp.scope === "World" ? sp.scope : "";
  const db = await createClient();
  const { data, error } = await db.rpc("gk_notes_for_me");
  const res = (data ?? { locked: true, notes: [] }) as { locked: boolean; notes: GkNote[] };
  const notes = res.notes.filter((n) => (!topic || n.topic === topic) && (!scope || n.scope === scope));
  const href = (t: string, s: string) => `/dashboard/general-knowledge?${new URLSearchParams({ ...(t ? { topic: t } : {}), ...(s ? { scope: s } : {}) }).toString()}`;
  const chip = (on: boolean) => cn("rounded-full border px-3 py-1.5 text-sm font-medium", on ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted");
  return (
    <>
      <PageTitle title="General knowledge" description="Short facts about Bhutan and the world, each with a one-line reason. Read a few every day." />
      {error ? <Alert tone="danger">The notes could not be loaded. Please try again.</Alert> : null}
      {res.locked ? (
        <Alert tone="info">General knowledge notes are part of ME Premium. <Link href="/dashboard/subscription" className="font-semibold underline">See ME Premium</Link></Alert>
      ) : (
        <>
          <nav className="mb-3 flex flex-wrap gap-2" aria-label="Topic">
            <Link href={href("", scope)} className={chip(!topic)}>All</Link>
            {GK_TOPICS.map(([k, l]) => <Link key={k} href={href(k, scope)} className={chip(topic === k)}>{l}</Link>)}
          </nav>
          <nav className="mb-6 flex flex-wrap gap-2" aria-label="Bhutan or world">
            <Link href={href(topic, "")} className={chip(!scope)}>Bhutan and world</Link>
            <Link href={href(topic, "Bhutan")} className={chip(scope === "Bhutan")}>Bhutan</Link>
            <Link href={href(topic, "World")} className={chip(scope === "World")}>World</Link>
          </nav>
          {notes.length === 0 ? <p className="text-sm text-muted-foreground">New notes appear here once they have been checked by a person.</p> : null}
          <ul className="space-y-3">
            {notes.map((n) => (
              <li key={n.id} className="rounded-xl border border-border p-4">
                <div className="flex flex-wrap items-center gap-2"><Badge tone="solid">{n.scope}</Badge><Badge>{GK_TOPICS.find((t) => t[0] === n.topic)?.[1]}</Badge></div>
                <p className="mt-2 font-semibold text-ink">{n.fact}</p>
                <p className="mt-1 text-[15px] leading-relaxed text-muted-foreground">{n.explanation}</p>
              </li>
            ))}
          </ul>
        </>
      )}
    </>
  );
}
