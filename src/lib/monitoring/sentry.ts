/**
 * Sentry (browser and server crash reports). Switched ON only when NEXT_PUBLIC_SENTRY_DSN is set; with no DSN
 * nothing is loaded or sent. Privacy rules (the privacy page says the same): no user, cookie, header, IP address,
 * form data, query string, replay or performance data is sent; messages go through `scrub`; breadcrumbs are off.
 */
import { pathOnly, scrub } from "./errors";

type SentryLikeEvent = {
  user?: unknown;
  server_name?: unknown;
  breadcrumbs?: unknown;
  request?: { url?: string; cookies?: unknown; headers?: unknown; data?: unknown; query_string?: unknown; env?: unknown };
  message?: string;
  exception?: { values?: { value?: string }[] };
  extra?: unknown;
  contexts?: Record<string, unknown>;
};

/** Removes everything personal from a Sentry event before it leaves the browser or server. */
export function scrubSentryEvent<T extends SentryLikeEvent>(event: T): T {
  delete event.user;
  delete event.server_name;
  delete event.breadcrumbs;
  delete event.extra;
  if (event.contexts) {
    delete event.contexts.cloud_resource;
    delete event.contexts.culture;
  }
  if (event.request) {
    const url = event.request.url;
    event.request = url ? { url: pathOnly(url) ?? undefined } : {};
  }
  if (event.message) event.message = scrub(event.message);
  for (const v of event.exception?.values ?? []) if (v.value) v.value = scrub(v.value);
  return event;
}

/** Host that Sentry sends to (for the Content-Security-Policy), from the DSN; null when it is missing or invalid. */
export function sentryIngestOrigin(dsn: string | undefined): string | null {
  if (!dsn) return null;
  try {
    const u = new URL(dsn);
    return u.protocol === "https:" ? u.origin : null;
  } catch {
    return null;
  }
}

export function sentryOptions(dsn: string) {
  return {
    dsn,
    sendDefaultPii: false,
    tracesSampleRate: 0,
    // Frequent noise (browser extensions, flaky networks) would use up the free quota.
    sampleRate: 1,
    maxBreadcrumbs: 0,
    beforeSend: <E extends SentryLikeEvent>(event: E): E | null => scrubSentryEvent(event),
    beforeBreadcrumb: () => null,
    // Not needed to find a bug, and they can carry personal data: source lines around the error, values of
    // local variables, the list of installed packages, and the separate session (release health) messages.
    integrations: <I extends { name: string }>(defaults: I[]): I[] => defaults.filter((i) => !["ContextLines", "LocalVariablesAsync", "LocalVariables", "Modules", "ProcessSession", "BrowserSession"].includes(i.name)),
  };
}

/**
 * The Sentry address (DSN) used for a build. A DSN is public by design (every website that uses Sentry shows it),
 * so Merit Guide's own is kept here and used for PRODUCTION builds only; previews, local builds and tests send
 * nothing. To change it set NEXT_PUBLIC_SENTRY_DSN in Vercel; to switch Sentry off set that variable to "off".
 */
export const MERIT_GUIDE_SENTRY_DSN = "https://eaed3911be8246e928a6514e8b4ac6e6@o4512592699588608.ingest.de.sentry.io/4512592737992784";

export function resolveSentryDsn(env: { NEXT_PUBLIC_SENTRY_DSN?: string; VERCEL_ENV?: string }): string {
  const explicit = env.NEXT_PUBLIC_SENTRY_DSN?.trim();
  if (explicit) return explicit.toLowerCase() === "off" ? "" : explicit;
  return env.VERCEL_ENV === "production" ? MERIT_GUIDE_SENTRY_DSN : "";
}
