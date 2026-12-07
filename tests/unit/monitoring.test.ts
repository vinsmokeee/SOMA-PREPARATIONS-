import { beforeEach, describe, expect, it, vi } from "vitest";
import { cspReportRows, pathOnly, recordError, scrub, serverErrorRow } from "@/lib/monitoring/errors";
import { contentSecurityPolicy } from "@/lib/security-headers";

const rpc = vi.fn();
vi.mock("@/lib/supabase/admin", () => ({ createAdminClient: () => ({ rpc }) }));
vi.mock("next/server", () => ({ connection: async () => {} }));

describe("error recording keeps nothing personal", () => {
  it("masks e-mails, tokens, keys and long numbers", () => {
    const s = scrub("user a.b+c@mail.bt failed with eyJhbGc.eyJzdWIi.sig9 key sk-ant-abcdefghijk phone 17123456");
    expect(s).not.toMatch(/mail\.bt|eyJ|sk-ant|17123456/);
    expect(s).toContain("[email]");
    expect(scrub("x".repeat(900))).toHaveLength(500);
  });
  it("keeps only the path, never the query string", () => {
    expect(pathOnly("/auth/callback?code=secret#t")).toBe("/auth/callback");
    expect(pathOnly(undefined)).toBeNull();
  });
  it("builds a server error row and skips redirects / not found", () => {
    const row = serverErrorRow(new TypeError("boom for a@b.bt"), { path: "/x?token=1", method: "POST" }, { routeType: "action", routePath: "/dashboard/[id]" });
    expect(row).toMatchObject({ _source: "server", _route: "/dashboard/[id]", _method: "POST", _route_type: "action", _message: "TypeError: boom for [email]" });
    expect(serverErrorRow(Object.assign(new Error("r"), { digest: "NEXT_REDIRECT;replace;/" }), undefined, undefined)).toBeNull();
    expect(serverErrorRow(Object.assign(new Error("n"), { digest: "NEXT_HTTP_ERROR_FALLBACK;404" }), undefined, undefined)).toBeNull();
    expect(serverErrorRow("plain", { path: "/a?b=c" }, undefined)?._route).toBe("/a");
  });
  it("reads both CSP report formats, origin only", () => {
    const old = cspReportRows({ "csp-report": { "document-uri": "https://site.bt/exam?id=9", "violated-directive": "script-src 'self'", "blocked-uri": "https://evil.example/x.js?u=me" } });
    expect(old).toEqual([expect.objectContaining({ _source: "csp", _route: "/exam", _message: "script-src blocked https://evil.example" })]);
    const neu = cspReportRows([{ type: "csp-violation", body: { documentURL: "https://site.bt/", effectiveDirective: "img-src", blockedURL: "inline" } }, { type: "other" }]);
    expect(neu).toHaveLength(1);
    expect(cspReportRows("junk")).toEqual([]);
    expect(cspReportRows(Array(50).fill({ type: "csp-violation", body: {} }))).toHaveLength(10);
  });
  it("recording never throws", async () => {
    await expect(recordError({ rpc: () => { throw new Error("down"); } }, { _source: "server", _route: null, _method: null, _route_type: null, _digest: null, _message: null })).resolves.toBeUndefined();
  });
  it("the CSP sends reports to the site", () => {
    expect(contentSecurityPolicy("https://p.supabase.co", false)).toContain("report-uri /api/csp-report");
  });
});

describe("/api/health", () => {
  beforeEach(() => { vi.resetModules(); rpc.mockReset(); });
  it("200 when fine, codes only", async () => {
    rpc.mockResolvedValue({ data: { ok: true, problems: [], checked_at: "t", details: { database_mb: 1 } }, error: null });
    const { GET } = await import("@/app/api/health/route");
    const r = await GET();
    expect(r.status).toBe(200);
    const body = await r.json();
    expect(body).toEqual({ status: "ok", problems: [], checked_at: "t" });
    expect(r.headers.get("cache-control")).toBe("no-store");
  });
  it("503 with problem codes, and down when the database fails; cached for 30 s", async () => {
    rpc.mockResolvedValue({ data: { ok: false, problems: ["ai_paused"], checked_at: "t" }, error: null });
    let { GET } = await import("@/app/api/health/route");
    expect((await GET()).status).toBe(503);
    await GET();
    expect(rpc).toHaveBeenCalledTimes(1);
    vi.resetModules();
    rpc.mockResolvedValue({ data: null, error: { message: "x" } });
    ({ GET } = await import("@/app/api/health/route"));
    const r = await GET();
    expect(r.status).toBe(503);
    expect((await r.json()).problems).toEqual(["database_unreachable"]);
  });
});
