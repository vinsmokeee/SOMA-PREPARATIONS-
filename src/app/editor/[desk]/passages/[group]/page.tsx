import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { PassageView } from "@/components/admin/passage-pages";
import { getMyDesks, isDesk } from "@/lib/editor/desks";

export const metadata: Metadata = { title: "Passage" };

export default async function DeskPassagePage({ params, searchParams }: PageProps<"/editor/[desk]/passages/[group]">) {
  const { desk, group } = await params;
  if (!(await isDesk(desk)) || !(await getMyDesks()).includes(desk) || !/^[a-z0-9-]{3,60}$/.test(group)) notFound();
  const sp = await searchParams;
  return <PassageView base={`/editor/${desk}/passages`} group={group} done={sp.done === "1"} />;
}
