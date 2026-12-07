import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";
import { EditorProgressCard, type EditorProgress } from "@/components/admin/editor-progress";

export const metadata: Metadata = { title: "Editor progress preview", robots: { index: false } };
export const instant = false;

const SAMPLE: EditorProgress = {
  desks: [
    { desk: "dzongkha", name: "Dzongkha", review: 1900, flagged: 40, needs_answers: 12, verified: 150, published: 600, total: 2650 },
    { desk: "english", name: "English", review: 2300, flagged: 5, needs_answers: 0, verified: 420, published: 1380, total: 4100 },
    { desk: "pe", name: "PE (Preliminary Examination)", review: 2500, flagged: 23, needs_answers: 0, verified: 0, published: 750, total: 3250 },
    { desk: "drungtsho", name: "Drungtsho (Traditional Medicine)", review: 700, flagged: 700, needs_answers: 0, verified: 0, published: 0, total: 700 },
  ],
  editors: [
    { email: "english.editor@example.com", desk: "english", reviewed: 540, reviewed_7d: 120, last_at: "2026-12-07T10:00:00Z" },
    { email: "pe.editor@example.com", desk: "pe", reviewed: 0, reviewed_7d: 0, last_at: null },
  ],
  no_desk_waiting: 25903,
};

/** Development-only preview of the editor progress card with sample numbers (SOMA_PUBLIC_DATA=fixture only). */
export default async function EditorProgressPreview() {
  await connection();
  if (process.env.SOMA_PUBLIC_DATA !== "fixture") notFound();
  return <div className="mx-auto max-w-2xl px-4 py-6"><EditorProgressCard p={SAMPLE} full /></div>;
}
