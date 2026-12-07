import { cspReportRows, recordError } from "@/lib/monitoring/errors";
import { createAdminClient } from "@/lib/supabase/admin";

/** Browsers send Content-Security-Policy reports here. Small bodies only; nothing personal is kept. */
export async function POST(request: Request) {
  if (!process.env.SUPABASE_SECRET_KEY) return new Response(null, { status: 204 });
  const text = await request.text().catch(() => "");
  if (!text || text.length > 16_000) return new Response(null, { status: 204 });
  let body: unknown;
  try {
    body = JSON.parse(text);
  } catch {
    return new Response(null, { status: 204 });
  }
  const db = createAdminClient();
  for (const row of cspReportRows(body).slice(0, 5)) await recordError(db, row);
  return new Response(null, { status: 204 });
}
