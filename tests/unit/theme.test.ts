import { describe, expect, it } from "vitest";
import { normaliseTheme, resolveTheme, themeInitScript, THEME_KEY } from "@/lib/theme";

describe("theme choice", () => {
  it("unknown or missing values mean Light", () => {
    expect(normaliseTheme(null)).toBe("light");
    expect(normaliseTheme("purple")).toBe("light");
    expect(normaliseTheme(undefined)).toBe("light");
  });
  it("keeps the three real choices", () => {
    expect(normaliseTheme("dark")).toBe("dark");
    expect(normaliseTheme("auto")).toBe("auto");
    expect(normaliseTheme("light")).toBe("light");
  });
  it("Auto is light by day (6 am to 6 pm) and dark at night; the others ignore the clock", () => {
    expect(resolveTheme("auto", 9)).toBe("light");
    expect(resolveTheme("auto", 6)).toBe("light");
    expect(resolveTheme("auto", 17)).toBe("light");
    expect(resolveTheme("auto", 18)).toBe("dark");
    expect(resolveTheme("auto", 23)).toBe("dark");
    expect(resolveTheme("auto", 0)).toBe("dark");
    expect(resolveTheme("auto", 5)).toBe("dark");
    expect(resolveTheme("light", 22)).toBe("light");
    expect(resolveTheme("dark", 10)).toBe("dark");
  });
  it("the pre-paint script reads the same key", () => {
    expect(themeInitScript).toContain(THEME_KEY);
    expect(themeInitScript).toContain("data-theme");
  });
});
