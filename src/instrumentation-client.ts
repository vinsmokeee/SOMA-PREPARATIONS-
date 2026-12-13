// Browser crash reports to Sentry. Nothing is loaded unless NEXT_PUBLIC_SENTRY_DSN is set at build time, so the
// student pages stay as light as before. See src/lib/monitoring/sentry.ts for the privacy rules.
const dsn = process.env.NEXT_PUBLIC_SENTRY_DSN;

if (dsn) {
  void import("@sentry/nextjs")
    .then(async (Sentry) => {
      const { sentryOptions } = await import("@/lib/monitoring/sentry");
      Sentry.init(sentryOptions(dsn));
    })
    .catch(() => {
      // monitoring must never break a page
    });
}
