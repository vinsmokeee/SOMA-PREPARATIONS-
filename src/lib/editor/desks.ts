import "server-only";
import { createClient } from "@/lib/supabase/server";

/** Editor desks (founder, 1 Dec 2026). Which questions are on a desk is decided in the database (questions.desks). */
export const DESKS = [
  { code: "dzongkha", name: "Dzongkha", short: "Every question written in Dzongkha, whatever the subject (PE and ME), except Traditional Medicine." },
  { code: "drungtsho", name: "Drungtsho (Traditional Medicine)", short: "Traditional Medicine Paper II and Paper III." },
  { code: "english", name: "English", short: "Every question written in English, whatever the subject (PE and ME)." },
  { code: "microbiology", name: "Microbiology", short: "Microbiology Technical Paper III." },
  { code: "biotechnology", name: "Biotechnology", short: "Biotechnology Technical Paper III." },
  { code: "pe", name: "PE (Preliminary Examination)", short: "All Preliminary Examination questions." },
] as const;
export type DeskCode = (typeof DESKS)[number]["code"];
export const isDesk = (v: unknown): v is DeskCode => typeof v === "string" && DESKS.some((d) => d.code === v);
export const deskName = (code: string) => DESKS.find((d) => d.code === code)?.name ?? code;

export const TABS = [
  { key: "flagged", label: "Flagged", hint: "Claude was not sure of these: check them first." },
  { key: "needs_answers", label: "Needs answers", hint: "No correct option or model answer yet: please add it." },
  { key: "review", label: "To review", hint: "Not yet verified." },
  { key: "verified", label: "Verified", hint: "Checked by an editor, waiting for the founder to publish." },
  { key: "published", label: "Published", hint: "Live for students." },
  { key: "all", label: "All", hint: "Everything on this desk." },
] as const;
export type TabKey = (typeof TABS)[number]["key"];
export const isTab = (v: unknown): v is TabKey => typeof v === "string" && TABS.some((t) => t.key === v);

/** The signed-in user's desks (the super administrator has all of them). */
export async function getMyDesks(): Promise<DeskCode[]> {
  const db = await createClient();
  const { data } = await db.rpc("my_desks");
  return ((data ?? []) as string[]).filter(isDesk);
}

export type DeskCounts = Record<TabKey, number>;
export async function getDeskCounts(desk: DeskCode): Promise<DeskCounts> {
  const db = await createClient();
  const { data } = await db.rpc("desk_counts", { _desk: desk });
  const d = (data ?? {}) as Partial<DeskCounts>;
  return { flagged: d.flagged ?? 0, needs_answers: d.needs_answers ?? 0, review: d.review ?? 0, verified: d.verified ?? 0, published: d.published ?? 0, all: d.all ?? 0 };
}
