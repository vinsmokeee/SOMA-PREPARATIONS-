import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { PassageListView } from "@/components/admin/passage-pages";
import { getMyDesks, isDesk } from "@/lib/editor/desks";

export const metadata: Metadata = { title: "Passages" };

export default async function DeskPassagesPage({ params }: PageProps<"/editor/[desk]/passages">) {
  const { desk } = await params;
  if (!isDesk(desk) || !(await getMyDesks()).includes(desk)) notFound();
  return <PassageListView base={`/editor/${desk}/passages`} title="Reading passages" />;
}
