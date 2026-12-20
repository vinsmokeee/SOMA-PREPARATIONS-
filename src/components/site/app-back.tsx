"use client";

import { useEffect, useState } from "react";
import { usePathname, useRouter } from "next/navigation";
import { ChevronLeft } from "lucide-react";
import { isSupabaseConfigured } from "@/lib/env";

/** Public pages the student menu links to. A signed-in student gets a Back button on them (founder, 20 Dec 2026). */
const FROM_MENU = new Set(["/faq", "/contact", "/terms", "/privacy"]);

function home(): string {
  try {
    const s = window.localStorage.getItem("mg_stage");
    return s === "PE" ? "/dashboard/pe" : s === "ME" ? "/dashboard/me" : "/dashboard";
  } catch { return "/dashboard"; }
}

/**
 * These pages have the public header, not the student menu, so a student who opened one from the menu had no way back.
 * Back returns to the page they came from inside Merit Guide, else to their home. Shown only when signed in; it grants nothing.
 */
export function AppBack() {
  const path = usePathname();
  const router = useRouter();
  const [signedIn, setSignedIn] = useState(false);

  useEffect(() => {
    if (!isSupabaseConfigured() || !FROM_MENU.has(path)) return;
    let cancelled = false;
    void import("@/lib/supabase/client").then(({ getBrowserClient }) => {
      const supabase = getBrowserClient();
      if (!supabase || cancelled) return;
      supabase.auth.getSession().then(({ data }) => { if (!cancelled) setSignedIn(Boolean(data.session)); });
    });
    return () => { cancelled = true; };
  }, [path]);

  if (!signedIn || !FROM_MENU.has(path)) return null;

  function go() {
    let fromApp = false;
    try { fromApp = Boolean(document.referrer) && new URL(document.referrer).origin === location.origin && new URL(document.referrer).pathname.startsWith("/dashboard"); } catch { /* ignore */ }
    if (fromApp && window.history.length > 1) router.back();
    else router.push(home());
  }

  return (
    <div className="mx-auto w-full max-w-3xl px-4 pt-4 sm:px-6">
      <button type="button" onClick={go} className="inline-flex h-10 items-center gap-1 rounded-full bg-white pl-2 pr-4 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]">
        <ChevronLeft className="size-5 text-primary" aria-hidden /> Back to my account
      </button>
    </div>
  );
}
