import { checkSchedulerToken } from "@/lib/cron/auth";
import { runAiWorker } from "@/lib/ai/worker";

// Two AI tries of at most 2 minutes each fit in this limit.
export const maxDuration = 300;

/** Called by the database scheduler (Supabase Cron) every minute, only while AI work is waiting. */
export async function POST(request: Request) {
  const denied = await checkSchedulerToken(request);
  if (denied) return denied;
  const result = await runAiWorker();
  return Response.json(result);
}
