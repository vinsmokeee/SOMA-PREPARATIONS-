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
  it("Auto follows the phone, the others ignore it", () => {
    expect(resolveTheme("auto", true)).toBe("dark");
    expect(resolveTheme("auto", false)).toBe("light");
    expect(resolveTheme("light", true)).toBe("light");
    expect(resolveTheme("dark", false)).toBe("dark");
  });
  it("the pre-paint script reads the same key", () => {
    expect(themeInitScript).toContain(THEME_KEY);
    expect(themeInitScript).toContain("data-theme");
  });
});
