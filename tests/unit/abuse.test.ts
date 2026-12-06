import { describe, expect, it, vi } from "vitest";
import { checkRate, rateKey, recordHit } from "@/lib/abuse/rate-limit";
import { RULES, waitMessage } from "@/lib/abuse/rules";
import { verifyTurnstile } from "@/lib/abuse/turnstile";
import { contentSecurityPolicy } from "@/lib/security-headers";

const fakeDb = (reply: { data?: unknown; error?: unknown } | Error) => ({
  rpc: vi.fn(async () => { if (reply instanceof Error) throw reply; return { data: reply.data ?? null, error: reply.error ?? null }; }),
});

describe("rate limits", () => {
  it("stores hashes, never the e-mail or address", () => {
    const k = rateKey("login_fail", "Student@Example.com|203.0.113.7");
    expect(k).toMatch(/^login_fail:[0-9a-f]{32}$/);
    expect(k).not.toContain("example");
    expect(rateKey("login_fail", "student@example.com|203.0.113.7")).toBe(k);   // case-insensitive
  });
  it("asks the database with the rule's limit and window", async () => {
    const db = fakeDb({ data: { allowed: true, retry_after: 0 } });
    expect(await checkRate(db, "forgot_email", "a@b.bt")).toEqual({ allowed: true, retryAfter: 0 });
    expect(db.rpc).toHaveBeenCalledWith("rate_limit_check", expect.objectContaining({ _limit: RULES.forgot_email.limit, _window_seconds: RULES.forgot_email.window, _record: true }));
  });
  it("passes the wait the database reports", async () => {
    const r = await checkRate(fakeDb({ data: { allowed: false, retry_after: 540 } }), "login_fail", "x");
    expect(r).toEqual({ allowed: false, retryAfter: 540 });
    expect(waitMessage(540)).toBe("Too many attempts. Please wait 9 minutes and try again.");
    expect(waitMessage(10)).toBe("Too many attempts. Please wait 1 minute and try again.");
  });
  it("never blocks when the limiter itself fails", async () => {
    expect((await checkRate(fakeDb({ error: { message: "db down" } }), "login_ip", "x")).allowed).toBe(true);
    expect((await checkRate(fakeDb(new Error("network")), "login_ip", "x")).allowed).toBe(true);
    await expect(recordHit(fakeDb(new Error("network")), "login_fail", "x")).resolves.toBeUndefined();
  });
  it("can check without recording (sign-in checks before the attempt, records only failures)", async () => {
    const db = fakeDb({ data: { allowed: true } });
    await checkRate(db, "login_fail", "x", { record: false });
    expect(db.rpc).toHaveBeenCalledWith("rate_limit_check", expect.objectContaining({ _record: false }));
  });
  it("address-based rules are generous because many students share one address", () => {
    expect(RULES.login_ip.limit).toBeGreaterThanOrEqual(100);
    expect(RULES.login_fail.limit).toBeLessThanOrEqual(10);   // per e-mail + address, so one student cannot lock out another
  });
});

describe("Turnstile", () => {
  const form = (token?: string) => { const f = new FormData(); if (token) f.set("cf-turnstile-response", token); return f; };
  it("is off without a secret", async () => { expect(await verifyTurnstile(form(), undefined, { secret: "" })).toBe(true); });
  it("needs an answer once on", async () => { expect(await verifyTurnstile(form(), undefined, { secret: "s" })).toBe(false); });
  it("accepts what Cloudflare accepts and refuses what it refuses", async () => {
    const ok = vi.fn(async () => ({ json: async () => ({ success: true }) }));
    const no = vi.fn(async () => ({ json: async () => ({ success: false }) }));
    expect(await verifyTurnstile(form("tok"), "203.0.113.7", { secret: "s", fetcher: ok })).toBe(true);
    expect(await verifyTurnstile(form("tok"), "203.0.113.7", { secret: "s", fetcher: no })).toBe(false);
    const body = (ok.mock.calls[0] as unknown as [string, { body: URLSearchParams }])[1].body;
    expect(body.get("response")).toBe("tok");
    expect(body.get("remoteip")).toBe("203.0.113.7");
  });
  it("does not lock students out when Cloudflare is unreachable", async () => {
    const down = vi.fn(async () => { throw new Error("offline"); });
    expect(await verifyTurnstile(form("tok"), undefined, { secret: "s", fetcher: down })).toBe(true);
  });
  it("only opens the Content-Security-Policy to Cloudflare when switched on", () => {
    const off = contentSecurityPolicy("https://x.supabase.co", false);
    const on = contentSecurityPolicy("https://x.supabase.co", false, false, true);
    expect(off).not.toContain("cloudflare");
    expect(on).toContain("script-src 'self' 'unsafe-inline' https://challenges.cloudflare.com");
    expect(on).toContain("frame-src https://challenges.cloudflare.com");
  });
});
