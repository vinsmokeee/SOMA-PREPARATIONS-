import type { FailureReason } from "./provider";

/**
 * What the AI queue does after a failed call:
 *  - pause: the founder must act (no credit, key rejected). The queue stops, admins are alerted, and the
 *    student's request waits; this try is not counted.
 *  - retry: probably temporary (busy, network, odd output). The request goes back in the queue with a
 *    growing wait, up to the maximum number of tries.
 *  - otherwise the request fails for good and the student's allowance is given back.
 */
export function failureAction(reason: FailureReason): { retry: boolean; pause: string | null } {
  if (reason === "no_credit") return { retry: false, pause: "the AI account has run out of credit" };
  if (reason === "not_configured") return { retry: false, pause: "the AI provider rejected the API key" };
  if (reason === "unavailable" || reason === "error" || reason === "invalid_output") return { retry: true, pause: null };
  return { retry: false, pause: null }; // refused, truncated: another try would give the same result
}
