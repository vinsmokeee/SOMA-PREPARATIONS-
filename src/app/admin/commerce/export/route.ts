import { getActionUser, can } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

/** CSV exports for records and offline backups (staff with payments.verify; read as the user, RLS applies). */
const csv = (rows: Record<string, unknown>[]) => {
  if (!rows.length) return "";
  const cols = Object.keys(rows[0]);
  const cell = (v: unknown) => {
    const s = v === null || v === undefined ? "" : typeof v === "object" ? JSON.stringify(v) : String(v);
    const safe = /^[=+\-@\t\r]/.test(s) ? `'${s}` : s; // no spreadsheet formulas
    return /[",\n]/.test(safe) ? `"${safe.replace(/"/g, '""')}"` : safe;
  };
  return [cols.join(","), ...rows.map((r) => cols.map((c) => cell(r[c])).join(","))].join("\n");
};

type Page = PromiseLike<{ data: unknown[] | null; error: { message: string } | null }>;
const MAX_ROWS = 100_000;

/** Reads every row in pages (the API returns at most 1,000 rows per request, the students list 200), up to MAX_ROWS. */
async function readAll(pageSize: number, fetchPage: (from: number, to: number) => Page): Promise<{ rows: Record<string, unknown>[]; truncated: boolean }> {
  const rows: Record<string, unknown>[] = [];
  for (let from = 0; from < MAX_ROWS; from += pageSize) {
    const { data, error } = await fetchPage(from, from + pageSize - 1);
    if (error) throw new Error(error.message);
    rows.push(...((data ?? []) as Record<string, unknown>[]));
    if (!data || data.length < pageSize) return { rows, truncated: false };
  }
  return { rows, truncated: true };
}

export async function GET(request: Request) {
  const user = await getActionUser();
  if (!can(user, "payments.verify")) return new Response("Not allowed", { status: 403 });
  const type = new URL(request.url).searchParams.get("type");
  const db = await createClient();
  let result: { rows: Record<string, unknown>[]; truncated: boolean };
  try {
    if (type === "orders")
      result = await readAll(1000, (a, b) => db.from("orders").select("reference, status, kind, amount, subtotal, discount, provider, created_at, paid_at, user_id, package_id").order("created_at").order("id").range(a, b));
    else if (type === "transactions")
      result = await readAll(1000, (a, b) => db.from("payment_transactions").select("id, order_id, provider, provider_ref, payer_reference, amount, status, failure_reason, reviewed_by, reviewed_at, review_note, created_at").order("created_at").order("id").range(a, b));
    else if (type === "subscriptions")
      result = await readAll(1000, (a, b) => db.from("entitlements").select("id, user_id, package_id, status, source, starts_at, ends_at, status_reason, created_at").order("created_at").order("id").range(a, b));
    else if (type === "students") {
      result = await readAll(200, (a) => db.rpc("admin_list_users", { _search: null, _limit: 200, _offset: a }));
      const seen = new Set<unknown>();
      result.rows = result.rows.filter((r) => (seen.has(r.id) ? false : (seen.add(r.id), true)));
    } else return new Response("Unknown export", { status: 400 });
  } catch {
    return new Response("The export could not be read. Please try again.", { status: 500 });
  }
  const day = new Date().toISOString().slice(0, 10);
  return new Response(csv(result.rows), {
    headers: {
      "Content-Type": "text/csv; charset=utf-8",
      "Content-Disposition": `attachment; filename="soma-${type}-${day}.csv"`,
      "Cache-Control": "no-store",
      ...(result.truncated ? { "X-Soma-Export-Truncated": String(MAX_ROWS) } : {}),
    },
  });
}
