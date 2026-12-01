"use server";

import { revalidatePath } from "next/cache";
import { z } from "zod";
import type { ActionState } from "@/components/app/action-form";
import { getCurrentUser } from "@/lib/auth/dal";
import { getMyDesks } from "@/lib/editor/desks";
import { createClient } from "@/lib/supabase/server";

const flagSchema = z.object({ id: z.uuid(), desk: z.string().max(20), flagged: z.enum(["1", "0"]), note: z.string().trim().max(1000).optional() });

/** Flag a question for checking, or remove the flag when it looks correct (desk editors; RLS limits the rows). */
export async function setFlagAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  const parsed = flagSchema.safeParse({ id: formData.get("id"), desk: formData.get("desk"), flagged: formData.get("flagged"), note: formData.get("note") ?? undefined });
  if (!parsed.success) return { status: "error", message: "Invalid request." };
  const user = await getCurrentUser();
  if (!user || (await getMyDesks()).length === 0) return { status: "error", message: "You do not have permission for this action." };
  const db = await createClient();
  const { error } = await db.rpc("set_question_flag", { _id: parsed.data.id, _flagged: parsed.data.flagged === "1", _note: parsed.data.note ?? null });
  if (error) return { status: "error", message: "The flag could not be changed." };
  revalidatePath(`/editor/${parsed.data.desk}`);
  revalidatePath(`/editor/${parsed.data.desk}/q/${parsed.data.id}`);
  return { status: "success", message: parsed.data.flagged === "1" ? "Flagged for checking." : "Flag removed." };
}
