import type { Metadata } from "next";
import { StudentsView, STUDENT_PAGE, STUDENT_PLANS, type StudentRow } from "@/components/admin/students-view";
import { requirePermission } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";

export const metadata: Metadata = { title: "Students" };
// Kept in the browser for 1 minute, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 60;

/** Founder, 12 Dec 2026: tap "Students" on the admin home to see every student, labelled PE / ME / Free, and search them. */
export default async function StudentsPage({ searchParams }: PageProps<"/admin/students">) {
  await requirePermission("users.manage", "/admin/students");
  const sp = await searchParams;
  const str = (v: unknown) => (typeof v === "string" ? v : "");
  const q = str(sp.q).trim().slice(0, 100);
  // One search box: digits are an ID number, text with @ is an email, anything else is a name.
  const by = /^[0-9 -]+$/.test(q) ? "id" : q.includes("@") ? "email" : "name";
  const search = by === "id" ? q.replace(/[\s-]/g, "") : q;
  const plan = STUDENT_PLANS.some(([k]) => k === str(sp.plan)) ? str(sp.plan) : "all";
  const page = Math.max(1, Number(str(sp.page)) || 1);
  const db = await createClient();
  const { data, error } = await db.rpc("admin_students_list", { _search: search || undefined, _by: by, _plan: plan, _limit: STUDENT_PAGE, _offset: (page - 1) * STUDENT_PAGE });
  const rows = (data ?? []) as StudentRow[];
  return <StudentsView rows={rows} total={Number(rows[0]?.total ?? 0)} q={q} plan={plan} page={page} error={Boolean(error)} />;
}
