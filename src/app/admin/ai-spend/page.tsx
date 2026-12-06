import type { Metadata } from "next";
import { can, requirePermission } from "@/lib/auth/dal";
import type { FundsData } from "@/lib/ai/funds";
import { createClient } from "@/lib/supabase/server";
import { AiSpendView, type Spend } from "./view";

export const metadata: Metadata = { title: "AI spend" };

export default async function AiSpendPage() {
  const user = await requirePermission("ai.run", "/admin/ai-spend");
  const db = await createClient();
  const [{ data, error }, { data: fundsData }] = await Promise.all([db.rpc("admin_ai_spend", { _weeks: 8 }), db.rpc("admin_ai_funds")]);
  const spend = (data ?? { weeks: [], students: [], exams: [] }) as Spend;
  return <AiSpendView spend={spend} error={Boolean(error)} funds={(fundsData ?? null) as FundsData | null} canRecord={can(user, "settings.manage")} />;
}
