"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission } from "@/lib/auth/dal";
import { DESKS } from "@/lib/editor/desks";
import { createClient } from "@/lib/supabase/server";

const deskCodes = DESKS.map((d) => d.code) as [string, ...string[]];
const schema = z.object({ email: z.string().trim().toLowerCase().max(200).pipe(z.email()), desk: z.enum(deskCodes) });

/** Give an e-mail access to an editor desk. Without an account yet, it becomes an invitation claimed at sign-up. */
export async function grantDeskAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  try { await assertPermission("users.manage"); } catch { return { status: "error", message: "Only the super administrator can give editor access." }; }
  const parsed = schema.safeParse({ email: formData.get("email"), desk: formData.get("desk") });
  if (!parsed.success) return { status: "error", message: "Enter a valid e-mail address and choose a desk." };
  const db = await createClient();
  const { data, error } = await db.rpc("grant_editor_desk", { _email: parsed.data.email, _desk: parsed.data.desk });
  if (error) return { status: "error", message: "Access could not be given." };
  revalidatePath("/admin/editors");
  return { status: "success", message: data === "granted"
    ? `${parsed.data.email} can now use the desk.`
    : `${parsed.data.email} has no account yet: the desk opens automatically when they sign up with this e-mail.` };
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
