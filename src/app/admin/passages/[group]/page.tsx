import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { PassageView } from "@/components/admin/passage-pages";
import { requirePermission } from "@/lib/auth/dal";

export const metadata: Metadata = { title: "Passage" };

export default async function PassagePage({ params, searchParams }: PageProps<"/admin/passages/[group]">) {
  const { group } = await params;
  if (!/^[a-z0-9-]{3,60}$/.test(group)) notFound();
  await requirePermission("admin.access", `/admin/passages/${group}`);
  const sp = await searchParams;
  return <PassageView base="/admin/passages" group={group} done={sp.done === "1"} />;
}
