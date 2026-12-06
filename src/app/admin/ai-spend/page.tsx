import type { Metadata } from "next";
import { requirePermission } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { AiSpendView, type Spend } from "./view";

export const metadata: Metadata = { title: "AI spend" };

export default async function AiSpendPage() {
  await requirePermission("ai.run", "/admin/ai-spend");
  const db = await createClient();
  const { data, error } = await db.rpc("admin_ai_spend", { _weeks: 8 });
  const spend = (data ?? { weeks: [], students: [], exams: [] }) as Spend;
  return <AiSpendView spend={spend} error={Boolean(error)} />;
}
