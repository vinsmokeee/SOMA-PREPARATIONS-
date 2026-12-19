export type NavStage = "PE" | "ME";

/** Which exam a dashboard address belongs to: the PE and ME home pages (and the ME paper pages under them). */
export function stageFromPath(pathname: string): NavStage | null {
  if (pathname === "/dashboard/pe" || pathname.startsWith("/dashboard/pe/")) return "PE";
  if (pathname === "/dashboard/me" || pathname.startsWith("/dashboard/me/")) return "ME";
  return null;
}

/** ?stage=PE|ME on an address, if present and valid. */
export function stageFromSearch(search: string): NavStage | null {
  const s = new URLSearchParams(search).get("stage");
  return s === "PE" || s === "ME" ? s : null;
}

/** Adds ?stage= to a menu address so a student who prepares for both sees the exam they are in (founder, 19 Dec 2026). */
export function withStage(href: string, stage: NavStage | null): string {
  return stage ? `${href}${href.includes("?") ? "&" : "?"}stage=${stage}` : href;
}
