"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission, AuthorizationError } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

async function guard(): Promise<ActionState | null> {
  try { await assertPermission("users.manage"); return null; }
  catch (e) { return { status: "error", message: e instanceof AuthorizationError ? e.message : "Not allowed." }; }
}
const MAP: Record<string, string> = {
  SWITCHED_OFF: "The deletion switch is OFF. Turn it on first.", NOT_DUE: "Not due yet. Deletion is allowed only 10 days after the last ME exam day.",
  COUNT_CHANGED: "The list changed while you were checking. Open the page again and check the numbers.", INVALID_INPUT: "Type the confirmation words exactly.",
  "Missing permission": "Only the main administrator (super admin) can do this.",
};
const fail = (e: { message: string }): ActionState => ({ status: "error", message: Object.entries(MAP).find(([k]) => e.message.includes(k))?.[1] ?? "Could not do this." });

export async function setRetentionSwitchAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const d = await guard(); if (d) return d;
  const p = z.object({ enabled: z.enum(["true", "false"]) }).safeParse(Object.fromEntries(formData));
  if (!p.success) return { status: "error", message: "Invalid request." };
  const db = await createClient();
  const { error } = await db.rpc("admin_retention_set_enabled", { _enabled: p.data.enabled === "true" });
  if (error) return fail(error);
  revalidatePath("/admin/retention");
  return { status: "success", message: p.data.enabled === "true" ? "Switch is ON. Nothing is deleted until you press the delete button." : "Switch is OFF." };
}

export async function runRetentionAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const d = await guard(); if (d) return d;
  const p = z.object({ cycle: z.uuid(), expected: z.coerce.number().int().min(0), confirm: z.string() }).safeParse(Object.fromEntries(formData));
  if (!p.success) return { status: "error", message: "Invalid request." };
  const db = await createClient();
  const { data, error } = await db.rpc("admin_retention_run", { _cycle: p.data.cycle, _expected: p.data.expected, _confirm: p.data.confirm.trim() });
  if (error) return fail(error);
  revalidatePath("/admin/retention");
  return { status: "success", message: `Done. ${data ?? 0} student accounts were closed. If more are left, open the page again and repeat.` };
}
