import type { NextConfig } from "next";
import { resolveSentryDsn } from "./src/lib/monitoring/sentry";
import { securityHeaders } from "./src/lib/security-headers";

const sentryDsn = resolveSentryDsn({ NEXT_PUBLIC_SENTRY_DSN: process.env.NEXT_PUBLIC_SENTRY_DSN, VERCEL_ENV: process.env.VERCEL_ENV });

const nextConfig: NextConfig = {
  /* config options here */
  cacheComponents: true,
  // Resolved once here so the browser, the server and the Content-Security-Policy all see the same value.
  env: { NEXT_PUBLIC_SENTRY_DSN: sentryDsn },
  // QR-code images for payment methods are uploaded through a server action (max 2 MB + form overhead).
  experimental: { serverActions: { bodySizeLimit: "3mb" } },
  // Private preview mode: ask search engines not to index anything.
  async headers() {
    const security = securityHeaders({
      supabaseUrl: process.env.NEXT_PUBLIC_SUPABASE_URL,
      isDev: process.env.NODE_ENV === "development",
      enforceCsp: process.env.CSP_ENFORCE === "1",
      turnstile: Boolean(process.env.NEXT_PUBLIC_TURNSTILE_SITE_KEY),
      sentryDsn,
    });
    const rules = [{ source: "/:path*", headers: security }];
    if (process.env.SITE_ACCESS_CODE) rules.push({ source: "/:path*", headers: [{ key: "X-Robots-Tag", value: "noindex, nofollow" }] });
    return rules;
  },
  // Off, so that the Back button can load the whole page behind it beforehand (with it on, only an empty frame is loaded). Ordinary
  // links load the same small frame either way. See docs/PERFORMANCE_AUDIT.md.
  partialPrefetching: false,
  turbopack: {
    rules: {
      "*.css": {
        loaders: ["@tailwindcss/turbopack"],
        as: "*.css",
      },
    },
  },
};

export default nextConfig;
