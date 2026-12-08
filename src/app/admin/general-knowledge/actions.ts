"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission, AuthorizationError, getActionUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

async function guard(): Promise<ActionState | null> {
  try { await assertPermission("resources.manage"); return null; }
  catch (e) { return { status: "error", message: e instanceof AuthorizationError ? e.message : "Not allowed." }; }
}
const done = (message: string): ActionState => { revalidatePath("/admin/general-knowledge"); revalidatePath("/dashboard/general-knowledge"); return { status: "success", message }; };

const ACTIONS = { verify: "draft", publish: "verified", unpublish: "published", reject: "draft", draft: "rejected" } as const; // action -> status it may start from
type Op = keyof typeof ACTIONS;

function patch(op: Op, userId: string): Record<string, unknown> {
  const now = new Date().toISOString();
  switch (op) {
    case "verify": return { status: "verified", verified_by: userId };
    case "publish": return { status: "published", published_at: now };
    case "unpublish": return { status: "verified", published_at: null };
    case "reject": return { status: "rejected", published_at: null };
    case "draft": return { status: "draft", published_at: null };
  }
}

/** One note: verify (checked), publish, take down, reject or return to draft. Only from the allowed status. */
export async function gkStatusAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const denied = await guard(); if (denied) return denied;
  const p = z.object({ id: z.uuid(), op: z.enum(["verify", "publish", "unpublish", "reject", "draft"]) }).safeParse(Object.fromEntries(formData));
  if (!p.success) return { status: "error", message: "Invalid request." };
  const user = await getActionUser(); if (!user) return { status: "error", message: "Please sign in again." };
  const db = await createClient();
  const { data, error } = await db.from("gk_notes").update(patch(p.data.op, user.id)).eq("id", p.data.id).eq("status", ACTIONS[p.data.op]).select("id");
  if (error) return { status: "error", message: "Could not update the note." };
  if (!data?.length) return { status: "error", message: "The note changed meanwhile. Refresh the page." };
  return done("Saved.");
}

/** Everything in one status (optionally one topic) moves on together: draft -> verified, or verified -> published. */
export async function gkBulkAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const denied = await guard(); if (denied) return denied;
  const p = z.object({ op: z.enum(["verify", "publish"]), topic: z.string().max(40).optional(), expected: z.coerce.number().int().min(1) }).safeParse(Object.fromEntries(formData));
  if (!p.success) return { status: "error", message: "Invalid request." };
  const user = await getActionUser(); if (!user) return { status: "error", message: "Please sign in again." };
  const db = await createClient();
  let q = db.from("gk_notes").select("id", { count: "exact", head: true }).eq("status", ACTIONS[p.data.op]);
  if (p.data.topic) q = q.eq("topic", p.data.topic);
  const { count } = await q;
  if (count !== p.data.expected) return { status: "error", message: "The list changed while you were looking. Refresh and check the number again." };
  let u = db.from("gk_notes").update(patch(p.data.op, user.id)).eq("status", ACTIONS[p.data.op]);
  if (p.data.topic) u = u.eq("topic", p.data.topic);
  const { data, error } = await u.select("id");
  if (error) return { status: "error", message: "Could not update the notes." };
  return done(`${data?.length ?? 0} notes updated.`);
}

/** Edit the wording. A published note that is edited goes back to "verified" so it is checked again. */
export async function gkEditAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const denied = await guard(); if (denied) return denied;
  const p = z.object({ id: z.uuid(), fact: z.string().trim().min(10).max(300), explanation: z.string().trim().min(10).max(500) }).safeParse(Object.fromEntries(formData));
  if (!p.success) return { status: "error", message: "Fact: 10-300 characters. Explanation: 10-500 characters." };
  const db = await createClient();
  const { error } = await db.from("gk_notes").update({ fact: p.data.fact, explanation: p.data.explanation }).eq("id", p.data.id);
  if (error) return { status: "error", message: error.message.includes("gk_notes_fact_uniq") ? "Another note already has this fact." : "Could not save." };
  return done("Wording saved.");
}
