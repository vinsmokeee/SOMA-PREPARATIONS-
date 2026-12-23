import type { Metadata } from "next";
import { notFound, redirect } from "next/navigation";
import { PaperHome } from "@/components/student/paper-home";
import { can, requireUser } from "@/lib/auth/dal";
import { loadMeProgress } from "@/lib/student/area";
import { loadExamState } from "@/lib/student/exam-state";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "ME paper" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

/** One ME paper of the student's entry: practise, mock paper and progress. ME Premium only. */
export default async function MePaperPage({ params }: { params: Promise<{ paperId: string }> }) {
  const { paperId } = await params;
  const user = await requireUser(`/dashboard/me/paper/${paperId}`);
  const state = await loadExamState(user.id);
  if (!state.premium.ME) redirect("/dashboard/me#join-me");
  if (!state.entry.confirmed && !can(user, "users.manage")) redirect("/dashboard/me"); // confirm the subject first
  const db = await createClient();
  const [progress, { data: limitReached }] = await Promise.all([loadMeProgress(paperId), db.rpc("my_ai_limit_reached")]);
  const paper = progress.find((p) => p.id === paperId);
  if (!paper) notFound();
  return <PaperHome p={paper} aiLimitReached={limitReached === true} />;
}
