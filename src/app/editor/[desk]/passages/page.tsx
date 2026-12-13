import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { PassageListView } from "@/components/admin/passage-pages";
import { getMyDesks, isDesk } from "@/lib/editor/desks";

export const metadata: Metadata = { title: "Passages" };

export default async function DeskPassagesPage({ params, searchParams }: PageProps<"/editor/[desk]/passages">) {
  const { desk } = await params;
  if (!(await isDesk(desk)) || !(await getMyDesks()).includes(desk)) notFound();
  const sp = await searchParams;
  return <PassageListView base={`/editor/${desk}/passages`} title="Reading passages" all={sp.all === "1"} />;
}
