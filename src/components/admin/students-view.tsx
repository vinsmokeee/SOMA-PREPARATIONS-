import Link from "next/link";
import { PageTitle } from "@/components/app/app-shell";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";
import { Input, Select } from "@/components/ui/input";
import { formatDate } from "@/lib/utils";

export const STUDENT_PAGE = 50;
export const STUDENT_PLANS = [["all", "All"], ["pe", "PE"], ["me", "ME"], ["free", "Free"]] as const;
export type StudentRow = { id: string; full_name: string | null; email: string; citizen_id: string | null; has_pe: boolean; has_me: boolean; is_team: boolean; created_at: string; total: number };

/** The Students list (founder, 12 Dec 2026): name, email and ID number, labelled PE / ME / Free, searchable by name or ID number. */
export function StudentsView({ rows, total, q, by, plan, page, error, base = "/admin/students" }: { rows: StudentRow[]; total: number; q: string; by: string; plan: string; page: number; error: boolean; base?: string }) {
  const pages = Math.max(1, Math.ceil(total / STUDENT_PAGE));
  const link = (over: Record<string, string>) => {
    const p = new URLSearchParams({ ...(q ? { q } : {}), by, plan, ...over });
    return `${base}?${p.toString()}`;
  };
  const PLANS = STUDENT_PLANS;
  return (
    <>
      <PageTitle title="Students" description={`${total.toLocaleString("en")} ${total === 1 ? "student" : "students"}${q ? " found" : " (free and subscribed)"}.`} />
      <form className="mb-4 grid grid-cols-2 gap-2 sm:flex" role="search">
        <input type="hidden" name="plan" value={plan} />
        <Input name="q" defaultValue={q} placeholder="Type a name or ID number" aria-label="Search students" className="col-span-2 h-11 min-w-0 sm:flex-1" inputMode={by === "id" ? "numeric" : undefined} />
        <Select name="by" defaultValue={by} aria-label="Search by" className="h-11 sm:w-36">
          <option value="name">By name</option>
          <option value="id">By ID number</option>
          <option value="email">By email</option>
        </Select>
        <button className="h-11 rounded-md bg-primary px-5 text-sm font-semibold text-primary-foreground hover:bg-primary-hover">Search</button>
      </form>
      <div className="mb-5 flex flex-wrap gap-2 text-sm">
        {PLANS.map(([k, l]) => (
          <Link key={k} href={link({ plan: k, page: "1" })} className={`rounded-full border px-4 py-1.5 font-medium ${plan === k ? "border-primary bg-primary text-white" : "border-border-strong hover:bg-muted"}`}>{l}</Link>
        ))}
      </div>
      {error ? <Alert tone="danger" className="mb-6">Students could not be loaded.</Alert> : null}
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">No students found.</p> : null}
      <ul className="divide-y divide-border rounded-xl border border-border">
        {rows.map((s) => (
          <li key={s.id} className="p-4">
            <div className="flex flex-wrap items-center gap-2">
              <span className="font-semibold text-ink [overflow-wrap:anywhere]">{s.full_name || "No name"}</span>
              {s.has_pe ? <Badge tone="green">PE</Badge> : null}
              {s.has_me ? <Badge tone="green">ME</Badge> : null}
              {!s.has_pe && !s.has_me ? <Badge tone="neutral">Free</Badge> : null}
              {s.is_team ? <Badge tone="outline">Team member</Badge> : null}
            </div>
            <p className="mt-1 text-sm text-muted-foreground [overflow-wrap:anywhere]">{s.email}</p>
            <p className="mt-0.5 text-sm text-muted-foreground">
              ID number: {s.citizen_id ? <span className="font-medium text-ink">{s.citizen_id}</span> : "not given"} · joined {formatDate(s.created_at)}
            </p>
          </li>
        ))}
      </ul>
      {pages > 1 ? (
        <nav aria-label="Pages" className="mt-5 flex items-center gap-3 text-sm">
          {page > 1 ? <Link href={link({ page: String(page - 1) })} className="rounded-md border border-border-strong px-4 py-2 font-medium hover:bg-muted">Previous</Link> : null}
          <span className="text-muted-foreground">Page {page} of {pages}</span>
          {page < pages ? <Link href={link({ page: String(page + 1) })} className="rounded-md border border-border-strong px-4 py-2 font-medium hover:bg-muted">Next</Link> : null}
        </nav>
      ) : null}
    </>
  );
}
