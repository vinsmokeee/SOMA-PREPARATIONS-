"use client";

import Link from "next/link";
import { useEffect, useState } from "react";
import { isSupabaseConfigured } from "@/lib/env";
import { Button } from "@/components/ui/button";

/**
 * Header account controls. Runs on the client so public pages stay fully
 * static; it only reflects session state and grants no access by itself.
 * The Supabase browser library (~260 KB) is loaded after the page is up (dynamic import), so it no longer delays
 * the first paint of every public page (performance audit, 1 Dec 2026). What the visitor sees is unchanged.
 */
export function AccountLink({ onNavigate, stacked = false }: { onNavigate?: () => void; stacked?: boolean }) {
  // Without a configured auth service the visitor is always signed out.
  const [signedIn, setSignedIn] = useState<boolean | null>(() => (isSupabaseConfigured() ? null : false));

  useEffect(() => {
    if (!isSupabaseConfigured()) return;
    let cancelled = false;
    let unsubscribe = () => {};
    void import("@/lib/supabase/client").then(({ getBrowserClient }) => {
      const supabase = getBrowserClient();
      if (!supabase || cancelled) return;
      supabase.auth.getSession().then(({ data }) => { if (!cancelled) setSignedIn(Boolean(data.session)); });
      const { data: sub } = supabase.auth.onAuthStateChange((_event, session) => setSignedIn(Boolean(session)));
      unsubscribe = () => sub.subscription.unsubscribe();
    });
    return () => { cancelled = true; unsubscribe(); };
  }, []);

  const wrap = stacked ? "flex flex-col gap-2" : "flex items-center gap-2";

  if (signedIn) {
    return (
      <div className={wrap}>
        <Button asChild size="sm" className={stacked ? "h-11" : undefined}>
          <Link href="/dashboard" onClick={onNavigate}>My dashboard</Link>
        </Button>
      </div>
    );
  }

  return (
    <div className={wrap} aria-busy={signedIn === null}>
      <Button asChild variant="ghost" size="sm" className={stacked ? "h-11 border border-border-strong" : undefined}>
        <Link href="/login" onClick={onNavigate}>Sign in</Link>
      </Button>
      <Button asChild size="sm" className={stacked ? "h-11" : undefined}>
        <Link href="/register" onClick={onNavigate}>Create free account</Link>
      </Button>
    </div>
  );
}
