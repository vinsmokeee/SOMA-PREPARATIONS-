import "server-only";
import type { PracticeOptions, Performance } from "@/lib/analytics";
import { createClient } from "@/lib/supabase/server";

type Stage = "PE" | "ME";

/**
 * Loads the signed-in student's analytics and the practice options of the given stages (default both).
 * Pages pass only the stage they show: each stage's options cost a database pass over the question bank.
 */
export async function loadLearningData(stages: readonly Stage[] = ["PE", "ME"]) {
  const db = await createClient();
  const want = (s: Stage) => stages.includes(s);
  const [perf, pe, me] = await Promise.all([
    db.rpc("my_performance", { _stage: null }),
    want("PE") ? db.rpc("practice_options", { _stage: "PE" }) : Promise.resolve({ data: null }),
    want("ME") ? db.rpc("practice_options", { _stage: "ME" }) : Promise.resolve({ data: null }),
  ]);
  return {
    performance: (perf.data ?? null) as Performance | null,
    options: { PE: (pe.data ?? undefined) as PracticeOptions | undefined, ME: (me.data ?? undefined) as PracticeOptions | undefined },
    error: Boolean(perf.error),
  };
}
