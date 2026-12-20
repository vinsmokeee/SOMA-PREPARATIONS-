"use server";

import { revalidatePath } from "next/cache";
import { CITIZEN_ID_TAKEN_MESSAGE, isCitizenIdTaken } from "@/lib/auth/citizen-id";
import { getActionUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { toFieldErrors, type FieldErrors } from "@/lib/validation/auth";
import { profileSchema } from "@/lib/validation/profile";

export type ProfileState = { status: "idle" | "success" | "error"; message?: string; fieldErrors?: FieldErrors };

export async function updateProfile(_prev: ProfileState, formData: FormData): Promise<ProfileState> {
  const user = await getActionUser();
  if (!user) return { status: "error", message: "Your session has expired. Please sign in again." };

  const parsed = profileSchema.safeParse({
    citizenId: formData.get("citizenId") ?? "",
    fullName: formData.get("fullName"),
    phone: formData.get("phone"),
    dzongkhag: formData.get("dzongkhag"),
    targetCycle: formData.get("targetCycle"),
  });
  if (!parsed.success) return { status: "error", fieldErrors: toFieldErrors(parsed.error) };

  if (await isCitizenIdTaken(parsed.data.citizenId, user.id)) {
    return { status: "error", fieldErrors: { citizenId: CITIZEN_ID_TAKEN_MESSAGE } };
  }

  const supabase = await createClient();
  const { error } = await supabase
    .from("profiles")
    .update({
      full_name: parsed.data.fullName,
      citizen_id: parsed.data.citizenId,
      phone: parsed.data.phone,
      dzongkhag: parsed.data.dzongkhag,
      target_cycle: parsed.data.targetCycle,
    })
    .eq("id", user.id);
  if (error?.code === "23505") return { status: "error", fieldErrors: { citizenId: CITIZEN_ID_TAKEN_MESSAGE } };
  if (error) return { status: "error", message: "Your profile could not be saved. Please try again." };
  revalidatePath("/dashboard", "layout");
  return { status: "success", message: "Profile saved." };
}
