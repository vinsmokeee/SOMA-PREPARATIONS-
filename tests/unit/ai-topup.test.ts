import { describe, expect, it } from "vitest";
import { lowMarkings } from "@/lib/student/ai-topup";
import { topupUpdateSchema } from "@/lib/validation/admin";

const a = (o: object) => ({ limit: 100, used: 0, remaining: 100, plan: "me", ...o });

describe("AI marking top-up reminder", () => {
  it("shows only to ME Premium students with 10 markings or fewer", () => {
    expect(lowMarkings(a({ remaining: 11 }))).toBeNull();
    expect(lowMarkings(a({ remaining: 10 }))).toBe(10);
    expect(lowMarkings(a({ remaining: 0 }))).toBe(0);
    expect(lowMarkings(a({ remaining: 0, plan: "free" }))).toBeNull();
    expect(lowMarkings(a({ remaining: 5, unlimited: true }))).toBeNull();
    expect(lowMarkings(null)).toBeNull();
  });
});

describe("top-up settings in Admin", () => {
  const ok = { id: "7a000000-0000-4000-8000-000000000001", price: "299", ai_evaluations: "25", status: "available" };
  it("accepts a normal pack and refuses an empty one", () => {
    expect(topupUpdateSchema.safeParse(ok).success).toBe(true);
    expect(topupUpdateSchema.safeParse({ ...ok, ai_evaluations: "0" }).success).toBe(false);
    expect(topupUpdateSchema.safeParse({ ...ok, price: "" }).success).toBe(false);
  });
});
