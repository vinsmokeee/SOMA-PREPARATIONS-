import type { Metadata } from "next";
import { StudentsView, STUDENT_PAGE, STUDENT_PLANS, type StudentRow } from "@/components/admin/students-view";
import { requirePermission } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "Students" };

/** Founder, 12 Dec 2026: tap "Students" on the admin home to see every student, labelled PE / ME / Free, and search them. */
export default async function StudentsPage({ searchParams }: PageProps<"/admin/students">) {
  await requirePermission("users.manage", "/admin/students");
  const sp = await searchParams;
  const str = (v: unknown) => (typeof v === "string" ? v : "");
  const q = str(sp.q).trim().slice(0, 100);
  const by = ["name", "id", "email"].includes(str(sp.by)) ? str(sp.by) : "name";
  const plan = STUDENT_PLANS.some(([k]) => k === str(sp.plan)) ? str(sp.plan) : "all";
  const page = Math.max(1, Number(str(sp.page)) || 1);
  const db = await createClient();
  const { data, error } = await db.rpc("admin_students_list", { _search: q || undefined, _by: by, _plan: plan, _limit: STUDENT_PAGE, _offset: (page - 1) * STUDENT_PAGE });
  const rows = (data ?? []) as StudentRow[];
  return <StudentsView rows={rows} total={Number(rows[0]?.total ?? 0)} q={q} by={by} plan={plan} page={page} error={Boolean(error)} />;
}
