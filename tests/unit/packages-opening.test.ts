import { describe, expect, it } from "vitest";
import { packagesOpeningOn } from "@/lib/student/packages-opening";

const now = new Date("2027-01-10T00:00:00Z");

describe("packagesOpeningOn", () => {
  it("is null when no sale date is set", () => {
    expect(packagesOpeningOn([{ status: "available", sale_starts_at: null }], now)).toBeNull();
  });
  it("is null once the sale has started", () => {
    expect(packagesOpeningOn([{ status: "available", sale_starts_at: "2027-01-01T00:00:00Z" }], now)).toBeNull();
  });
  it("is null for a package that is not on offer", () => {
    expect(packagesOpeningOn([{ status: "draft", sale_starts_at: "2027-03-01T00:00:00Z" }], now)).toBeNull();
  });
  it("returns the earliest future date of the two packages", () => {
    expect(packagesOpeningOn([
      { status: "available", sale_starts_at: "2027-04-01T00:00:00Z" },
      { status: "coming_soon", sale_starts_at: "2027-03-01T00:00:00Z" },
    ], now)).toBe("2027-03-01T00:00:00Z");
  });
});
