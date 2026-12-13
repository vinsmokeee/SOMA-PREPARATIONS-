import { describe, expect, it } from "vitest";
import { listUrl, queueSchema, questionUrl, unitQueueQuery } from "@/lib/editor/next-question";

const P = "11111111-1111-4111-8111-111111111111";
const S = "22222222-2222-4222-8222-222222222222";

describe("ME by subject queue", () => {
  it("accepts a subject list and links the next question and the way back", () => {
    const ctx = queueSchema.parse({ kind: "unit", paper: P, spec: S, grp: "", tab: "waiting" });
    expect(questionUrl(ctx, "abc")).toContain("queue=unit");
    expect(questionUrl(ctx, "abc")).toContain(`spec=${S}`);
    expect(listUrl(ctx)).toBe(`/editor/subjects/list?paper=${P}&spec=${S}&tab=waiting`);
  });
  it("rejects a made-up paper id", () => {
    expect(queueSchema.safeParse({ kind: "unit", paper: "x", spec: "", grp: "", tab: "waiting" }).success).toBe(false);
  });
  it("builds the query the list puts on its links", () => {
    expect(unitQueueQuery(P, "", "", "flagged")).toBe(`queue=unit&paper=${P}&utab=flagged`);
  });
});
