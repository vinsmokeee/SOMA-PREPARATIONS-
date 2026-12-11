import type { Metadata } from "next";
import { PassageListView } from "@/components/admin/passage-pages";
import { requirePermission } from "@/lib/auth/dal";

export const metadata: Metadata = { title: "Passages" };

export default async function PassagesPage() {
  await requirePermission("admin.access", "/admin/passages");
  return <PassageListView base="/admin/passages" title="Reading passages" />;
}
