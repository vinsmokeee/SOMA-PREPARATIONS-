"use client";

import { useState } from "react";
import { Alert } from "@/components/ui/alert";
import { Button } from "@/components/ui/button";
import { Input } from "@/components/ui/input";
import { getBrowserClient } from "@/lib/supabase/client";

export function TwoStepCodeForm({ next }: { next: string }) {
  const [code, setCode] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);

  async function submit(e: React.FormEvent) {
    e.preventDefault();
    setError(null);
    const sb = getBrowserClient();
    if (!sb) return setError("Sign-in is not available right now.");
    setBusy(true);
    try {
      const { data, error: listError } = await sb.auth.mfa.listFactors();
      const factor = data?.totp?.[0];
      if (listError || !factor) return setError("No two-step login was found on this account. Please sign in again.");
      const { error: verifyError } = await sb.auth.mfa.challengeAndVerify({ factorId: factor.id, code: code.trim() });
      if (verifyError) return setError("That code did not work. Check that it is the Merit Guide code and try the newest one.");
      window.location.assign(next);
    } finally {
      setBusy(false);
    }
  }

  return (
    <form onSubmit={submit} className="space-y-4">
      {error ? <Alert tone="danger">{error}</Alert> : null}
      <Input aria-label="6-digit code" inputMode="numeric" autoComplete="one-time-code" pattern="[0-9]{6}" maxLength={6} required
        value={code} onChange={(e) => setCode(e.target.value.replace(/\D/g, ""))} className="h-12 text-center text-2xl tracking-[0.4em]" />
      <Button type="submit" size="lg" className="w-full" disabled={busy || code.length !== 6}>{busy ? "Checking…" : "Continue"}</Button>
      <p className="text-xs text-muted-foreground">Lost your phone? Your codes are in the Passwords app on your other Apple devices. If you have none, ask the developer to switch two-step login off for your account.</p>
    </form>
  );
}
