import { describe, expect, it } from "vitest";
import { packageUpdateSchema, paperUpdateSchema, roleChangeSchema } from "@/lib/validation/admin";
import { loginSchema, registerSchema, resetSchema } from "@/lib/validation/auth";
import { contactSchema } from "@/lib/validation/contact";
import { profileSchema } from "@/lib/validation/profile";

const uuid = "00000000-0000-4000-8000-000000000401";

describe("auth validation", () => {
  const base = { fullName: "Karma Wangmo", citizenId: "10102001234", email: " Karma@Example.BT ", password: "dzong2026", confirmPassword: "dzong2026", acceptTerms: "on" };
  it("accepts a valid registration and normalises email", () => {
    const r = registerSchema.parse(base);
    expect(r.email).toBe("karma@example.bt");
  });
  it("rejects weak or mismatched passwords and missing consent", () => {
    expect(registerSchema.safeParse({ ...base, password: "short1", confirmPassword: "short1" }).success).toBe(false);
    expect(registerSchema.safeParse({ ...base, password: "onlyletters", confirmPassword: "onlyletters" }).success).toBe(false);
    expect(registerSchema.safeParse({ ...base, confirmPassword: "different1" }).success).toBe(false);
    expect(registerSchema.safeParse({ ...base, acceptTerms: undefined }).success).toBe(false);
    // Citizen ID: 11 digits; spaces and dashes are ignored.
    expect(registerSchema.parse({ ...base, citizenId: " 1010 2001-234 " }).citizenId).toBe("10102001234");
    expect(registerSchema.safeParse({ ...base, citizenId: "" }).success).toBe(false);
    expect(registerSchema.safeParse({ ...base, citizenId: "1234567890" }).success).toBe(false);
    expect(registerSchema.safeParse({ ...base, citizenId: "1010200123a" }).success).toBe(false);
  });
  it("login and reset", () => {
    expect(loginSchema.safeParse({ email: "a@b.bt", password: "" }).success).toBe(false);
    expect(resetSchema.safeParse({ password: "newpass123", confirmPassword: "newpass123" }).success).toBe(true);
  });
});

describe("contact validation", () => {
  it("requires a real message and a valid topic", () => {
    expect(contactSchema.safeParse({ name: "Sonam", email: "s@x.bt", topic: "general", message: "Hello, a question about PE." }).success).toBe(true);
    expect(contactSchema.safeParse({ name: "Sonam", email: "s@x.bt", topic: "general", message: "short" }).success).toBe(false);
    expect(contactSchema.safeParse({ name: "Sonam", email: "s@x.bt", topic: "hack", message: "Hello there friend" }).success).toBe(false);
  });
});

describe("profile validation", () => {
  const ok = { citizenId: "10102001234", fullName: "Tashi", phone: "", dzongkhag: "", targetCycle: "" };
  it("accepts empty optional fields as null and validates dzongkhag", () => {
    const r = profileSchema.parse(ok);
    expect(r.phone).toBeNull();
    expect(profileSchema.safeParse({ ...ok, dzongkhag: "Atlantis" }).success).toBe(false);
    expect(profileSchema.safeParse({ ...ok, dzongkhag: "Thimphu" }).success).toBe(true);
  });
  it("needs an 11-digit Citizen ID (spaces and dashes ignored)", () => {
    expect(profileSchema.parse({ ...ok, citizenId: "101 0200-1234" }).citizenId).toBe("10102001234");
    expect(profileSchema.safeParse({ ...ok, citizenId: "" }).success).toBe(false);
    expect(profileSchema.safeParse({ ...ok, citizenId: "1010200123" }).success).toBe(false);
    expect(profileSchema.safeParse({ ...ok, citizenId: "1010200123A" }).success).toBe(false);
  });
});

describe("admin validation", () => {
  const pkg = { id: uuid, name: "PE Premium", tagline: "", description: "", price: "499", promo_price: "", promo_starts_at: "", promo_ends_at: "", access_days: "", access_ends_at: "", status: "coming_soon", features: "A\n\n B \n", terms: "" };
  it("parses package edits from form data", () => {
    const r = packageUpdateSchema.parse(pkg);
    expect(r.price).toBe(499);
    expect(r.promo_price).toBeNull();
    expect(r.features).toEqual(["A", "B"]);
  });
  it("refuses to make a package available without an access period", () => {
    expect(packageUpdateSchema.safeParse({ ...pkg, status: "available" }).success).toBe(false);
    expect(packageUpdateSchema.safeParse({ ...pkg, status: "available", access_days: "180" }).success).toBe(true);
    expect(packageUpdateSchema.safeParse({ ...pkg, status: "available", until_exam: "on" }).success).toBe(true);
  });
  it("refuses a promotional price that is not lower", () => {
    expect(packageUpdateSchema.safeParse({ ...pkg, promo_price: "600" }).success).toBe(false);
  });
  it("launch seats need a launch price and stay empty when not set", () => {
    expect(packageUpdateSchema.parse(pkg).promo_seats).toBeNull();
    expect(packageUpdateSchema.safeParse({ ...pkg, promo_seats: "100" }).success).toBe(false);
    const ok = packageUpdateSchema.parse({ ...pkg, promo_price: "399", promo_seats: "100" });
    expect(ok.promo_seats).toBe(100);
  });
  it("keeps unknown official values empty rather than zero", () => {
    const r = paperUpdateSchema.parse({ id: uuid, title: "Preliminary Examination", description: "", weightage_percent: "", duration_minutes: "", question_count: "", max_marks: "", verification_status: "official_verified" });
    expect(r.duration_minutes).toBeNull();
    expect(r.question_count).toBeNull();
  });
  it("never allows granting super_admin from the dashboard", () => {
    expect(roleChangeSchema.safeParse({ user_id: uuid, role: "super_admin" }).success).toBe(false);
    expect(roleChangeSchema.safeParse({ user_id: uuid, role: "content_reviewer" }).success).toBe(true);
  });
});
