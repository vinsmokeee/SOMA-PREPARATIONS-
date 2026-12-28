import { describe, expect, it } from "vitest";
import { canLoadAhead, backTarget } from "@/lib/student/back-target";

describe("backTarget", () => {
  it("has no Back on Home", () => expect(backTarget("/dashboard", null, [])).toEqual({ kind: "none" }));
  it("exam home goes to the PE / ME choice", () => {
    expect(backTarget("/dashboard/pe", null, [])).toEqual({ kind: "go", href: "/dashboard?choose=1" });
    expect(backTarget("/dashboard/me", "ME", [])).toEqual({ kind: "go", href: "/dashboard?choose=1" });
  });
  it("exam home with a tip in the address still goes to the PE / ME choice (Back to menu -> ?scores=1)", () => {
    expect(backTarget("/dashboard/pe", null, ["scores"])).toEqual({ kind: "go", href: "/dashboard?choose=1" });
    expect(backTarget("/dashboard/me", null, ["error"])).toEqual({ kind: "go", href: "/dashboard?choose=1" });
  });
  it("steps inside an exam home go up to that home", () => {
    expect(backTarget("/dashboard/pe", "PE", ["plans"])).toEqual({ kind: "go", href: "/dashboard/pe" });
    expect(backTarget("/dashboard/me", "ME", ["cat"])).toEqual({ kind: "go", href: "/dashboard/me" });
    expect(backTarget("/dashboard/me", "ME", ["change"])).toEqual({ kind: "go", href: "/dashboard/me" });
  });
  it("paper page goes to the ME home", () => expect(backTarget("/dashboard/me/paper/abc", "ME", [])).toEqual({ kind: "go", href: "/dashboard/me" }));
  it("results and paused go to the exam home", () => {
    expect(backTarget("/dashboard/results/x", "PE", [])).toEqual({ kind: "go", href: "/dashboard/pe" });
    expect(backTarget("/dashboard/results/x", "ME", [])).toEqual({ kind: "go", href: "/dashboard/me" });
    expect(backTarget("/dashboard/results/x", null, [])).toEqual({ kind: "go", href: "/dashboard" });
    expect(backTarget("/dashboard/paused", "PE", ["stage"])).toEqual({ kind: "go", href: "/dashboard/pe" });
  });
  it("section pages go up to their section", () => {
    expect(backTarget("/dashboard/current-affairs/archive", "PE", [])).toEqual({ kind: "go", href: "/dashboard/current-affairs?stage=PE" });
    expect(backTarget("/dashboard/written/abc", null, [])).toEqual({ kind: "go", href: "/dashboard/written" });
    expect(backTarget("/dashboard/subscription/order/1", null, [])).toEqual({ kind: "go", href: "/dashboard/subscription" });
  });
  it("section pages go up to the exam home", () => {
    expect(backTarget("/dashboard/history", "PE", ["stage"])).toEqual({ kind: "go", href: "/dashboard/pe" });
    expect(backTarget("/dashboard/practice", "ME", ["stage"])).toEqual({ kind: "go", href: "/dashboard/me" });
    expect(backTarget("/dashboard/profile", null, [])).toEqual({ kind: "go", href: "/dashboard" });
    expect(backTarget("/dashboard/security", "PE", [])).toEqual({ kind: "go", href: "/dashboard/pe" });
    expect(backTarget("/dashboard/subscription", "ME", [])).toEqual({ kind: "go", href: "/dashboard/me" });
  });
  it("an exam's instructions go up to the list", () => expect(backTarget("/dashboard/exams/some-test", "PE", [])).toEqual({ kind: "go", href: "/dashboard/exams?stage=PE" }));
  it("an unlisted page uses one step back", () => expect(backTarget("/dashboard/something-new", "PE", [])).toEqual({ kind: "history" }));
});

describe("loading the page behind Back beforehand", () => {
  it("never happens from live screens, whose result can still change", () => {
    for (const p of ["/dashboard/results/abc", "/dashboard/written/abc", "/dashboard/written/history", "/dashboard/paused", "/dashboard/subscription", "/dashboard/subscription/order/1"]) expect(canLoadAhead(p)).toBe(false);
  });
  it("happens from ordinary pages", () => {
    for (const p of ["/dashboard/profile", "/dashboard/notebook", "/dashboard/me", "/dashboard/me/paper/1", "/dashboard/current-affairs/x"]) expect(canLoadAhead(p)).toBe(true);
  });
});
