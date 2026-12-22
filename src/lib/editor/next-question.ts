import "server-only";
import { z } from "zod";
import { createClient } from "@/lib/supabase/server";
import { isDeskCode, TABS } from "@/lib/editor/desks";

/**
 * "Save and go to the next question" (founder, 10 Dec 2026): after an editor or the founder saves a question, the page
 * opens the next question of the same list, so nobody has to go back to the list and find their place again.
 * The list a question was opened from travels with it as a small "queue" (which desk and tab, or which review section).
 */
const bankFilter = z.object({
  status: z.string().max(30).default(""), stage: z.string().max(4).default(""), type: z.string().max(30).default(""),
  difficulty: z.string().max(12).default(""), origin: z.string().max(30).default(""), subject: z.string().max(40).default(""), q: z.string().max(100).default(""),
});
export type BankFilter = z.infer<typeof bankFilter>;
const BANK_KEYS = ["status", "stage", "type", "difficulty", "origin", "subject", "q"] as const;

const UUID = /^[0-9a-f-]{36}$/;
export const queueSchema = z.discriminatedUnion("kind", [
  z.object({ kind: z.literal("desk"), desk: z.string().refine(isDeskCode), tab: z.enum(TABS.map((t) => t.key) as [string, ...string[]]) }),
  z.object({ kind: z.literal("bank"), f: bankFilter }),
  z.object({ kind: z.literal("unit"), paper: z.string().regex(UUID), spec: z.string().regex(UUID).or(z.literal("")), grp: z.string().regex(UUID).or(z.literal("")), tab: z.enum(["waiting", "ready", "flagged", "published"]) }),
  z.object({ kind: z.literal("pe"), section: z.string().regex(UUID), tab: z.enum(["waiting", "ready", "flagged", "published"]) }),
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

function bankParams(f: BankFilter) {
  const p = new URLSearchParams({ queue: "bank" });
  for (const k of BANK_KEYS) if (f[k]) p.set(`b_${k}`, f[k]);
  return p;
}

/** Reads the Question bank filters back from a question page's query string. */
export function bankFromParams(sp: Record<string, string | string[] | undefined>): BankFilter {
  const v = (k: string) => (typeof sp[`b_${k}`] === "string" ? (sp[`b_${k}`] as string) : "");
  return bankFilter.parse(Object.fromEntries(BANK_KEYS.map((k) => [k, v(k).slice(0, k === "q" ? 100 : 40)])));
}

/** The query string the Question bank puts on its "open" links, so Save can go on to the next question of the same list. */
export function bankQueueQuery(f: Partial<BankFilter>): string {
  return bankParams(bankFilter.parse(f)).toString();
}

function unitParams(c: Extract<QueueCtx, { kind: "unit" }>) {
  const p = new URLSearchParams({ queue: "unit", paper: c.paper, utab: c.tab });
  if (c.spec) p.set("spec", c.spec);
  if (c.grp) p.set("grp", c.grp);
  return p;
}
function peParams(c: Extract<QueueCtx, { kind: "pe" }>) {
  return new URLSearchParams({ queue: "pe", section: c.section, ptab: c.tab });
}
/** The query string the "PE questions" list puts on its question links (founder, 18 Dec 2026). */
export function peQueueQuery(section: string, tab: "waiting" | "ready" | "flagged" | "published"): string {
  return peParams({ kind: "pe", section, tab }).toString();
}
/** The query string the "ME by subject" list puts on its question links. */
export function unitQueueQuery(paper: string, spec: string, grp: string, tab: "waiting" | "ready" | "flagged" | "published"): string {
  return unitParams({ kind: "unit", paper, spec, grp, tab }).toString();
}

export function questionUrl(ctx: QueueCtx, id: string): string {
  if (ctx.kind === "unit") return `/admin/questions/${id}?${unitParams(ctx).toString()}&next=1`;
  if (ctx.kind === "pe") return `/admin/questions/${id}?${peParams(ctx).toString()}&next=1`;
  if (ctx.kind === "bank") return `/admin/questions/${id}?${bankParams(ctx.f).toString()}&next=1`;
  if (ctx.kind === "desk") return `/editor/${ctx.desk}/q/${id}?tab=${ctx.tab}&next=1`;
  const p = reviewParams(ctx);
  p.set("next", "1");
  return `/admin/questions/${id}?${p.toString()}`;
}

export function listUrl(ctx: QueueCtx): string {
  if (ctx.kind === "pe") return `/editor/pe/list?${new URLSearchParams({ section: ctx.section, tab: ctx.tab }).toString()}`;
  if (ctx.kind === "unit") return `/editor/subjects/list?${new URLSearchParams({ paper: ctx.paper, ...(ctx.spec ? { spec: ctx.spec } : {}), ...(ctx.grp ? { grp: ctx.grp } : {}), tab: ctx.tab }).toString()}`;
  if (ctx.kind === "bank") {
    const p = new URLSearchParams();
    for (const k of BANK_KEYS) if (ctx.f[k]) p.set(k, ctx.f[k]);
    return `/admin/questions${p.size ? `?${p}` : ""}`;
  }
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

  if (ctx.kind === "bank") return adjacentBankId(ctx, currentId, "next");
  if (ctx.kind === "unit") return adjacentUnitId(ctx, currentId, "next");
  if (ctx.kind === "pe") return adjacentPeId(ctx, currentId, "next");
  return adjacentReviewId(ctx, currentId, "next");
}

/** Neighbour in an "ME by subject" list (same order as the list: oldest first). */
export async function adjacentUnitId(ctx: Extract<QueueCtx, { kind: "unit" }>, currentId: string, dir: "next" | "prev"): Promise<string | null> {
  const db = await createClient();
  const { data: cur } = await db.from("questions").select("created_at").eq("id", currentId).maybeSingle();
  if (!cur) return null;
  const fwd = dir === "next";
  let q = db.from("questions").select("id")
    .or(`created_at.${fwd ? "gt" : "lt"}."${cur.created_at}",and(created_at.eq."${cur.created_at}",id.${fwd ? "gt" : "lt"}.${currentId})`)
    .eq("stage", "ME").eq("paper_id", ctx.paper)
    .order("created_at", { ascending: fwd }).order("id", { ascending: fwd }).limit(1);
  q = ctx.spec ? q.eq("specialisation_id", ctx.spec) : q.is("specialisation_id", null);
  q = ctx.grp ? q.eq("subject_group_id", ctx.grp) : q.is("subject_group_id", null);
  q = ctx.tab === "published" ? q.eq("status", "published") : ctx.tab === "ready" ? q.eq("status", "verified") : ctx.tab === "flagged" ? q.eq("flagged", true).in("status", ["awaiting_review", "draft", "ai_generated", "verified", "published"])
    : q.in("status", ["awaiting_review", "draft", "ai_generated"]);
  const { data } = await q;
  return data?.[0]?.id ?? null;
}

/** Neighbour in a "PE questions" section list (same order as the list: oldest first, like ME by subject). */
export async function adjacentPeId(ctx: Extract<QueueCtx, { kind: "pe" }>, currentId: string, dir: "next" | "prev"): Promise<string | null> {
  const db = await createClient();
  const { data: cur } = await db.from("questions").select("created_at").eq("id", currentId).maybeSingle();
  if (!cur) return null;
  const fwd = dir === "next";
  const WAITING = ["awaiting_review", "draft", "ai_generated"];
  let q = db.from("questions").select("id")
    .or(`created_at.${fwd ? "gt" : "lt"}."${cur.created_at}",and(created_at.eq."${cur.created_at}",id.${fwd ? "gt" : "lt"}.${currentId})`)
    .eq("stage", "PE").eq("subject_id", ctx.section).neq("origin", "current_affairs").eq("question_type", "mcq")
    .order("created_at", { ascending: fwd }).order("id", { ascending: fwd }).limit(1);
  q = ctx.tab === "published" ? q.eq("status", "published") : ctx.tab === "ready" ? q.eq("status", "verified")
    : ctx.tab === "flagged" ? q.eq("flagged", true).in("status", [...WAITING, "verified", "published"]) : q.in("status", WAITING);
  const { data } = await q;
  return data?.[0]?.id ?? null;
}

/** Neighbour in the Question bank list (same filters, newest-changed first). */
export async function adjacentBankId(ctx: Extract<QueueCtx, { kind: "bank" }>, currentId: string, dir: "next" | "prev"): Promise<string | null> {
  const db = await createClient();
  const { data: cur } = await db.from("questions").select("updated_at").eq("id", currentId).maybeSingle();
  if (!cur) return null;
  const f = ctx.f;
  const fwd = dir === "next"; // the list runs newest first, so "next" is older
  let q = db.from("questions").select("id")
    .or(`updated_at.${fwd ? "lt" : "gt"}."${cur.updated_at}",and(updated_at.eq."${cur.updated_at}",id.${fwd ? "lt" : "gt"}.${currentId})`)
    .order("updated_at", { ascending: !fwd }).order("id", { ascending: !fwd }).limit(1);
  q = f.status && ["awaiting_review", "draft", "revision_requested", "verified", "published", "rejected", "archived", "ai_generated"].includes(f.status) ? q.eq("status", f.status) : q.neq("status", "archived");
  if (f.stage === "PE" || f.stage === "ME") q = q.eq("stage", f.stage);
  if (/^[a-z_]{2,30}$/.test(f.type)) q = q.eq("question_type", f.type);
  if (["foundation", "standard", "advanced"].includes(f.difficulty)) q = q.eq("difficulty", f.difficulty);
  if (["original", "ai_generated", "historical_official", "current_affairs"].includes(f.origin)) q = q.eq("origin", f.origin);
  if (/^[0-9a-f-]{36}$/.test(f.subject)) q = q.eq("subject_id", f.subject);
  if (f.q.trim()) q = q.ilike("stem", `%${f.q.trim().replace(/[%_\\]/g, (m) => `\\${m}`)}%`);
  const { data } = await q;
  return data?.[0]?.id ?? null;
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
