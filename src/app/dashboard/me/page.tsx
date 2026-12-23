import type { Metadata } from "next";
import { redirect } from "next/navigation";
import { EntryPicker, ExamArea, MeLocked } from "@/components/student/exam-flow";
import { ConfirmSubject } from "@/components/student/confirm-subject";
import { can, requireUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { loadArea, loadMePapers, loadPackage } from "@/lib/student/area";
import { entryComplete, loadExamState } from "@/lib/student/exam-state";

export const metadata: Metadata = { title: "ME" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

const ERRORS: Record<string, string> = {
  locked: "Your ME subject is confirmed and locked. Contact support if it needs correcting.",
  changed: "Your subject changed on another screen. Please check it and confirm again.",
  "not-offered": "Merit Guide does not offer preparation for that entry yet.",
  mismatch: "Please choose again.",
  failed: "Could not save. Please try again.",
};

/** ME: choose your entry; without ME Premium the papers are locked; with it, the ME area. */
export default async function MePage({ searchParams }: PageProps<"/dashboard/me">) {
  const user = await requireUser("/dashboard/me");
  // Staff with two-step login on must enter the code first; otherwise the site would treat them as a locked student.
  if (user.needsTwoStep) redirect("/two-step?next=/dashboard/me");
  const sp = await searchParams;
  const state = await loadExamState(user.id);
  const changing = sp.change === "1";
  const catParam = typeof sp.cat === "string" ? sp.cat : null;
  // A confirmed ME Premium subject is locked: no other subject can be chosen (founder, 22 Nov 2026).
  // Staff accounts (founder's admin account) are never locked: they switch subjects to check every subject's questions.
  const staff = can(user, "users.manage");
  const locked = !staff && Boolean(state.premium.ME) && state.entry.confirmed && entryComplete(state.entry);
  if (!locked && (!entryComplete(state.entry) || changing || catParam)) {
    const db = await createClient();
    const [{ data: categories }, { data: specialisations }, { data: groups }] = await Promise.all([
      db.from("exam_categories").select("id, code, name").eq("is_active", true).eq("is_offered", true).order("sort_order"),
      db.from("specialisations").select("id, name, category_id, sort_order").eq("is_active", true).order("sort_order").order("name"),
      db.from("subject_groups").select("id, name").eq("is_active", true).order("sort_order"),
    ]);
    const cat = catParam;
    const spec = typeof sp.spec === "string" ? sp.spec : null;
    return (
      <EntryPicker
        options={{ categories: categories ?? [], specialisations: specialisations ?? [], groups: groups ?? [] }}
        cat={cat}
        spec={spec}
        error={typeof sp.error === "string" ? ERRORS[sp.error] ?? ERRORS.failed : null}
      />
    );
  }
  // ME is Premium only: without it the student sees their papers locked and Join ME Premium.
  if (!state.premium.ME) {
    const [papers, pkg] = await Promise.all([loadMePapers(state.entry.categoryId), loadPackage("ME")]);
    return <MeLocked entryLabel={state.entry.label} papers={papers} pkg={pkg} />;
  }
  const area = <ExamArea d={{ ...(await loadArea("ME", state)), subjectLocked: !staff && state.entry.confirmed }} />;
  if (!staff && !state.entry.confirmed) {
    // ME Premium, subject chosen but not confirmed: ask once, in a pop-up, before any paper opens.
    return (
      <>
        <div aria-hidden className="pointer-events-none select-none blur-[2px]">{area}</div>
        <ConfirmSubject label={state.entry.label ?? ""} category={state.entry.categoryId ?? ""} specialisation={state.entry.specialisationId ?? ""}
          error={sp.error === "changed" ? ERRORS.changed : sp.error === "failed" ? ERRORS.failed : null} />
      </>
    );
  }
  return area;
}
