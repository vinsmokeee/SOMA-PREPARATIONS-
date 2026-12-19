import { describe, expect, it } from "vitest";
import { packageBadge } from "@/lib/student/package-badge";

const now = new Date("2026-12-19T00:00:00Z");
const fmt = (iso: string) => iso.slice(0, 10);
describe("packageBadge", () => {
  it("available", () => expect(packageBadge({ status: "available" }, now, fmt)?.label).toBe("Available"));
  it("coming soon without a date", () => expect(packageBadge({ status: "coming_soon", sale_starts_at: null }, now, fmt)?.label).toBe("Coming soon"));
  it("coming soon with a future date shows the date", () => expect(packageBadge({ status: "coming_soon", sale_starts_at: "2027-02-17T18:00:00Z" }, now, fmt)?.label).toBe("Opens on 2027-02-17"));
  it("a passed date is not shown as a future date", () => expect(packageBadge({ status: "coming_soon", sale_starts_at: "2026-12-01T00:00:00Z" }, now, fmt)?.label).toBe("Coming soon"));
  it("available with a future sale start still says when it opens", () => expect(packageBadge({ status: "available", sale_starts_at: "2027-01-01T00:00:00Z" }, now, fmt)?.tone).toBe("opens"));
  it("after the exam: opens next year", () => {
    expect(packageBadge({ status: "available", sale_ends_at: "2027-02-07T18:00:00Z", cycle_year: 2027 }, new Date("2027-03-01T00:00:00Z"), fmt)).toEqual({ label: "Opens in 2028", tone: "closed" });
    expect(packageBadge({ status: "available", sale_ends_at: "2027-02-07T18:00:00Z" }, new Date("2027-03-01T00:00:00Z"), fmt)?.label).toBe("Opens next year");
  });
  it("before the exam it is still available", () => expect(packageBadge({ status: "available", sale_ends_at: "2027-02-07T18:00:00Z", cycle_year: 2027 }, now, fmt)?.label).toBe("Available"));
  it("a note replaces Coming soon", () => expect(packageBadge({ status: "coming_soon", opening_note: "Opens in 2027" }, now, fmt)?.label).toBe("Opens in 2027"));
  it("retired shows nothing", () => expect(packageBadge({ status: "retired" }, now, fmt)).toBeNull());
});
