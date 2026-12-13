import type { NextConfig } from "next";
import { securityHeaders } from "./src/lib/security-headers";

const nextConfig: NextConfig = {
  /* config options here */
  cacheComponents: true,
  // QR-code images for payment methods are uploaded through a server action (max 2 MB + form overhead).
  experimental: { serverActions: { bodySizeLimit: "3mb" } },
  // Private preview mode: ask search engines not to index anything.
  async headers() {
    const security = securityHeaders({
      supabaseUrl: process.env.NEXT_PUBLIC_SUPABASE_URL,
      isDev: process.env.NODE_ENV === "development",
      enforceCsp: process.env.CSP_ENFORCE === "1",
      turnstile: Boolean(process.env.NEXT_PUBLIC_TURNSTILE_SITE_KEY),
      sentryDsn: process.env.NEXT_PUBLIC_SENTRY_DSN,
    });
    const rules = [{ source: "/:path*", headers: security }];
    if (process.env.SITE_ACCESS_CODE) rules.push({ source: "/:path*", headers: [{ key: "X-Robots-Tag", value: "noindex, nofollow" }] });
    return rules;
  },
  partialPrefetching: true,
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
