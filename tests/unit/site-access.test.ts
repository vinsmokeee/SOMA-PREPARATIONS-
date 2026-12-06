import { describe, expect, it } from "vitest";
import { accessToken, isOpenPath, safeNext, sameToken } from "@/lib/site-access";

describe("private preview mode", () => {
  it("keeps machine endpoints and the gate open", () => {
    expect(isOpenPath("/access")).toBe(true);
    expect(isOpenPath("/api/cron/current-affairs")).toBe(true);
    expect(isOpenPath("/api/payments/webhook/sandbox")).toBe(true);
    expect(isOpenPath("/")).toBe(false);
    expect(isOpenPath("/admin")).toBe(false);
  });
  it("stores a hash, not the code", async () => {
    const t = await accessToken("secret-code");
    expect(t).toMatch(/^[0-9a-f]{64}$/);
    expect(t).not.toContain("secret");
    expect(await accessToken("secret-code")).toBe(t);
  });
  it("only redirects within the site", () => {
    expect(safeNext("/packages")).toBe("/packages");
    expect(safeNext("//evil.example")).toBe("/");
    expect(safeNext("https://evil.example")).toBe("/");
    expect(safeNext("/access")).toBe("/");
    expect(safeNext("/\\evil.example")).toBe("/");
    expect(safeNext("/ok\r\nSet-Cookie: x")).toBe("/");
    expect(safeNext(null)).toBe("/");
  });
  it("keys the cookie with a server secret", async () => {
    const plain = await accessToken("secret-code", "");
    const keyed = await accessToken("secret-code", "server-secret-1");
    expect(keyed).toMatch(/^[0-9a-f]{64}$/);
    expect(keyed).not.toBe(plain);
    expect(await accessToken("secret-code", "server-secret-2")).not.toBe(keyed);
    expect(await accessToken("secret-code", "server-secret-1")).toBe(keyed);
  });
  it("compares cookie values exactly", () => {
    expect(sameToken("abc", "abc")).toBe(true);
    expect(sameToken("abd", "abc")).toBe(false);
    expect(sameToken("ab", "abc")).toBe(false);
    expect(sameToken(undefined, "abc")).toBe(false);
  });
});
