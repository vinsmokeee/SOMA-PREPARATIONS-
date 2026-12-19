"use client";

import { useEffect, useRef } from "react";
import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { ChevronLeft } from "lucide-react";
import { backTarget, type BackStage } from "@/lib/student/back-target";

function remembered(): BackStage {
  try {
    const s = window.localStorage.getItem("mg_stage");
    return s === "PE" || s === "ME" ? s : null;
  } catch { return null; /* storage blocked */ }
}

/**
 * "Back": goes UP to the page's parent where there is one, else one step back in the student's own clicks.
 * It never leaves Merit Guide: if the student has not clicked through any earlier page here (opened from a
 * link, or refreshed), "one step back" would leave the site, so it goes to the exam's home instead.
 */
export function BackButton() {
  const router = useRouter();
  const path = usePathname();
  const params = useSearchParams();
  const query = params.toString();
  // Pages the student has opened in this visit before the current one (the shell stays mounted while they click around).
  const depth = useRef(0);
  const last = useRef(path);
  useEffect(() => {
    if (last.current !== path) { depth.current += 1; last.current = path; }
  }, [path]);

  const q = params.get("stage");
  const stage: BackStage = q === "PE" || q === "ME" ? q : null;
  const target = backTarget(path, stage ?? remembered(), query.length > 0);
  if (target.kind === "none") return null;

  function go() {
    const t = backTarget(path, stage ?? remembered(), query.length > 0);
    if (t.kind === "go") return router.push(t.href);
    if (depth.current > 0 && window.history.length > 1) {
      depth.current -= 1;
      return router.back();
    }
    const s = stage ?? remembered();
    router.push(s === "PE" ? "/dashboard/pe" : s === "ME" ? "/dashboard/me" : "/dashboard");
  }

  return (
    <button
      type="button"
      onClick={go}
      className="mb-4 inline-flex h-10 items-center gap-1 rounded-full bg-white pl-2 pr-4 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]"
    >
      <ChevronLeft className="size-5 text-primary" aria-hidden /> Back
    </button>
  );
}
