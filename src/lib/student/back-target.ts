export type BackStage = "PE" | "ME" | null;

export type BackTarget =
  | { kind: "none" }
  | { kind: "go"; href: string }
  | { kind: "history" };

const homeOf = (stage: BackStage) => (stage === "PE" ? "/dashboard/pe" : stage === "ME" ? "/dashboard/me" : "/dashboard");

const SECTION_PAGES = new Set([
  "/dashboard/analytics", "/dashboard/history", "/dashboard/practice", "/dashboard/current-affairs", "/dashboard/notebook",
  "/dashboard/last-minute", "/dashboard/omr-practice", "/dashboard/written", "/dashboard/training", "/dashboard/exams",
  "/dashboard/notifications", "/dashboard/quotes", "/dashboard/security", "/dashboard/profile", "/dashboard/subscription",
  "/dashboard/welcome",
]);

/**
 * Where "Back" goes (founder, 19 Dec 2026: "as good as any app's back button"). Every page has one fixed parent and Back goes
 * UP to it: result -> exam home -> PE / ME choice; section page -> exam home; detail page -> its section. So it can never loop,
 * re-open a finished exam, or leave the site. Only a page not listed here uses one step back.
 * `stage` is the exam named in the address, else the one the menu remembers.
 */
export function backTarget(path: string, stage: BackStage, queryKeys: string[]): BackTarget {
  const p = path.replace(/\/+$/, "") || "/";
  if (p === "/dashboard") return { kind: "none" };
  // Exam home: the PE / ME choice (not the login page). Extra bits in the address that only show a note or a tip on the home
  // (?scores=1 after "Back to menu", ?saved, ?paused...) do not make it a different page (founder, 19 Dec 2026: Back from there
  // went back to the results page).
  if (p === "/dashboard/pe" || p === "/dashboard/me") {
    // Package choice, subject change and subject picker are steps inside the exam home: Back goes up to the home itself.
    if (queryKeys.some((k) => k === "plans" || k === "change" || k === "cat" || k === "spec")) return { kind: "go", href: p };
    return { kind: "go", href: "/dashboard?choose=1" };
  }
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
  // An exam's instructions page: up to its list.
  if (/^\/dashboard\/exams\/[^/]+$/.test(p)) return { kind: "go", href: stage ? `/dashboard/exams?stage=${stage}` : "/dashboard/exams" };
  // Every section page (reached from the menu or a Home tile): up to the exam home, like any app's back arrow.
  if (SECTION_PAGES.has(p)) return { kind: "go", href: homeOf(stage) };
  // Anything not listed: one step back (and never out of the site; see back-button.tsx).
  return { kind: "history" };
}

/**
 * May the page behind Back be loaded in full before the tap? Not from live screens (a result or answer still being marked, a paused
 * exam, a payment): the early copy could show an old score or an old subscription.
 */
export function canLoadAhead(path: string): boolean {
  return !/^\/dashboard\/(results\/|written\/|paused|subscription(\/|$))/.test(path);
}
