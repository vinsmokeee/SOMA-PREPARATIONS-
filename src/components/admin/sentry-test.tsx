"use client";

import { useState } from "react";
import { sentryServerTestAction } from "@/app/admin/status/actions";

/** Sends one harmless test error from the browser and one from the server, to prove Sentry is connected. */
export function SentryTest() {
  const [busy, setBusy] = useState(false);
  const [lines, setLines] = useState<string[]>([]);

  async function run() {
    setBusy(true);
    setLines([]);
    const out: string[] = [];
    try {
      if (!process.env.NEXT_PUBLIC_SENTRY_DSN) {
        out.push("Sentry is switched off in this version of the site.");
      } else {
        const Sentry = await import("@sentry/nextjs");
        if (!Sentry.getClient()) {
          out.push("Browser: Sentry has not started yet. Wait a few seconds and try again.");
        } else {
          Sentry.captureException(new Error("Sentry test from Admin > Status (browser). Safe to ignore."));
          const ok = await Sentry.flush(3000);
          out.push(ok ? "Browser test error sent." : "Browser test error could not be delivered (an ad blocker can cause this).");
        }
        const server = await sentryServerTestAction();
        out.push(`Server: ${server.message}`);
        if (out.every((l) => !/could not|not started|did not|switched off/.test(l))) out.push("Now open Sentry > Issues. Both should appear within a minute.");
      }
    } catch {
      out.push("The test failed to run.");
    }
    setLines(out);
    setBusy(false);
  }

  return (
    <div className="mt-3 space-y-3">
      <button type="button" onClick={run} disabled={busy} className="inline-flex h-10 items-center rounded-lg bg-primary px-4 text-sm font-medium text-primary-foreground hover:bg-primary-hover disabled:opacity-60">
        {busy ? "Sending…" : "Send test error"}
      </button>
      {lines.length ? <ul className="space-y-1 text-sm text-foreground" role="status">{lines.map((l) => <li key={l}>{l}</li>)}</ul> : null}
    </div>
  );
}
