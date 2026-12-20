"use client";

import { useCallback, useEffect, useState } from "react";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { getBrowserClient } from "@/lib/supabase/client";

type Setup = { factorId: string; qr: string; secret: string; uri: string };

/** Two-step login (authenticator codes) for staff accounts, on the Security page (7 Dec 2026). */
export function TwoStepCard() {
  const [state, setState] = useState<"loading" | "off" | "on" | "unavailable">("loading");
  const [codeEntered, setCodeEntered] = useState(false);
  const [setup, setSetup] = useState<Setup | null>(null);
  const [code, setCode] = useState("");
  const [msg, setMsg] = useState<{ tone: "danger" | "success"; text: string } | null>(null);
  const [busy, setBusy] = useState(false);

  const load = useCallback(async () => {
    const sb = getBrowserClient();
    if (!sb) return setState("unavailable");
    const [{ data, error }, aal] = await Promise.all([sb.auth.mfa.listFactors(), sb.auth.mfa.getAuthenticatorAssuranceLevel()]);
    if (error) return setState("unavailable");
    setState((data?.totp?.length ?? 0) > 0 ? "on" : "off");
    setCodeEntered(aal.data?.currentLevel === "aal2");
  }, []);

  useEffect(() => { void Promise.resolve().then(load); }, [load]);

  async function start() {
    const sb = getBrowserClient();
    if (!sb) return;
    setBusy(true); setMsg(null);
    try {
      // Clear any unfinished earlier set-up first.
      const { data: list } = await sb.auth.mfa.listFactors();
      for (const f of list?.all ?? []) if (f.status !== "verified") await sb.auth.mfa.unenroll({ factorId: f.id });
      const { data, error } = await sb.auth.mfa.enroll({ factorType: "totp", friendlyName: `Merit Guide ${new Date().toISOString().slice(0, 16)}`, issuer: "Merit Guide" });
      if (error || !data) return setMsg({ tone: "danger", text: "Two-step login could not be started. Please try again later." });
      setSetup({ factorId: data.id, qr: data.totp.qr_code, secret: data.totp.secret, uri: data.totp.uri });
    } finally { setBusy(false); }
  }

  async function confirm(e: React.FormEvent) {
    e.preventDefault();
    const sb = getBrowserClient();
    if (!sb || !setup) return;
    setBusy(true); setMsg(null);
    try {
      const { error } = await sb.auth.mfa.challengeAndVerify({ factorId: setup.factorId, code: code.trim() });
      if (error) return setMsg({ tone: "danger", text: "That code did not work. Use the newest Merit Guide code and try again." });
      setSetup(null); setCode("");
      setMsg({ tone: "success", text: "Two-step login is on. From now on the admin area asks for a code after your password." });
      await load();
    } finally { setBusy(false); }
  }

  async function turnOff() {
    const sb = getBrowserClient();
    if (!sb || !window.confirm("Turn off two-step login? Anyone with your password could then open the admin area.")) return;
    setBusy(true); setMsg(null);
    try {
      const { data } = await sb.auth.mfa.listFactors();
      for (const f of data?.all ?? []) {
        const { error } = await sb.auth.mfa.unenroll({ factorId: f.id });
        if (error) return setMsg({ tone: "danger", text: "It could not be turned off. Enter your code (open any admin page) and try again." });
      }
      await sb.auth.refreshSession();
      setMsg({ tone: "success", text: "Two-step login is off." });
      await load();
    } finally { setBusy(false); }
  }

  return (
    <section aria-labelledby="mfa-h" className="max-w-md rounded-xl border border-border p-5">
      <h2 id="mfa-h" className="text-lg font-semibold">Two-step login {state === "on" ? <Badge tone="green">On</Badge> : state === "off" ? <Badge tone="warning">Off</Badge> : null}</h2>
      <p className="mt-1 text-sm text-muted-foreground">For staff accounts. After your password, the admin area asks for a 6-digit code from your phone, so a stolen password alone is not enough.</p>
      {msg ? <Alert tone={msg.tone} className="mt-3">{msg.text}</Alert> : null}
      {state === "unavailable" ? <p className="mt-3 text-sm">Not available right now. Please try again later.</p> : null}
      {state === "off" && !setup ? <Button className="mt-4" onClick={start} disabled={busy}>{busy ? "Starting…" : "Turn on two-step login"}</Button> : null}
      {setup ? (
        <form onSubmit={confirm} className="mt-4 space-y-3 text-sm">
          <p><strong>1.</strong> On this iPhone: tap the button below and choose to add the code to <strong>Passwords</strong>. On a computer: scan the picture with your phone camera.</p>
          <Button asChild variant="secondary"><a href={setup.uri}>Add to Passwords on this phone</a></Button>
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src={setup.qr} alt="Two-step login set-up code" width={180} height={180} className="rounded-lg border border-border keep-white bg-white p-2" />
          <p className="text-xs text-muted-foreground">Or type this set-up key: <code className="break-all font-mono text-ink">{setup.secret}</code></p>
          <p><strong>2.</strong> Enter the 6-digit code that appears for Merit Guide:</p>
          <Input aria-label="6-digit code" inputMode="numeric" autoComplete="one-time-code" pattern="[0-9]{6}" maxLength={6} required
            value={code} onChange={(e) => setCode(e.target.value.replace(/\D/g, ""))} className="h-11 text-center text-xl tracking-[0.4em]" />
          <Button type="submit" disabled={busy || code.length !== 6}>{busy ? "Checking…" : "Confirm and turn on"}</Button>
        </form>
      ) : null}
      {state === "on" ? (
        <div className="mt-4 space-y-2 text-sm">
          <p>Codes come from the Passwords app (they also appear on your other Apple devices signed in to the same Apple ID).</p>
          {codeEntered ? <Button variant="secondary" onClick={turnOff} disabled={busy}>Turn off</Button>
            : <p className="text-xs text-muted-foreground">To turn it off, first enter your code (open any admin page).</p>}
        </div>
      ) : null}
    </section>
  );
}
