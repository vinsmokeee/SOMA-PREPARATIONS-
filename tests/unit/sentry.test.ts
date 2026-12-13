import { describe, expect, it } from "vitest";
import { scrubSentryEvent, sentryIngestOrigin, sentryOptions } from "@/lib/monitoring/sentry";
import { contentSecurityPolicy, securityHeaders } from "@/lib/security-headers";

describe("scrubSentryEvent", () => {
  it("removes user, cookies, headers, query strings, breadcrumbs and masks messages", () => {
    const event = scrubSentryEvent({
      user: { id: "u1", email: "a@b.bt", ip_address: "1.2.3.4" },
      server_name: "host",
      breadcrumbs: [{ message: "click" }],
      extra: { answer: "secret" },
      request: { url: "https://x.bt/exam/5?token=abc#frag", cookies: { a: "b" }, headers: { cookie: "c" }, data: "x", query_string: "token=abc" },
      message: "failed for jigme@example.bt id 12345678901",
      exception: { values: [{ value: "bad id 12345678901 for jigme@example.bt" }] },
    });
    const json = JSON.stringify(event);
    expect(event.user).toBeUndefined();
    expect(event.breadcrumbs).toBeUndefined();
    expect(event.request).toEqual({ url: "/exam/5" });
    expect(json).not.toContain("jigme@example.bt");
    expect(json).not.toContain("12345678901");
    expect(json).not.toContain("token=abc");
    expect(json).not.toContain("secret");
  });
  it("beforeSend returns the scrubbed event and breadcrumbs are dropped", () => {
    const o = sentryOptions("https://k@o1.ingest.de.sentry.io/2");
    expect(o.sendDefaultPii).toBe(false);
    expect(o.tracesSampleRate).toBe(0);
    expect(o.beforeBreadcrumb()).toBeNull();
    expect(o.beforeSend({ user: { id: "x" } })?.user).toBeUndefined();
  });
});

describe("Sentry in the Content-Security-Policy", () => {
  it("reads the host from the DSN and ignores bad or missing ones", () => {
    expect(sentryIngestOrigin("https://abc123@o1.ingest.de.sentry.io/456")).toBe("https://o1.ingest.de.sentry.io");
    expect(sentryIngestOrigin("http://k@host/1")).toBeNull();
    expect(sentryIngestOrigin("nonsense")).toBeNull();
    expect(sentryIngestOrigin(undefined)).toBeNull();
  });
  it("allows the Sentry host only when a DSN is set", () => {
    const off = contentSecurityPolicy("https://p.supabase.co", false);
    expect(off).not.toContain("sentry");
    const on = securityHeaders({ supabaseUrl: "https://p.supabase.co", isDev: false, enforceCsp: true, sentryDsn: "https://k@o1.ingest.de.sentry.io/2" });
    const csp = on.find((h) => h.key === "Content-Security-Policy")!.value;
    expect(csp).toContain("connect-src 'self' https://p.supabase.co wss://p.supabase.co https://o1.ingest.de.sentry.io");
    expect(csp).not.toContain("k@");
  });
});

import { MERIT_GUIDE_SENTRY_DSN, resolveSentryDsn } from "@/lib/monitoring/sentry";

describe("resolveSentryDsn", () => {
  it("is on for production builds only", () => {
    expect(resolveSentryDsn({ VERCEL_ENV: "production" })).toBe(MERIT_GUIDE_SENTRY_DSN);
    expect(resolveSentryDsn({ VERCEL_ENV: "preview" })).toBe("");
    expect(resolveSentryDsn({})).toBe("");
  });
  it("an explicit value wins, and 'off' switches it off", () => {
    expect(resolveSentryDsn({ NEXT_PUBLIC_SENTRY_DSN: "https://k@o9.ingest.de.sentry.io/1", VERCEL_ENV: "production" })).toBe("https://k@o9.ingest.de.sentry.io/1");
    expect(resolveSentryDsn({ NEXT_PUBLIC_SENTRY_DSN: "off", VERCEL_ENV: "production" })).toBe("");
  });
  it("the built-in address is a valid https Sentry address", () => {
    expect(sentryIngestOrigin(MERIT_GUIDE_SENTRY_DSN)).toBe("https://o4512592699588608.ingest.de.sentry.io");
  });
});
