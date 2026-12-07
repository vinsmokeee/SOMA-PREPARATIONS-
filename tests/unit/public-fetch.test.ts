import { describe, expect, it } from "vitest";
import type { LookupAddress } from "node:dns";
import { publicFetch, publicOnlyLookup } from "@/lib/net/public-fetch";

// DNS rebinding guard: the address is checked by the lookup the connection itself uses.
function run(host: string, all: boolean): Promise<{ err: NodeJS.ErrnoException | null; addr: string | LookupAddress[] }> {
  return new Promise((resolve) => {
    publicOnlyLookup(host, { all } as never, ((err: NodeJS.ErrnoException | null, addr: string | LookupAddress[]) => resolve({ err, addr })) as never);
  });
}

describe("publicOnlyLookup", () => {
  it("refuses a name that resolves to a private address", async () => {
    const r = await run("localhost", false);
    expect(r.err?.message).toBe("Address not public");
  });
  it("refuses it in all-addresses mode too", async () => {
    const r = await run("localhost", true);
    expect(r.err?.message).toBe("Address not public");
  });
  it("refuses literal private addresses", async () => {
    for (const ip of ["127.0.0.1", "10.0.0.1", "192.168.1.1", "169.254.169.254", "::1"]) {
      expect((await run(ip, false)).err?.message, ip).toBe("Address not public");
    }
  });
});

describe("publicFetch", () => {
  it("never connects to a private address", async () => {
    await expect(publicFetch(new URL("https://localhost:9/"), { headers: {}, timeoutMs: 5000 })).rejects.toThrow("Address not public");
  });
  it("refuses plain http", async () => {
    await expect(publicFetch(new URL("http://example.com/"), { headers: {}, timeoutMs: 5000 })).rejects.toThrow("HTTPS only");
  });
});

describe("publicFetch against a local HTTPS server (test-only lookup)", () => {
  it("returns status, headers and the body as a normal Response; does not follow redirects", async () => {
    const { execFileSync } = await import("node:child_process");
    const { mkdtempSync, readFileSync } = await import("node:fs");
    const { tmpdir } = await import("node:os");
    const { join } = await import("node:path");
    const https = await import("node:https");
    const dir = mkdtempSync(join(tmpdir(), "pf-"));
    execFileSync("openssl", ["req", "-x509", "-newkey", "rsa:2048", "-nodes", "-keyout", join(dir, "k.pem"), "-out", join(dir, "c.pem"),
      "-days", "1", "-subj", "/CN=feed.test", "-addext", "subjectAltName=DNS:feed.test"], { stdio: "ignore" });
    const cert = readFileSync(join(dir, "c.pem"), "utf8");
    const server = https.createServer({ key: readFileSync(join(dir, "k.pem")), cert }, (req, res) => {
      if (req.url === "/moved") { res.writeHead(302, { Location: "/feed" }); return res.end(); }
      res.writeHead(200, { "Content-Type": "application/rss+xml", "Set-Cookie": ["a=1", "b=2"] });
      res.end("<rss>ok</rss>");
    });
    await new Promise<void>((r) => server.listen(0, "127.0.0.1", () => r()));
    const port = (server.address() as { port: number }).port;
    const toLocal = ((_h: string, o: { all?: boolean }, cb: (...a: unknown[]) => void) =>
      o.all ? cb(null, [{ address: "127.0.0.1", family: 4 }]) : cb(null, "127.0.0.1", 4)) as never;
    try {
      const ok = await publicFetch(new URL(`https://feed.test:${port}/feed`), { headers: {}, timeoutMs: 5000, lookup: toLocal, ca: cert });
      expect(ok.status).toBe(200);
      expect(ok.headers.get("content-type")).toBe("application/rss+xml");
      expect(await ok.text()).toBe("<rss>ok</rss>");
      const moved = await publicFetch(new URL(`https://feed.test:${port}/moved`), { headers: {}, timeoutMs: 5000, lookup: toLocal, ca: cert });
      expect(moved.status).toBe(302);
      expect(moved.headers.get("location")).toBe("/feed");
    } finally {
      server.close();
    }
  });
});
