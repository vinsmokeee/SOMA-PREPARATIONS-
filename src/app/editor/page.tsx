import type { Metadata } from "next";
import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { getCurrentUser } from "@/lib/auth/dal";
import { getDesks, getDeskCounts, getMyDesks } from "@/lib/editor/desks";

export const metadata: Metadata = { title: "Editor desks" };

export default async function EditorHome() {
  const me = await getCurrentUser();
  const mine = await getMyDesks();
  // The founder opens subject desks through "ME by subject"; here he sees the main desks. Editors see the desks they were given.
  const desks = (await getDesks()).filter((d) => mine.includes(d.code) && (!me?.isSuperAdmin || d.kind === "base"));
  const counts = await Promise.all(desks.map((d) => getDeskCounts(d.code)));
  return (
    <>
      <PageTitle title="Editor desks" description="Check the flagged questions first, then add missing answers, then review the rest. Verified questions are published by the founder." />
      {me?.isSuperAdmin ? (
        <Link href="/editor/subjects" className="mb-4 block rounded-2xl bg-primary-soft p-5 ring-1 ring-primary/20 hover:bg-primary-soft/70">
          <h2 className="text-lg font-bold text-ink">ME by subject</h2>
          <p className="mt-1 text-sm text-muted-foreground">Every ME paper and subject with what is waiting. Open one, tick and publish.</p>
        </Link>
      ) : null}
      <div className="grid gap-4 sm:grid-cols-2">
        {desks.map((d, i) => (
          <Link key={d.code} href={`/editor/${d.code}`} className="rounded-2xl border border-border p-5 hover:bg-muted">
            <h2 className="text-lg font-bold text-ink">{d.name}</h2>
            <p className="mt-1 text-sm text-muted-foreground">{d.short}</p>
            <dl className="mt-4 grid grid-cols-3 gap-2 text-center text-sm">
              <Stat label="Flagged" value={counts[i].flagged} strong />
              <Stat label="Needs answers" value={counts[i].needs_answers} strong />
              <Stat label="To review" value={counts[i].review} />
              <Stat label="Verified" value={counts[i].verified} />
              <Stat label="Published" value={counts[i].published} />
              <Stat label="All" value={counts[i].all} />
            </dl>
          </Link>
        ))}
      </div>
    </>
  );
}

function Stat({ label, value, strong }: { label: string; value: number; strong?: boolean }) {
  return (
    <div className={strong && value ? "rounded-xl bg-warning-soft/60 p-2" : "rounded-xl bg-muted p-2"}>
      <dt className="text-xs text-muted-foreground">{label}</dt>
      <dd className="text-base font-bold tabular-nums text-ink">{value}</dd>
    </div>
  );
}
