import { Suspense, type ReactNode } from "react";
import { ShellLoading } from "@/components/app/loading-block";
import { AppShell } from "@/components/app/app-shell";
import type { NavItem, NavSection } from "@/components/app/app-nav";
import { can, requirePermission } from "@/lib/auth/dal";
import { ROLE_LABELS, type Permission } from "@/lib/auth/permissions";

export const instant = false;

// Hidden from the menu at the founder's request (18 Dec 2026): AI question drafts, Imports, Historical papers, Permissions,
// Examinations. The pages still exist (open by address); put the lines back to show them again.
export default function AdminLayout({ children }: LayoutProps<"/admin">) {
  // The frame shows at once; the access check and the menu follow inside it. Every page also checks access itself.
  return <Suspense fallback={<ShellLoading home="/admin" />}><Shell>{children}</Shell></Suspense>;
}

async function Shell({ children }: { children: ReactNode }) {
  const user = await requirePermission("admin.access", "/admin");

  const item = (href: string, label: string, permission: Permission, exact = false): NavItem[] =>
    can(user, permission) ? [{ href, label, exact }] : [];

  const sections: NavSection[] = [
    { items: [{ href: "/admin", label: "Overview", exact: true }, { href: "/admin/status", label: "Setup status" }] },
    {
      title: "Examinations",
      items: [
        ...item("/admin/exam-structure", "Examination structure", "exam_config.manage"),
        ...item("/admin/syllabus", "Subjects & topics", "syllabus.manage"),
        ...item("/admin/training", "Daily training", "reports.view"),
      ],
    },
    {
      title: "Content",
      items: [
        ...item("/admin/questions", "Question bank", "questions.create").concat(can(user, "questions.create") ? [] : item("/admin/questions", "Question bank", "questions.review")),
        ...item("/admin/evaluations", "Written-answer evaluation", "evaluations.assign"),
        ...item("/admin/ai-spend", "AI spend", "ai.run"),
        ...item("/admin/current-affairs", "Current affairs", "ca.manage"),
        ...(user.isSuperAdmin ? [{ href: "/editor/subjects", label: "ME by subject" }, { href: "/editor/pe", label: "PE questions" }, { href: "/editor/current-affairs", label: "Current affairs questions" }] : []),
      ],
    },
    {
      title: "Business",
      items: [
        ...item("/admin/packages", "Packages & pricing", "packages.manage"),
        ...item("/admin/commerce", "Orders & payments", "payments.verify"),
        ...item("/admin/students", "Students", "users.manage"),
        ...item("/admin/users", "Users & roles", "users.manage"),
        ...item("/admin/editors", "Editors", "users.manage"),
        ...item("/admin/security", "Account security", "users.manage"),
        ...item("/admin/messages", "Support messages", "support.manage"),
        ...item("/admin/audit", "Audit log", "audit.read"),
        ...(user.isSuperAdmin ? [{ href: "/admin/retention", label: "Student data deletion" }] : []),
      ],
    },
    { items: [{ href: "/dashboard/security", label: "My security (two-step login)" }, { href: "/dashboard", label: "Student view" }] },
  ];
  const primaryRole = user.isSuperAdmin ? "super_admin" : (user.roles.find((r) => r !== "student") ?? "student");
  return (
    <AppShell area="admin" sections={sections} user={{ name: user.fullName, email: user.email, roleLabel: ROLE_LABELS[primaryRole] }}>
      {children}
    </AppShell>
  );
}
