import type { Instrumentation } from "next";

/** Records server errors in the database (Admin > Status > Recent errors). Never throws. */
export const onRequestError: Instrumentation.onRequestError = async (err, request, context) => {
  if (process.env.NEXT_RUNTIME !== "nodejs" || !process.env.SUPABASE_SECRET_KEY) return;
  try {
    const { serverErrorRow, recordError } = await import("@/lib/monitoring/errors");
    const row = serverErrorRow(err, request, context);
    if (!row) return;
    const { createAdminClient } = await import("@/lib/supabase/admin");
    await recordError(createAdminClient(), row);
  } catch {
    // ignore: monitoring must never break a page
  }
};
