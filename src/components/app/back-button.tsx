"use client";

import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { ChevronLeft } from "lucide-react";

/** The exam the student was last in (the menu remembers it), else the PE / ME choice. */
function rememberedHome(fallback: string): string {
  try {
    const s = window.localStorage.getItem("mg_stage");
    if (s === "PE") return "/dashboard/pe";
    if (s === "ME") return "/dashboard/me";
  } catch { /* storage blocked: use the fallback */ }
  return fallback;
}

/** "Back": one step back in the student's own clicks (home if there is nowhere to go back to). */
export function BackButton() {
  const router = useRouter();
  const path = usePathname();
  const params = useSearchParams();
  const query = params.toString();
  if (path === "/dashboard") return null;
  // From an exam's home, "back" is the PE / ME choice (not the login page).
  const examHome = (path === "/dashboard/pe" || path === "/dashboard/me") && !query;
  // A paper's page always goes up to the ME papers page. "One step back" is wrong there: after a mock the last page was the
  // results, and the results link back to the paper, so Back looped between the two (founder, 14 Dec 2026).
  const paperPage = /^\/dashboard\/me\/paper\/[^/]+\/?$/.test(path);
  // Paused exam goes up to the exam's home: one step back could be a finished exam, which only leads back here.
  const pausedPage = path === "/dashboard/paused";
  // Results: one step back can be an older result (retry chains) or the exam room, so Back goes up to the exam's home instead.
  const resultsPage = /^\/dashboard\/results\/[^/]+\/?$/.test(path);
  const stageHome = params.get("stage") === "PE" ? "/dashboard/pe" : params.get("stage") === "ME" ? "/dashboard/me" : "/dashboard";
  return (
    <button
      type="button"
      onClick={() => (resultsPage ? router.push(rememberedHome(stageHome)) : paperPage ? router.push("/dashboard/me") : pausedPage ? router.push(stageHome) : examHome ? router.push("/dashboard?choose=1") : window.history.length > 1 ? router.back() : router.push("/dashboard"))}
      className="mb-4 inline-flex h-10 items-center gap-1 rounded-full bg-white pl-2 pr-4 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]"
    >
      <ChevronLeft className="size-5 text-primary" aria-hidden /> Back
    </button>
  );
}
