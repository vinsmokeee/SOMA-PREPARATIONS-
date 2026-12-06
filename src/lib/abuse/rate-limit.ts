import "server-only";
import { createHash } from "node:crypto";
import { headers } from "next/headers";
import { createAdminClient } from "@/lib/supabase/admin";
import { RULES, type RuleName } from "./rules";

type Rpc = { rpc: (fn: string, args: Record<string, unknown>) => PromiseLike<{ data: unknown; error: unknown }> };
export type RateResult = { allowed: boolean; retryAfter: number };
const OPEN: RateResult = { allowed: true, retryAfter: 0 };

/** Keys are hashes: no e-mail addresses or network addresses are stored. */
export function rateKey(rule: RuleName, subject: string): string {
  return `${rule}:${createHash("sha256").update(subject.trim().toLowerCase()).digest("hex").slice(0, 32)}`;
}

/**
 * Asks the database whether one more attempt is allowed. Fails OPEN: if the limiter cannot be reached, nobody is
 * blocked (a broken limiter must never lock real students out). In log mode the database always allows.
 */
export async function checkRate(db: Rpc, rule: RuleName, subject: string, opts: { record?: boolean } = {}): Promise<RateResult> {
  try {
    const r = RULES[rule];
    const { data, error } = await db.rpc("rate_limit_check", {
      _rule: rule, _key: rateKey(rule, subject), _limit: r.limit, _window_seconds: r.window, _record: opts.record ?? true,
    });
    if (error || !data) return OPEN;
    const d = data as { allowed?: boolean; retry_after?: number };
    return { allowed: d.allowed !== false, retryAfter: Number(d.retry_after ?? 0) };
  } catch {
    return OPEN;
  }
}

export async function recordHit(db: Rpc, rule: RuleName, subject: string): Promise<void> {
  try {
    await db.rpc("rate_limit_record", { _key: rateKey(rule, subject) });
  } catch {
    // never block on a monitoring failure
  }
}

function adminDb(): Rpc | null {
  if (!process.env.SUPABASE_SECRET_KEY) return null;
  try {
    return createAdminClient() as unknown as Rpc;
  } catch {
    return null;
  }
}

/** The visitor's network address as set by the host (Vercel overwrites x-forwarded-for with the real one). */
export async function clientIp(): Promise<string> {
  try {
    const h = await headers();
    return (h.get("x-forwarded-for")?.split(",")[0] ?? h.get("x-real-ip") ?? "unknown").trim() || "unknown";
  } catch {
    return "unknown";
  }
}

export async function rateCheck(rule: RuleName, subject: string, opts: { record?: boolean } = {}): Promise<RateResult> {
  const db = adminDb();
  return db ? checkRate(db, rule, subject, opts) : OPEN;
}

export async function rateRecord(rule: RuleName, subject: string): Promise<void> {
  const db = adminDb();
  if (db) await recordHit(db, rule, subject);
}
