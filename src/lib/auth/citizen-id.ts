import "server-only";
import { createAdminClient } from "@/lib/supabase/admin";

export const CITIZEN_ID_TAKEN_MESSAGE = "This Citizen ID number is already registered with another account. Check the number. If it is yours, sign in to that account or contact support.";

/** True when another account already uses this Citizen ID number (one number, one student). If the check cannot run, sign-up and saving still go on and the database stops a real duplicate. */
export async function isCitizenIdTaken(cid: string, exceptUserId?: string): Promise<boolean> {
  try {
    const { data, error } = await createAdminClient().rpc("citizen_id_taken", { _cid: cid, _except: exceptUserId ?? null });
    return !error && data === true;
  } catch {
    return false;
  }
}
