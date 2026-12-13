import { describe, expect, it } from "vitest";
import { bankFromParams, bankQueueQuery } from "@/lib/editor/next-question";

describe("Publish first list in the Question bank queue", () => {
  it("keeps the list filter so Save goes to the next question of the list", () => {
    const qs = bankQueueQuery({ status: "awaiting_review", first: "1" });
    const sp = Object.fromEntries(new URLSearchParams(qs));
    expect(bankFromParams(sp).first).toBe("1");
    expect(bankFromParams(sp).status).toBe("awaiting_review");
  });
  it("is off by default", () => {
    expect(bankFromParams({}).first).toBe("");
  });
});
