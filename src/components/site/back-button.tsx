"use client";

import { useRouter } from "next/navigation";
import { ChevronLeft } from "lucide-react";

/** The student's own home (PE or ME, remembered by the app menu), else the dashboard. */
function studentHome(): string {
  try {
    const s = window.localStorage.getItem("mg_stage");
    return s === "PE" ? "/dashboard/pe" : s === "ME" ? "/dashboard/me" : "/dashboard";
  } catch { return "/dashboard"; }
}

/** A quick look at the sign-in cookie, so the tap answers at once (it only decides where Back leads; pages check the sign-in themselves). */
const isSignedIn = () => /(?:^|;\s*)sb-[^=;]*-auth-token(?:\.\d+)?=/.test(document.cookie);

/**
 * The one "Back" button on public pages (FAQ, Contact, Terms, Privacy...).
 * A signed-in student always goes back to their own home, where the app menu is (founder, 20 Dec 2026: "when students click
 * they should return to the menu bar only"). Anyone else goes back to the page they came from (the home page if there is none).
 */
export function SiteBackButton() {
  const router = useRouter();
  function go() {
    if (isSignedIn()) return router.push(studentHome());
    if (window.history.length > 1) return router.back();
    router.push("/");
  }
  return (
    <button
      type="button"
      onClick={go}
      className="inline-flex h-10 items-center gap-1 rounded-full bg-white pl-2 pr-4 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]"
    >
      <ChevronLeft className="size-5 text-primary" aria-hidden /> Back
    </button>
  );
}
