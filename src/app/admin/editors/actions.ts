"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission } from "@/lib/auth/dal";
import { getDesks, isDeskCode } from "@/lib/editor/desks";
import { createClient } from "@/lib/supabase/server";

const schema = z.object({ email: z.string().trim().toLowerCase().max(200).pipe(z.email()), desk: z.string().refine(isDeskCode) });

/** Give an e-mail access to an editor desk. Without an account yet, it becomes an invitation claimed at sign-up. */
export async function grantDeskAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  try { await assertPermission("users.manage"); } catch { return { status: "error", message: "Only the super administrator can give editor access." }; }
  // One or more desks can be ticked at once (founder, 12 Dec 2026).
  const desks = [...new Set(formData.getAll("desk").map(String))].filter(isDeskCode);
  const known = new Set((await getDesks()).map((d) => d.code));
  for (const d of desks) if (!known.has(d)) return { status: "error", message: "That subject does not exist." };
  const email = z.string().trim().toLowerCase().max(200).pipe(z.email()).safeParse(formData.get("email"));
  if (!email.success || desks.length === 0) return { status: "error", message: "Enter a valid e-mail address and tick at least one subject." };
  const db = await createClient();
  let granted = 0;
  for (const desk of desks) {
    const { data, error } = await db.rpc("grant_editor_desk", { _email: email.data, _desk: desk });
    if (error) return { status: "error", message: "Access could not be given." };
    if (data === "granted") granted++;
  }
  revalidatePath("/admin/editors");
  return { status: "success", message: granted > 0
    ? `${email.data} can now use ${desks.length === 1 ? "the desk" : `${desks.length} desks`}.`
    : `${email.data} has no account yet: the access opens automatically when they sign up with this e-mail.` };
}

export async function revokeDeskAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  try { await assertPermission("users.manage"); } catch { return { status: "error", message: "Only the super administrator can remove editor access." }; }
  const parsed = schema.safeParse({ email: formData.get("email"), desk: formData.get("desk") });
  if (!parsed.success) return { status: "error", message: "Invalid request." };
  const db = await createClient();
  const { error } = await db.rpc("revoke_editor_desk", { _email: parsed.data.email, _desk: parsed.data.desk });
  if (error) return { status: "error", message: "Access could not be removed." };
  revalidatePath("/admin/editors");
  return { status: "success", message: "Access removed." };
}
