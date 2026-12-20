import { describe, expect, it } from "vitest";
import { studentNav } from "@/components/app/student-nav";

// Founder, 20 Dec 2026: the order of the student menu. Nothing was removed, only rearranged.
const shape = (staff: boolean, editor: boolean) => studentNav(staff, editor).map((s) => ({ title: s.title ?? null, items: s.items.map((i) => i.label) }));

describe("student menu", () => {
  it("is in the founder's order", () => {
    expect(shape(false, false)).toEqual([
      { title: null, items: ["Home"] },
      { title: "My account", items: ["My profile", "My subscription", "Change exam (PE / ME)"] },
      { title: "My progress", items: ["Today's plan & badges", "My scores", "Exam history", "Practice", "Current affairs"] },
      { title: "About us", items: ["Our team", "FAQ", "Contact & support", "Terms of use", "Security", "Privacy"] },
    ]);
  });

  it("keeps Editor desk and Administration at the very end for staff", () => {
    const last = shape(true, true).at(-1)!;
    expect(last.items.slice(-2)).toEqual(["Editor desk", "Administration"]);
  });

  it("has every link once, and the exam-aware ones keep carrying the exam", () => {
    const items = studentNav(true, true).flatMap((s) => s.items);
    expect(new Set(items.map((i) => i.href)).size).toBe(items.length);
    expect(items.filter((i) => i.stageAware).map((i) => i.label)).toEqual(["My scores", "Exam history", "Practice", "Current affairs"]);
    expect(items.map((i) => i.href)).toEqual(expect.arrayContaining(["/dashboard", "/dashboard/profile", "/dashboard/subscription", "/dashboard?choose=1", "/dashboard/training", "/dashboard/analytics", "/dashboard/history", "/dashboard/practice", "/dashboard/current-affairs", "/team", "/faq", "/contact", "/terms", "/dashboard/security", "/privacy", "/editor", "/admin"]));
  });
});
