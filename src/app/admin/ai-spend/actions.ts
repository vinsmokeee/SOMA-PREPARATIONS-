"use server";

import { revalidatePath } from "next/cache";
import type { ActionState } from "@/components/app/action-form";
import { assertPermission, AuthorizationError } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { aiFundsSchema } from "@/lib/validation/ai-funds";

export async function recordAiFundsAction(_prev: ActionState, formData: FormData): Promise<ActionState> {
  try {
    await assertPermission("settings.manage");
  } catch (e) {
    return { status: "error", message: e instanceof AuthorizationError ? e.message : "Not allowed." };
  }
  const parsed = aiFundsSchema.safeParse({
    kind: formData.get("kind"),
    amount_usd: formData.get("amount_usd"),
    note: (formData.get("note") as string | null) || undefined,
  });
  if (!parsed.success) return { status: "error", message: parsed.error.issues[0]?.message ?? "Check the amount." };
  const db = await createClient();
  const { error } = await db.from("ai_funds").insert({ kind: parsed.data.kind, amount_usd: parsed.data.amount_usd, note: parsed.data.note ?? null });
  if (error) return { status: "error", message: "The entry could not be saved." };
  revalidatePath("/admin/ai-spend");
  revalidatePath("/admin");
  return { status: "success", message: parsed.data.kind === "added" ? "Funds recorded." : "Balance recorded. Spending is counted from now." };
}
