"use client";

import Script from "next/script";

/**
 * Cloudflare Turnstile (free CAPTCHA). Shows nothing until NEXT_PUBLIC_TURNSTILE_SITE_KEY is set on the host.
 * The widget adds a hidden "cf-turnstile-response" field to the surrounding form; the server checks it
 * (src/lib/abuse/turnstile.ts, needs TURNSTILE_SECRET_KEY).
 */
export function Turnstile() {
  const siteKey = process.env.NEXT_PUBLIC_TURNSTILE_SITE_KEY;
  if (!siteKey) return null;
  return (
    <>
      <Script src="https://challenges.cloudflare.com/turnstile/v0/api.js" strategy="afterInteractive" />
      <div className="cf-turnstile" data-sitekey={siteKey} data-theme="light" />
    </>
  );
}
