export type BackStage = "PE" | "ME" | null;

export type BackTarget =
  | { kind: "none" }
  | { kind: "go"; href: string }
  | { kind: "history" };

const homeOf = (stage: BackStage) => (stage === "PE" ? "/dashboard/pe" : stage === "ME" ? "/dashboard/me" : "/dashboard");

/**
 * Where "Back" goes. Pages that have a clear parent always go UP to it (so Back can never loop or leave
 * the site). Simple pages (reached from a menu or a Home tile) go one step back in the student's own clicks.
 * `stage` is the exam named in the address, else the one the menu remembers.
 */
export function backTarget(path: string, stage: BackStage, hasQuery: boolean): BackTarget {
  const p = path.replace(/\/+$/, "") || "/";
  if (p === "/dashboard") return { kind: "none" };
  // Exam home: the PE / ME choice (not the login page).
  if ((p === "/dashboard/pe" || p === "/dashboard/me") && !hasQuery) return { kind: "go", href: "/dashboard?choose=1" };
  // A paper page: up to the ME papers page (one step back loops between the paper and its results).
  if (/^\/dashboard\/me\/paper\/[^/]+$/.test(p)) return { kind: "go", href: "/dashboard/me" };
  // Results and a paused exam: up to the exam's home (one step back can be an older result or a finished exam).
  if (/^\/dashboard\/results\/[^/]+$/.test(p) || p === "/dashboard/paused") return { kind: "go", href: homeOf(stage) };
  // Pages inside a section: up to the section.
  if (p === "/dashboard/current-affairs/archive" || /^\/dashboard\/current-affairs\/[^/]+$/.test(p)) {
    return { kind: "go", href: stage ? `/dashboard/current-affairs?stage=${stage}` : "/dashboard/current-affairs" };
  }
  if (p === "/dashboard/written/history" || /^\/dashboard\/written\/[^/]+$/.test(p)) return { kind: "go", href: "/dashboard/written" };
  if (p.startsWith("/dashboard/subscription/")) return { kind: "go", href: "/dashboard/subscription" };
  // Everything else: one step back.
  return { kind: "history" };
}
