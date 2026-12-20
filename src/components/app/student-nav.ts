import type { NavSection } from "./app-nav";

// Hidden at the founder's request (18 Dec 2026): "Your coach (test results)" (same page as Exam history) and "Quotes" (page and
// data are kept at /dashboard/quotes). The coach itself still shows on every test result.
// Practice came back to the menu (founder, 19 Dec 2026, stage-aware; the page shows only the student's own exam). Removed from the menu at the founder's request (19 Dec 2026, circled screenshot): Practice, Mock tests & papers, Written answers &
// AI marking, Past papers and Notifications. Students reach them from Home: PE has the mock button and a Practice tile; ME opens
// Paper I/II/III, each with its mock paper and practice (written answers with AI marking); the bell opens Notifications. The pages
// still exist (other buttons link to them). Past papers is deleted: real RCSC papers are not shown to students.
/** The student menu (left side on computers; behind the round profile button on phones). */
export function studentNav(isStaff: boolean, isEditor = false): NavSection[] {
  // Order set by the founder (20 Dec 2026): Home, My account, My progress, About us. Editor desk and Administration stay last.
  return [
    {
      items: [{ href: "/dashboard", label: "Home", exact: true }],
    },
    {
      title: "My account",
      items: [
        { href: "/dashboard/profile", label: "My profile" },
        { href: "/dashboard/subscription", label: "My subscription" },
        { href: "/dashboard?choose=1", label: "Change exam (PE / ME)" },
      ],
    },
    {
      title: "My progress",
      items: [
        { href: "/dashboard/training", label: "Today's plan & badges" },
        { href: "/dashboard/analytics", label: "My scores", stageAware: true },
        { href: "/dashboard/history", label: "Exam history", stageAware: true },
        { href: "/dashboard/practice", label: "Practice", stageAware: true },
        { href: "/dashboard/current-affairs", label: "Current affairs", stageAware: true },
      ],
    },
    {
      title: "About us",
      items: [
        { href: "/team", label: "Our team" },
        { href: "/faq", label: "FAQ" },
        { href: "/contact", label: "Contact & support" },
        { href: "/terms", label: "Terms of use" },
        { href: "/dashboard/security", label: "Security" },
        { href: "/privacy", label: "Privacy" },
        ...(isEditor ? [{ href: "/editor", label: "Editor desk" }] : []),
        ...(isStaff ? [{ href: "/admin", label: "Administration" }] : []),
      ],
    },
  ];
}
