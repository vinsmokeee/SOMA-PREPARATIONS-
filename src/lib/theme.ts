/** Light / Dark / Auto choice for the whole site (founder, 20 Dec 2026). Saved in this browser only (localStorage key mg_theme). */
export type ThemePref = "light" | "dark" | "auto";
export const THEME_KEY = "mg_theme";

/** Anything unknown (or missing) means Light, so nobody is switched to dark by surprise. */
export function normaliseTheme(value: unknown): ThemePref {
  return value === "dark" || value === "auto" ? value : "light";
}

/** Auto = by the clock on the phone (founder, 21 Dec 2026: "it is 9:58 am, why is it dark?"): light from 6 am, dark from 6 pm. */
export const AUTO_LIGHT_FROM_HOUR = 6;
export const AUTO_DARK_FROM_HOUR = 18;

export function resolveTheme(pref: ThemePref, hour: number): "light" | "dark" {
  if (pref === "auto") return hour >= AUTO_LIGHT_FROM_HOUR && hour < AUTO_DARK_FROM_HOUR ? "light" : "dark";
  return pref;
}

/** Runs in <head> before the page paints, so there is no white flash. Keep in step with normaliseTheme / resolveTheme. */
export const themeInitScript = `(function(){try{var p=localStorage.getItem("${THEME_KEY}");var h=new Date().getHours();var d=p==="dark"||(p==="auto"&&(h<${AUTO_LIGHT_FROM_HOUR}||h>=${AUTO_DARK_FROM_HOUR}));document.documentElement.setAttribute("data-theme",d?"dark":"light");}catch(e){}})();`;
