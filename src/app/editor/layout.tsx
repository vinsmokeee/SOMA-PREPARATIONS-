import { redirect } from "next/navigation";
import { AppShell } from "@/components/app/app-shell";
import type { NavSection } from "@/components/app/app-nav";
import { requireUser } from "@/lib/auth/dal";
import { getDesks, getMyDesks } from "@/lib/editor/desks";

export const instant = false;

/** Editor desks: subject editors see and review only the questions on their own desks (founder, 1 Dec 2026). */
export default async function EditorLayout({ children }: LayoutProps<"/editor">) {
  const user = await requireUser("/editor");
  const mine = await getMyDesks();
  const desks = (await getDesks()).filter((d) => mine.includes(d.code));
  if (mine.length === 0) redirect("/dashboard?notice=forbidden");
  const sections: NavSection[] = [
    ...(user.isSuperAdmin ? [] : [{ title: "My subjects", items: desks.map((d) => ({ href: `/editor/${d.code}`, label: d.kind === "group" ? `${d.name} (Paper II)` : d.name })) }]),
    { items: user.isSuperAdmin ? [{ href: "/editor/subjects", label: "ME by subject" }, { href: "/editor/pe", label: "PE questions" }, { href: "/editor/current-affairs", label: "Current affairs questions" }, { href: "/admin/editors", label: "Editors" }, { href: "/admin", label: "Administration" }] : [{ href: "/dashboard", label: "Student view" }] },
  ];
  return (
    <AppShell area="admin" home="/editor" sections={sections} user={{ name: user.fullName, email: user.email, roleLabel: user.isSuperAdmin ? "Super administrator" : "Editor" }}>
      {children}
    </AppShell>
  );
}
