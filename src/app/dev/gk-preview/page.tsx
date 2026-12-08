import type { Metadata } from "next";
import { readFileSync } from "node:fs";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { GkAdminView, type GkAdminRow } from "@/components/admin/gk-admin-view";
import { GkStudentView } from "@/components/student/gk-view";
import type { GkNote } from "@/lib/gk";

export const metadata: Metadata = { title: "General knowledge preview", robots: { index: false } };
export const instant = false;

type Raw = { scope: "Bhutan" | "World"; topic: GkNote["topic"]; fact: string; explanation: string; source_title: string; source_url: string; confidence: string; note: string };

/** Development-only preview of the General knowledge screens with the round-1 draft notes (SOMA_PUBLIC_DATA=fixture only). */
export default async function GkPreviewPage({ searchParams }: PageProps<"/dev/gk-preview">) {
  await connection();
  if (process.env.SOMA_PUBLIC_DATA !== "fixture") notFound();
  const sp = await searchParams;
  const raw = JSON.parse(readFileSync("scripts/me/session-tools/gk_round1.json", "utf8")) as Raw[];
  const topic = typeof sp.topic === "string" ? sp.topic : "";
  const scope = typeof sp.scope === "string" ? sp.scope : "";
  if (sp.view === "admin") {
    const rows: GkAdminRow[] = raw.filter((n) => !topic || n.topic === topic).slice(0, 4).map((n, i) => ({ id: `r${i}`, scope: n.scope, topic: n.topic, fact: n.fact, explanation: n.explanation, source_title: n.source_title, source_url: n.source_url, ai_review: { confidence: n.confidence, note: n.note } }));
    return <main id="main" className="mx-auto max-w-3xl p-4 sm:p-6"><GkAdminView status="draft" topic={topic} by={{ draft: raw.length }} list={rows} topicCount={raw.filter((n) => !topic || n.topic === topic).length} base="/dev/gk-preview" /></main>;
  }
  const notes: GkNote[] = raw.map((n, i) => ({ id: `n${i}`, scope: n.scope, topic: n.topic, fact: n.fact, explanation: n.explanation, source_title: n.source_title, source_url: n.source_url }));
  return <main id="main" className="mx-auto max-w-3xl p-4 sm:p-6"><GkStudentView locked={sp.view === "locked"} notes={notes.slice(0, 40)} topic={topic} scope={scope} base="/dev/gk-preview" /></main>;
}
