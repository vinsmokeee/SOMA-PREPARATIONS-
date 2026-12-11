import "server-only";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { DESKS, TABS } from "@/lib/editor/desks";

/**
 * "Save and go to the next question" (founder, 10 Dec 2026): after an editor or the founder saves a question, the page
 * opens the next question of the same list, so nobody has to go back to the list and find their place again.
 * The list a question was opened from travels with it as a small "queue" (which desk and tab, or which review section).
 */
export const queueSchema = z.discriminatedUnion("kind", [
  z.object({ kind: z.literal("desk"), desk: z.enum(DESKS.map((d) => d.code) as [string, ...string[]]), tab: z.enum(TABS.map((t) => t.key) as [string, ...string[]]) }),
  z.object({ kind: z.literal("review"), section: z.string().min(1).max(120), batch: z.string().max(120).nullable(), show: z.enum(["all", "flagged", "passed"]) }),
]);
export type QueueCtx = z.infer<typeof queueSchema>;

export type NextTarget = { url: string | null; listUrl: string };

const DRAFTS = "origin.in.(ai_generated,ai_variation),ai_review->>batch.not.is.null";
const OTHER = "other";

function reviewParams(c: Extract<QueueCtx, { kind: "review" }>) {
  const p = new URLSearchParams({ queue: "review", section: c.section });
  if (c.batch) p.set("batch", c.batch);
  if (c.show !== "all") p.set("show", c.show);
  return p;
}

export function questionUrl(ctx: QueueCtx, id: string): string {
  if (ctx.kind === "desk") return `/editor/${ctx.desk}/q/${id}?tab=${ctx.tab}&next=1`;
  const p = reviewParams(ctx);
  p.set("next", "1");
  return `/admin/questions/${id}?${p.toString()}`;
}

export function listUrl(ctx: QueueCtx): string {
  if (ctx.kind === "desk") return `/editor/${ctx.desk}?tab=${ctx.tab}`;
  const p = new URLSearchParams({ section: ctx.section });
  if (ctx.batch) p.set("batch", ctx.batch);
  if (ctx.show !== "all") p.set("show", ctx.show);
  return `/admin/ai/review?${p.toString()}`;
}

/** The query string the review queue puts on "Open to edit" links. */
export function reviewQueueQuery(section: string, batch: string | null, show: "all" | "flagged" | "passed"): string {
  return reviewParams({ kind: "review", section, batch, show }).toString();
}

/** The id of the question that comes after `currentId` in the list the editor came from (looked up BEFORE saving, while the list still holds it). */
export async function findNextId(ctx: QueueCtx, currentId: string): Promise<string | null> {
  const db = await createClient();
  if (ctx.kind === "desk") {
    // Same order as the desk page (grouped by paper and year); the edited question is still in the list at this point.
    let takeFirstOfNextPage = false;
    for (let page = 1; page <= 6; page++) {
      const { data } = await db.rpc("desk_questions", { _desk: ctx.desk, _tab: ctx.tab, _q: "", _page: page });
      const rows = ((data as { rows?: { id: string }[] } | null)?.rows ?? []);
      if (!rows.length) return null;
      if (takeFirstOfNextPage) return rows[0].id;
      const i = rows.findIndex((r) => r.id === currentId);
      if (i >= 0) {
        if (rows[i + 1]) return rows[i + 1].id;
        if (rows.length < 50) return null;
        takeFirstOfNextPage = true;
      } else if (page === 1 && rows.length < 50) {
        const other = rows.find((r) => r.id !== currentId);
        return other?.id ?? null;
      }
    }
    return null;
  }

  return adjacentReviewId(ctx, currentId, "next");
}

/**
 * Review queue neighbour. "next" skips questions already approved (they need no more checking);
 * "prev" also shows approved ones, so a person can go back and look at what they just did.
 */
export async function adjacentReviewId(ctx: Extract<QueueCtx, { kind: "review" }>, currentId: string, dir: "next" | "prev"): Promise<string | null> {
  const db = await createClient();
  const { data: cur } = await db.from("questions").select("created_at").eq("id", currentId).maybeSingle();
  if (!cur) return null;
  const { data: batchRows } = await db.rpc("question_batches_waiting");
  const sectionIsBatch = ((batchRows ?? []) as { batch: string }[]).some((b) => b.batch === ctx.section);
  const fwd = dir === "next";
  let q = db.from("questions").select("id")
    .or(DRAFTS).in("status", fwd ? ["ai_generated", "awaiting_review"] : ["ai_generated", "awaiting_review", "revision_requested", "verified", "published"])
    .or(`created_at.${fwd ? "gt" : "lt"}."${cur.created_at}",and(created_at.eq."${cur.created_at}",id.${fwd ? "gt" : "lt"}.${currentId})`)
    .order("created_at", { ascending: fwd }).order("id", { ascending: fwd }).limit(1);
  if (ctx.section === OTHER) q = q.is("ai_review->>batch", null);
  else if (ctx.batch) q = q.eq("ai_review->>batch", ctx.batch);
  else if (sectionIsBatch) q = q.eq("ai_review->>batch", ctx.section);
  else q = q.like("ai_review->>batch", `${ctx.section.replace(/[\\%_]/g, "\\$&")}:%`);
  if (ctx.show === "flagged") q = q.eq("ai_review->>verdict", "flag");
  if (ctx.show === "passed") q = q.eq("ai_review->>verdict", "pass");
  const { data } = await q;
  return data?.[0]?.id ?? null;
}

export async function nextTarget(ctx: QueueCtx, currentId: string): Promise<NextTarget> {
  const id = await findNextId(ctx, currentId);
  return { url: id ? questionUrl(ctx, id) : null, listUrl: listUrl(ctx) };
}
