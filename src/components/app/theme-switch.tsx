"use client";

import { useEffect, useState } from "react";
import { Monitor, Moon, Sun } from "lucide-react";
import { THEME_KEY, normaliseTheme, resolveTheme, type ThemePref } from "@/lib/theme";
import { cn } from "@/lib/utils";

function apply(pref: ThemePref) {
  const dark = resolveTheme(pref, new Date().getHours()) === "dark";
  document.documentElement.setAttribute("data-theme", dark ? "dark" : "light");
}

const options: { value: ThemePref; label: string; Icon: typeof Sun }[] = [
  { value: "light", label: "Light", Icon: Sun },
  { value: "dark", label: "Dark", Icon: Moon },
  { value: "auto", label: "Auto", Icon: Monitor },
];

/** Light / Dark / Auto choice. Saved in this browser; Auto is light by day (6 am to 6 pm) and dark at night. */
export function ThemeSwitch({ className }: { className?: string }) {
  const [pref, setPref] = useState<ThemePref>("light");

  useEffect(() => {
    let saved: ThemePref = "light";
    try { saved = normaliseTheme(localStorage.getItem(THEME_KEY)); } catch { /* private mode: stay on Light */ }
    // eslint-disable-next-line react-hooks/set-state-in-effect -- read the saved choice once after mount
    setPref(saved);
  }, []);

  useEffect(() => {
    if (pref !== "auto") return;
    // Auto follows the clock: look again every minute (and when the phone wakes up) so it switches at 6 am / 6 pm.
    const on = () => apply("auto");
    const t = window.setInterval(on, 60_000);
    document.addEventListener("visibilitychange", on);
    return () => { window.clearInterval(t); document.removeEventListener("visibilitychange", on); };
  }, [pref]);

  function choose(next: ThemePref) {
    setPref(next);
    try { localStorage.setItem(THEME_KEY, next); } catch { /* ignore */ }
    apply(next);
  }

  return (
    <div className={className}>
      <p className="mb-1.5 text-xs font-semibold text-muted-foreground">Screen colour</p>
      <div role="radiogroup" aria-label="Screen colour" className="grid grid-cols-3 gap-1 rounded-xl bg-muted p-1">
        {options.map(({ value, label, Icon }) => (
          <button
            key={value}
            type="button"
            role="radio"
            aria-checked={pref === value}
            onClick={() => choose(value)}
            className={cn(
              "inline-flex h-9 items-center justify-center gap-1.5 rounded-lg text-xs font-semibold",
              pref === value ? "bg-card text-ink shadow-sm ring-1 ring-border" : "text-muted-foreground hover:text-ink",
            )}
          >
            <Icon className="size-3.5" aria-hidden />
            {label}
          </button>
        ))}
      </div>
      {pref === "auto" ? <p className="mt-1.5 text-[11px] text-muted-foreground">Auto: light from 6 am, dark from 6 pm.</p> : null}
    </div>
  );
}
