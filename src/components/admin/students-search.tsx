"use client";

import { useRouter } from "next/navigation";
import { useEffect, useRef, useState, useTransition } from "react";
import { Search, X } from "lucide-react";

/** Live search for the Students list (founder, 12 Dec 2026): the list updates while typing; emptying the box shows everyone again. */
export function StudentsSearch({ q, plan, base, className }: { q: string; plan: string; base: string; className?: string }) {
  const router = useRouter();
  const [value, setValue] = useState(q);
  const [pending, start] = useTransition();
  const last = useRef(q);

  const go = (next: string) => {
    const text = next.trim();
    if (text === last.current) return;
    last.current = text;
    const p = new URLSearchParams({ plan });
    if (text) p.set("q", text);
    start(() => router.replace(`${base}?${p.toString()}`, { scroll: false }));
  };

  // Search shortly after the person stops typing.
  useEffect(() => {
    const t = setTimeout(() => go(value), 250);
    return () => clearTimeout(t);
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [value]);

  return (
    <form role="search" className="mt-5" onSubmit={(e) => { e.preventDefault(); go(value); }}>
      <div className={className}>
        <button type="submit" aria-label="Search" className="grid size-11 shrink-0 place-items-center rounded-full text-[#2b2f55] hover:bg-white/60"><Search className="size-5" aria-hidden /></button>
        <input value={value} onChange={(e) => setValue(e.target.value)} placeholder="Search by name or ID" aria-label="Search students by name or ID number" enterKeyHint="search" autoComplete="off" autoCapitalize="off"
          className="h-full min-w-0 flex-1 bg-transparent text-base text-[#0f1330] outline-none placeholder:text-[#7b7fa0]" />
        {value ? (
          <button type="button" aria-label="Clear the search and show all students" onClick={() => { setValue(""); go(""); }} className="grid size-9 shrink-0 place-items-center rounded-full bg-white/70 text-[#2b2f55] hover:bg-white">
            <X className="size-4" aria-hidden />
          </button>
        ) : null}
        {pending ? <span className="sr-only" role="status">Searching…</span> : null}
      </div>
    </form>
  );
}
