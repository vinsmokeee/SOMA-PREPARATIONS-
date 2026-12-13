/**
 * Security headers sent with every page (production readiness, Dec 2026).
 *
 * The Content-Security-Policy starts in REPORT-ONLY mode: browsers report what
 * it would block but block nothing, so no page can break. It is switched to
 * enforcing (CSP_ENFORCE=1) only after the reports show nothing legitimate is
 * blocked. Next.js inline bootstrap scripts need 'unsafe-inline' without nonces
 * (nonces would disable the cached/prerendered pages); the policy still blocks
 * plugins, foreign form targets, <base> hijacking, framing and unknown hosts.
 */
import { sentryIngestOrigin } from "./monitoring/sentry";

export type HeaderPair = { key: string; value: string };

export function contentSecurityPolicy(supabaseUrl: string | undefined, isDev: boolean, upgradeInsecure = false, turnstile = false, sentryOrigin: string | null = null): string {
  let supabase = "";
  let supabaseWs = "";
  try {
    if (supabaseUrl) {
      const u = new URL(supabaseUrl);
      supabase = u.origin;
      supabaseWs = `wss://${u.host}`;
    }
  } catch {
    // invalid URL: leave Supabase out (the site would not work anyway)
  }
  const directives = [
    "default-src 'self'",
    `script-src 'self' 'unsafe-inline'${isDev ? " 'unsafe-eval'" : ""}${turnstile ? " https://challenges.cloudflare.com" : ""}`,
    "style-src 'self' 'unsafe-inline'",
    `img-src 'self' data: blob: ${supabase}`.trim(),
    "font-src 'self' data:",
    `connect-src 'self' ${supabase} ${supabaseWs}${turnstile ? " https://challenges.cloudflare.com" : ""}${sentryOrigin ? ` ${sentryOrigin}` : ""}`.replace(/\s+/g, " ").trim(),
    // Cloudflare Turnstile (CAPTCHA) shows its check in a frame; only allowed when it is switched on.
    ...(turnstile ? ["frame-src https://challenges.cloudflare.com"] : []),
    "media-src 'self' blob:",
    "worker-src 'self' blob:",
    "manifest-src 'self'",
    "object-src 'none'",
    "base-uri 'self'",
    "form-action 'self'",
    "frame-ancestors 'none'",
    // Browsers send what the policy blocks (or would block) here; recorded in Admin > Status > Recent errors.
    "report-uri /api/csp-report",
  ];
  // Browsers ignore this directive in a report-only policy, so it is only sent once enforcing.
  if (upgradeInsecure && !isDev) directives.push("upgrade-insecure-requests");
  return directives.join("; ");
}

export function securityHeaders(opts: { supabaseUrl?: string; isDev: boolean; enforceCsp: boolean; turnstile?: boolean; sentryDsn?: string }): HeaderPair[] {
  const csp = contentSecurityPolicy(opts.supabaseUrl, opts.isDev, opts.enforceCsp, opts.turnstile, sentryIngestOrigin(opts.sentryDsn));
  return [
    { key: opts.enforceCsp ? "Content-Security-Policy" : "Content-Security-Policy-Report-Only", value: csp },
    { key: "Strict-Transport-Security", value: "max-age=63072000; includeSubDomains" },
    { key: "X-Frame-Options", value: "DENY" },
    { key: "X-Content-Type-Options", value: "nosniff" },
    { key: "Referrer-Policy", value: "strict-origin-when-cross-origin" },
    // The answer-sheet camera uses a file input (capture="environment"), which needs no camera permission.
    { key: "Permissions-Policy", value: "camera=(), microphone=(), geolocation=(), payment=(), usb=(), interest-cohort=()" },
  ];
}
