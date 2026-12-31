import { describe, expect, it, vi } from "vitest";

const writes: { table: string; op: string; value: unknown }[] = [];
let calls = 0;

/** A stand-in database: one new article waiting for triage, the pipeline switched on. */
function query(table: string) {
  let op = "select";
  const rows: Record<string, unknown> = {
    app_settings: { value: { enabled: true, daily_budget_usd: 1.5 } },
    ca_articles: [{ id: "a1", title: "News", snippet: null, published_at: null, ca_sources: { name: "Paper" } }],
    user_roles: [{ user_id: "admin-1" }],
    ca_runs: { id: "run-1" },
  };
  const q: Record<string, unknown> = {};
  for (const m of ["select", "eq", "gt", "gte", "lt", "lte", "in", "is", "not", "or", "order", "limit", "neq"]) q[m] = () => q;
  for (const m of ["insert", "update", "upsert", "delete"]) q[m] = (value: unknown) => { op = m; writes.push({ table, op: m, value }); return q; };
  const result = (one: boolean) => {
    if (table === "ca_runs" && op === "select") return { data: [], error: null };
    const data = rows[table] ?? (one ? null : []);
    return { data: one && Array.isArray(data) ? (data[0] ?? null) : data, error: null, count: 0 };
  };
  q.single = q.maybeSingle = () => Promise.resolve(result(true));
  q.then = (resolve: (v: unknown) => unknown) => resolve(result(false));
  return q;
}

vi.mock("server-only", () => ({}));
vi.mock("@/lib/supabase/admin", () => ({ createAdminClient: () => ({ from: query, rpc: async () => ({ data: null, error: null }) }) }));
vi.mock("@/lib/ai", () => ({
  estimateCost: () => 0,
  getAiProvider: () => ({ model: "m", generateStructured: async () => { calls++; return { ok: false, reason: "no_credit", message: "The AI account has run out of credit." }; } }),
}));

describe("current affairs when the AI credit finishes", () => {
  it("stops asking the AI, switches itself off and tells the admin", async () => {
    const { runPipeline } = await import("@/lib/ca/pipeline");
    const r = await runPipeline({ trigger: "schedule" });
    expect(calls).toBe(1);
    expect(writes).toContainEqual({ table: "app_settings", op: "update", value: { value: { enabled: false, daily_budget_usd: 1.5 } } });
    expect(writes.find((w) => w.table === "notifications")?.value).toMatchObject({ user_id: "admin-1", title: "Current affairs is paused" });
    expect(JSON.stringify(r)).toContain("switched itself off");
  });
});
