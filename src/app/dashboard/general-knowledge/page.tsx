import type { Metadata } from "next";
import { GkStudentView } from "@/components/student/gk-view";
import { requireUser } from "@/lib/auth/dal";
import { GK_TOPICS, type GkNote } from "@/lib/gk";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "General knowledge" };

export default async function GeneralKnowledgePage({ searchParams }: PageProps<"/dashboard/general-knowledge">) {
  await requireUser("/dashboard/general-knowledge");
  const sp = await searchParams;
  const topic = GK_TOPICS.find((t) => t[0] === sp.topic)?.[0] ?? "";
  const scope = sp.scope === "Bhutan" || sp.scope === "World" ? sp.scope : "";
  const db = await createClient();
  const { data, error } = await db.rpc("gk_notes_for_me");
  const res = (data ?? { locked: true, notes: [] }) as { locked: boolean; notes: GkNote[] };
  return <GkStudentView locked={res.locked} notes={res.notes} topic={topic} scope={scope} error={Boolean(error)} />;
}
