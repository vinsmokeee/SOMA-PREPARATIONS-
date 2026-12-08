"use client";

import { useEffect, useState } from "react";
import { usePathname, useRouter, useSearchParams } from "next/navigation";
import { HonestyNote } from "@/components/exam/pause-button";

/** "Please don't cheat" after pausing (founder, 22-23 Nov 2026; 8 Dec 2026: it no longer disappears by itself, so students
 *  have time to read it - it stays until they tap "OK, I understand"). The ?paused=1 flag is removed once it is closed
 *  so a reload does not show it again. */
export function JustPausedNote() {
  const router = useRouter();
  const pathname = usePathname();
  const params = useSearchParams();
  const [open, setOpen] = useState(true);
  useEffect(() => {
    if (open) return;
    const next = new URLSearchParams(params.toString());
    next.delete("paused");
    router.replace(next.size ? `${pathname}?${next}` : pathname, { scroll: false });
  }, [open, params, pathname, router]);
  return open ? <HonestyNote onClose={() => setOpen(false)} /> : null;
}
