import { connection } from "next/server";
import { createAdminClient } from "@/lib/supabase/admin";

/**
 * Health check for a free uptime monitor: 200 when everything is fine, 503 when there is a problem (the monitor
 * then e-mails the founder). Shows only short problem codes (see docs/MONITORING.md), never numbers or names.
 * The answer is kept for 30 seconds so frequent calls cost almost nothing.
 */
let cached: { at: number; status: number; body: string } | null = null;

export async function GET() {
  await connection(); // always checked at request time, never prerendered at build
  const now = Date.now();
  if (!cached || now - cached.at > 30_000) {
    let status = 200;
    let body: Record<string, unknown>;
    try {
      const { data, error } = await createAdminClient().rpc("system_health");
      if (error || !data) throw new Error("db");
      const h = data as { ok: boolean; problems: string[]; checked_at: string };
      status = h.ok ? 200 : 503;
      body = { status: h.ok ? "ok" : "problem", problems: h.problems, checked_at: h.checked_at };
    } catch {
      status = 503;
      body = { status: "down", problems: ["database_unreachable"], checked_at: new Date(now).toISOString() };
    }
    cached = { at: now, status, body: JSON.stringify(body) };
  }
  return new Response(cached.body, {
    status: cached.status,
    headers: { "Content-Type": "application/json", "Cache-Control": "no-store" },
  });
}
