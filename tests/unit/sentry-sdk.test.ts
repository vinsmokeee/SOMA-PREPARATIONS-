// @vitest-environment node
import { describe, expect, it } from "vitest";
import { sentryOptions } from "@/lib/monitoring/sentry";

describe("Sentry SDK with our options (no network)", () => {
  it("sends one scrubbed event and nothing personal", async () => {
    const Sentry = await import("@sentry/nextjs");
    const sent: string[] = [];
    Sentry.init({
      ...sentryOptions("https://key@o1.ingest.de.sentry.io/2"),
      release: "test-release", // a release switches session messages on, as on GitHub and Vercel
      transport: () => ({ send: async (env: unknown) => { sent.push(JSON.stringify(env)); return {}; }, flush: async () => true }),
    });
    Sentry.setUser({ id: "u1", email: "jigme@example.bt", ip_address: "1.2.3.4" });
    Sentry.captureException(new Error("Login failed for jigme@example.bt (CID 12345678901)"));
    await Sentry.flush(2000);
    const all = sent.join("\n");
    const env = JSON.parse(sent[sent.length - 1]) as [unknown, [[{ type: string }, Record<string, unknown>]]];
    const event = env[1][0][1] as { user?: unknown; exception: { values: { value: string; stacktrace?: { frames: Record<string, unknown>[] } }[] } };
    expect(event.exception.values[0].value).toBe("Login failed for [email] (CID [number])");
    expect(event.user).toBeUndefined();
    expect(all).not.toContain("1.2.3.4");
    expect(all).not.toContain('"type":"session"');
    expect(all).not.toContain("u1");
    expect(all).not.toContain('"modules"');
    // no source lines or local variables around the error
    for (const f of event.exception.values[0].stacktrace?.frames ?? []) {
      expect(f).not.toHaveProperty("context_line");
      expect(f).not.toHaveProperty("vars");
    }
  });
});
