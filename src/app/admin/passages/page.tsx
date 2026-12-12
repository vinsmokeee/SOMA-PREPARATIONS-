import type { Metadata } from "next";
import { PassageListView } from "@/components/admin/passage-pages";
import { requirePermission } from "@/lib/auth/dal";

export const metadata: Metadata = { title: "Passages" };

export default async function PassagesPage({ searchParams }: PageProps<"/admin/passages">) {
  await requirePermission("admin.access", "/admin/passages");
  const sp = await searchParams;
  return <PassageListView base="/admin/passages" title="Reading passages" all={sp.all === "1"} />;
}
