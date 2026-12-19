export type PStage = "PE" | "ME";

/** The exams a student may practise: only the ones they have started (staff may check both). */
export function allowedStages(started: Record<PStage, boolean>, staff: boolean): PStage[] {
  return (["PE", "ME"] as const).filter((s) => staff || started[s]);
}

/** The exam to show: the requested one if allowed, else the exam they last used, else their first allowed one; null if none. */
export function practiceStage(requested: unknown, allowed: PStage[], lastStage: PStage | null): PStage | null {
  if ((requested === "PE" || requested === "ME") && allowed.includes(requested)) return requested;
  if (lastStage && allowed.includes(lastStage)) return lastStage;
  return allowed[0] ?? null;
}
