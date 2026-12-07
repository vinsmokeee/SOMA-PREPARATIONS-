import Link from "next/link";
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card";
import { formatDate } from "@/lib/utils";

export type EditorProgress = {
  desks: { desk: string; name: string; review: number; flagged: number; needs_answers: number; verified: number; published: number; total: number }[];
  editors: { email: string; desk: string; reviewed: number; reviewed_7d: number; last_at: string | null }[];
  no_desk_waiting: number;
};

const n = (v: number) => v.toLocaleString("en");

/** Editor progress: per desk how many questions are checked, and what each editor has reviewed. Numbers only. */
export function EditorProgressCard({ p, full = false }: { p: EditorProgress | null; full?: boolean }) {
  if (!p || !p.desks) return null;
  const checked = (d: EditorProgress["desks"][number]) => d.verified + d.published;
  return (
    <Card className="mt-8">
      <CardHeader>
        <CardTitle>Editor progress</CardTitle>
      </CardHeader>
      <CardContent>
        <ul className="space-y-4">
          {p.desks.map((d) => {
            const pct = d.total ? Math.round((checked(d) / d.total) * 100) : 0;
            const eds = p.editors.filter((e) => e.desk === d.desk);
            return (
              <li key={d.desk}>
                <div className="flex items-baseline justify-between gap-3 text-[15px]">
                  <span className="font-medium text-ink">{d.name}</span>
                  <span className="tabular-nums text-muted-foreground">{n(checked(d))} of {n(d.total)} checked ({pct}%)</span>
                </div>
                <div className="mt-1.5 h-2 overflow-hidden rounded-full bg-muted" role="img" aria-label={`${pct}% checked`}>
                  <div className="h-full rounded-full bg-primary" style={{ width: `${pct}%` }} />
                </div>
                <p className="mt-1.5 text-xs text-muted-foreground">
                  {n(d.review)} to review · {n(d.verified)} waiting for you to publish · {n(d.published)} published
                  {d.flagged ? ` · ${n(d.flagged)} flagged` : ""}
                  {full ? "" : eds.length ? ` · ${eds.length} editor${eds.length > 1 ? "s" : ""}` : " · no editor yet"}
                </p>
                {full ? (
                  eds.length ? (
                    <ul className="mt-2 space-y-1 text-sm">
                      {eds.map((e) => (
                        <li key={e.email} className="flex flex-wrap justify-between gap-2 text-muted-foreground">
                          <span className="text-ink">{e.email}</span>
                          <span className="tabular-nums">
                            {n(e.reviewed)} reviewed ({n(e.reviewed_7d)} this week){e.last_at ? ` · last ${formatDate(e.last_at)}` : " · not started"}
                          </span>
                        </li>
                      ))}
                    </ul>
                  ) : <p className="mt-1 text-sm text-muted-foreground">No editor on this desk yet.</p>
                ) : null}
              </li>
            );
          })}
        </ul>
        {p.no_desk_waiting > 0 ? (
          <p className="mt-5 rounded-xl bg-muted/60 p-3 text-sm text-muted-foreground">
            <span className="font-semibold text-ink">{n(p.no_desk_waiting)} questions waiting for review are not on any desk</span>, so no editor can see them yet
            (their subject has no desk). Add a desk for those subjects, or review them yourself.
          </p>
        ) : null}
        {!full ? <Link href="/admin/editors" className="mt-4 inline-block text-sm font-medium text-primary hover:underline">Editors and details</Link> : null}
      </CardContent>
    </Card>
  );
}
