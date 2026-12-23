import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { requireUser } from "@/lib/auth/dal";
import { createClient } from "@/lib/supabase/server";
import { ProfileForm } from "./profile-form";
import { entryLabel, loadMyEntry } from "@/components/app/entry-summary";

export const metadata: Metadata = { title: "Profile" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

export default async function ProfilePage() {
  const user = await requireUser("/dashboard/profile");
  const supabase = await createClient();
  const [{ data: profile }, { data: cycles }, entry] = await Promise.all([
    supabase.from("profiles").select("full_name, citizen_id, phone, dzongkhag, target_cycle").eq("id", user.id).maybeSingle(),
    supabase.from("exam_cycles").select("name, year").gte("year", 2026).order("year"),
    loadMyEntry(user.id),
  ]);
  return (
    <>
      <PageTitle title="Profile" description="Keep your details up to date." />
      <div className="grid gap-6 lg:grid-cols-[1fr_320px]">
        <Card>
          <CardContent className="pt-6">
            <ProfileForm
              values={{
                fullName: profile?.full_name ?? "",
                citizenId: profile?.citizen_id ?? "",
                phone: profile?.phone ?? "",
                dzongkhag: profile?.dzongkhag ?? "",
                targetCycle: profile?.target_cycle ?? "",
              }}
              cycles={(cycles ?? []).map((c) => c.name as string)}
            />
          </CardContent>
        </Card>
        <div className="space-y-6 self-start">
        <Card>
          <CardHeader>
            <CardTitle>My examination</CardTitle>
          </CardHeader>
          <CardContent className="space-y-2 text-sm">
            <p className="text-muted-foreground">Preparing for</p>
            <p className="font-medium text-ink">{entry.pathway === "both" ? "PE and ME" : entry.pathway ?? "Not chosen"}</p>
            <p className="pt-1 text-muted-foreground">ME entry</p>
            <p className="font-medium text-ink">{entryLabel(entry)}</p>
            {/* The subject cannot be changed once chosen (founder, 19 Dec 2026): no Change link here. Someone who has not chosen yet gets a way in. */}
            {!entry.pathway ? <Link href="/dashboard/welcome" className="inline-block pt-2 font-medium text-primary hover:underline">Choose</Link> : null}
          </CardContent>
        </Card>
        <Card>
          <CardHeader>
            <CardTitle>Sign-in details</CardTitle>
          </CardHeader>
          <CardContent className="space-y-2 text-sm">
            <p className="text-muted-foreground">Email</p>
            <p className="font-medium text-ink">{user.email}</p>
            <Link href="/forgot-password" className="inline-block pt-2 font-medium text-primary hover:underline">Change password</Link>
          </CardContent>
        </Card>
        </div>
      </div>
    </>
  );
}
