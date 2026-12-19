import { describe, expect, it } from "vitest";
import { backTarget } from "@/lib/student/back-target";

describe("backTarget", () => {
  it("has no Back on Home", () => expect(backTarget("/dashboard", null, false)).toEqual({ kind: "none" }));
  it("exam home goes to the PE / ME choice", () => {
    expect(backTarget("/dashboard/pe", null, false)).toEqual({ kind: "go", href: "/dashboard?choose=1" });
    expect(backTarget("/dashboard/me", "ME", false)).toEqual({ kind: "go", href: "/dashboard?choose=1" });
  });
  it("paper page goes to the ME home", () => expect(backTarget("/dashboard/me/paper/abc", "ME", false)).toEqual({ kind: "go", href: "/dashboard/me" }));
  it("results and paused go to the exam home", () => {
    expect(backTarget("/dashboard/results/x", "PE", false)).toEqual({ kind: "go", href: "/dashboard/pe" });
    expect(backTarget("/dashboard/results/x", "ME", false)).toEqual({ kind: "go", href: "/dashboard/me" });
    expect(backTarget("/dashboard/results/x", null, false)).toEqual({ kind: "go", href: "/dashboard" });
    expect(backTarget("/dashboard/paused", "PE", true)).toEqual({ kind: "go", href: "/dashboard/pe" });
  });
  it("section pages go up to their section", () => {
    expect(backTarget("/dashboard/current-affairs/archive", "PE", false)).toEqual({ kind: "go", href: "/dashboard/current-affairs?stage=PE" });
    expect(backTarget("/dashboard/written/abc", null, false)).toEqual({ kind: "go", href: "/dashboard/written" });
    expect(backTarget("/dashboard/subscription/order/1", null, false)).toEqual({ kind: "go", href: "/dashboard/subscription" });
  });
  it("simple pages use one step back", () => {
    expect(backTarget("/dashboard/history", "PE", true)).toEqual({ kind: "history" });
    expect(backTarget("/dashboard/profile", null, false)).toEqual({ kind: "history" });
  });
});
