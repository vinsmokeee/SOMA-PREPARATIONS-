import type { Metadata } from "next";
import { PageTitle } from "@/components/app/app-shell";
import { OmrPractice } from "@/components/exam/omr-practice";
import { requireUser } from "@/lib/auth/dal";

export const metadata: Metadata = { title: "OMR sketch practice" };
// Kept in the browser for 3 minutes, so Back and repeat taps are instant; any save clears it. See docs/PERFORMANCE_AUDIT.md.
export const unstable_dynamicStaleTime = 180;

export default async function OmrPracticePage() {
  await requireUser("/dashboard/omr-practice");
  return (
    <>
      <PageTitle title="OMR sketch practice" description="Shade the answer circles the way a scanner needs them, before the real exam." />
      <OmrPractice />
    </>
  );
}
