import type { Metadata } from "next";
import { redirect } from "next/navigation";
import { AuthCard } from "../auth-ui";
import { requireUser } from "@/lib/auth/dal";
import { safeRedirectPath } from "@/lib/utils";
import { TwoStepCodeForm } from "./code-form";

export const metadata: Metadata = { title: "Two-step login" };
export const instant = false;

export default async function TwoStepPage({ searchParams }: PageProps<"/two-step">) {
  const sp = await searchParams;
  const next = safeRedirectPath(sp.next, "/admin");
  const user = await requireUser(`/two-step?next=${encodeURIComponent(next)}`);
  if (!user.needsTwoStep) redirect(next);
  return (
    <AuthCard title="Enter your code" description="Your account has two-step login. Open the Passwords app (or your authenticator app) and enter the 6-digit code for Merit Guide.">
      <TwoStepCodeForm next={next} />
    </AuthCard>
  );
}
