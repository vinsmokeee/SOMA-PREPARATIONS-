import "server-only";
import { cache } from "react";
import { createClient } from "@/lib/supabase/server";

/** Editor desks (founder, 1 Dec 2026; subject desks 13 Dec 2026). The list lives in the database (editor_desks); which questions are on a desk is decided there too (questions.desks). */
export type Desk = { code: string; name: string; short: string; kind: "base" | "group" | "subject" };
export type DeskCode = string;
const DESK_CODE = /^[a-z][a-z0-9_-]{1,60}$/;
export const isDeskCode = (v: unknown): v is string => typeof v === "string" && DESK_CODE.test(v);

/** Every desk, main desks first, then Paper II groups, then Paper III subjects (A to Z). Once per request. */
export const getDesks = cache(async (): Promise<Desk[]> => {
  const db = await createClient();
  const { data } = await db.from("editor_desks").select("code, name, description, kind, sort_order").order("sort_order").order("name");
  const rank = { base: 0, group: 1, subject: 2 } as const;
  return ((data ?? []) as { code: string; name: string; description: string; kind: Desk["kind"]; sort_order: number }[])
    .map((d) => ({ code: d.code, name: d.name, short: d.description, kind: d.kind }))
    .sort((a, b) => rank[a.kind] - rank[b.kind]);
});
export const isDesk = async (v: unknown): Promise<boolean> => isDeskCode(v) && (await getDesks()).some((d) => d.code === v);
export const deskNameOf = (desks: Desk[], code: string) => desks.find((d) => d.code === code)?.name ?? code;

export const TABS = [
  { key: "flagged", label: "Flagged", hint: "Claude was not sure of these: check them first. Published ones are listed too." },
  { key: "needs_answers", label: "Needs answers", hint: "No correct option or model answer yet: please add it." },
  { key: "review", label: "To review", hint: "Not yet verified." },
  { key: "verified", label: "Ready to publish", hint: "Edited by an editor, waiting for the founder to publish." },
  { key: "published", label: "Published", hint: "Live for students." },
  { key: "all", label: "All", hint: "Everything on this desk." },
] as const;
export type TabKey = (typeof TABS)[number]["key"];
export const isTab = (v: unknown): v is TabKey => typeof v === "string" && TABS.some((t) => t.key === v);

/** The signed-in user's desks (the super administrator has all of them). */
export async function getMyDesks(): Promise<DeskCode[]> {
  const db = await createClient();
  const { data } = await db.rpc("my_desks");
  return ((data ?? []) as string[]).filter(isDeskCode);
}

export type DeskCounts = Record<TabKey, number>;
export async function getDeskCounts(desk: string): Promise<DeskCounts> {
  const db = await createClient();
  const { data } = await db.rpc("desk_counts", { _desk: desk });
  const d = (data ?? {}) as Partial<DeskCounts>;
  return { flagged: d.flagged ?? 0, needs_answers: d.needs_answers ?? 0, review: d.review ?? 0, verified: d.verified ?? 0, published: d.published ?? 0, all: d.all ?? 0 };
}
