import { describe, expect, it } from "vitest";
import { contentSecurityPolicy, securityHeaders } from "@/lib/security-headers";

const url = "https://abc123.supabase.co";

describe("security headers", () => {
  it("starts the content policy in report-only mode", () => {
    const h = securityHeaders({ supabaseUrl: url, isDev: false, enforceCsp: false });
    expect(h.map((x) => x.key)).toContain("Content-Security-Policy-Report-Only");
    expect(h.map((x) => x.key)).not.toContain("Content-Security-Policy");
    expect(securityHeaders({ supabaseUrl: url, isDev: false, enforceCsp: true }).map((x) => x.key)).toContain("Content-Security-Policy");
  });
  it("sends the standard protections", () => {
    const h = Object.fromEntries(securityHeaders({ supabaseUrl: url, isDev: false, enforceCsp: false }).map((x) => [x.key, x.value]));
    expect(h["Strict-Transport-Security"]).toMatch(/max-age=\d+/);
    expect(h["X-Frame-Options"]).toBe("DENY");
    expect(h["X-Content-Type-Options"]).toBe("nosniff");
    expect(h["Referrer-Policy"]).toBe("strict-origin-when-cross-origin");
    expect(h["Permissions-Policy"]).toContain("camera=()");
  });
  it("allows Supabase for data and images, nothing else foreign", () => {
    const csp = contentSecurityPolicy(url, false);
    expect(csp).toContain(`connect-src 'self' ${url} wss://abc123.supabase.co`);
    expect(csp).toContain(`img-src 'self' data: blob: ${url}`);
    expect(csp).toContain("object-src 'none'");
    expect(csp).toContain("frame-ancestors 'none'");
    expect(csp).not.toContain("unsafe-eval");
    expect(contentSecurityPolicy(url, true)).toContain("unsafe-eval");
    expect(csp).not.toContain("upgrade-insecure-requests");
    expect(contentSecurityPolicy(url, false, true)).toContain("upgrade-insecure-requests");
  });
  it("survives a missing or broken Supabase URL", () => {
    expect(contentSecurityPolicy(undefined, false)).toContain("connect-src 'self'");
    expect(contentSecurityPolicy("not a url", false)).toContain("connect-src 'self'");
  });
});
