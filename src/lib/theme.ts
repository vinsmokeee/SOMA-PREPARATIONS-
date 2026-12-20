/** Light / Dark / Auto choice for the whole site (founder, 20 Dec 2026). Saved in this browser only (localStorage key mg_theme). */
export type ThemePref = "light" | "dark" | "auto";
export const THEME_KEY = "mg_theme";

/** Anything unknown (or missing) means Light, so nobody is switched to dark by surprise. */
export function normaliseTheme(value: unknown): ThemePref {
  return value === "dark" || value === "auto" ? value : "light";
}

export function resolveTheme(pref: ThemePref, systemPrefersDark: boolean): "light" | "dark" {
  if (pref === "auto") return systemPrefersDark ? "dark" : "light";
  return pref;
}

/** Runs in <head> before the page paints, so there is no white flash. Keep in step with normaliseTheme / resolveTheme. */
export const themeInitScript = `(function(){try{var p=localStorage.getItem("${THEME_KEY}");var d=p==="dark"||(p==="auto"&&window.matchMedia("(prefers-color-scheme: dark)").matches);document.documentElement.setAttribute("data-theme",d?"dark":"light");}catch(e){}})();`;
