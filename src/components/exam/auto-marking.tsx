"use client";

import { useEffect, useRef } from "react";
import { useRouter } from "next/navigation";
import { startAttemptMarkingAction } from "@/app/dashboard/written/actions";

/**
 * Automatic marking on the results page (founder, 14 Dec 2026). Puts the student's ready written answers in the AI queue
 * once, then refreshes the page every few seconds while answers are being marked, so the total appears by itself.
 * Stops refreshing after 15 minutes (anything left is finished by the scheduler and shows on the next visit).
 */
export function AutoMarking({ attemptId, start, watch }: { attemptId: string; start: boolean; watch: boolean }) {
  const router = useRouter();
  const started = useRef(false);

  useEffect(() => {
    if (!start || started.current) return;
    started.current = true;
    void startAttemptMarkingAction(attemptId).then(() => router.refresh());
  }, [attemptId, start, router]);

  useEffect(() => {
    if (!watch) return;
    const until = Date.now() + 15 * 60 * 1000;
    const t = window.setInterval(() => {
      if (Date.now() > until) { window.clearInterval(t); return; }
      if (document.visibilityState === "visible") router.refresh();
    }, 5000);
    return () => window.clearInterval(t);
  }, [watch, router]);

  return null;
}
