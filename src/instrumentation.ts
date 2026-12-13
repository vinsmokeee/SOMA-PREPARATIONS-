import type { Instrumentation } from "next";

/** Starts Sentry on the server only when a DSN is set (see src/lib/monitoring/sentry.ts). */
export async function register() {
  const dsn = process.env.NEXT_PUBLIC_SENTRY_DSN;
  if (!dsn || process.env.NEXT_RUNTIME !== "nodejs") return;
  try {
    const Sentry = await import("@sentry/nextjs");
    const { sentryOptions } = await import("@/lib/monitoring/sentry");
    Sentry.init(sentryOptions(dsn));
  } catch {
    // monitoring must never break the server
  }
}

/** Records server errors in the database (Admin > Status > Recent errors). Never throws. */
export const onRequestError: Instrumentation.onRequestError = async (err, request, context) => {
  if (process.env.NEXT_PUBLIC_SENTRY_DSN && process.env.NEXT_RUNTIME === "nodejs") {
    try {
      const Sentry = await import("@sentry/nextjs");
      Sentry.captureRequestError(err, request, context);
    } catch {
      // ignore
    }
  }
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
