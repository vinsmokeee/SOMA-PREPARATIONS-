"use client";

import { useRouter } from "next/navigation";
import { ChevronLeft } from "lucide-react";

/** "Back" on public pages: returns to the page the visitor came from (the home page if there is none). */
export function SiteBackButton() {
  const router = useRouter();
  return (
    <button
      type="button"
      onClick={() => (window.history.length > 1 ? router.back() : router.push("/"))}
      className="inline-flex h-10 items-center gap-1 rounded-full bg-white pl-2 pr-4 text-sm font-bold text-ink shadow-sm ring-1 ring-border active:scale-[0.97]"
    >
      <ChevronLeft className="size-5 text-primary" aria-hidden /> Back
    </button>
  );
}
