import Link from "next/link";
import { ChevronRight, IdCard, Mail, Search } from "lucide-react";
import { PageTitle } from "@/components/app/app-shell";
import { Alert } from "@/components/ui/alert";
import { Badge } from "@/components/ui/badge";

const AVATAR = ["bg-[#dfe4fb]", "bg-[#d8e8fb]", "bg-[#fbe6d2]", "bg-[#dcf3e3]", "bg-[#f3dcf0]"];
const avatarIndex = (id: string) => [...id].reduce((n, c) => n + c.charCodeAt(0), 0) % AVATAR.length;
const shortDate = (iso: string) => new Date(iso).toLocaleDateString("en-GB", { day: "numeric", month: "short", year: "numeric", timeZone: "Asia/Thimphu" });
const initials = (name: string) => name.split(/[\s@.]+/).filter(Boolean).slice(0, 2).map((w) => w[0]!.toUpperCase()).join("");

export const STUDENT_PAGE = 50;
export const STUDENT_PLANS = [["all", "All"], ["pe", "PE"], ["me", "ME"], ["free", "Free"]] as const;
export type StudentRow = { id: string; full_name: string | null; email: string; citizen_id: string | null; has_pe: boolean; has_me: boolean; is_team: boolean; created_at: string; total: number };

/** The Students list (founder, 12 Dec 2026): name, email and ID number, labelled PE / ME / Free, searchable by name or ID number. */
export function StudentsView({ rows, total, q, plan, page, error, base = "/admin/students" }: { rows: StudentRow[]; total: number; q: string; plan: string; page: number; error: boolean; base?: string }) {
  const pages = Math.max(1, Math.ceil(total / STUDENT_PAGE));
  const link = (over: Record<string, string>) => {
    const p = new URLSearchParams({ ...(q ? { q } : {}), plan, ...over });
    return `${base}?${p.toString()}`;
  };
  const PLANS = STUDENT_PLANS;
  return (
    <>
      <PageTitle title="Students" description={`${total.toLocaleString("en")} ${total === 1 ? "student" : "students"}${q ? " found" : " (free and subscribed)"}.`} />
      <form className="mb-4" role="search">
        <input type="hidden" name="plan" value={plan} />
        <div className="flex h-12 items-center gap-2 rounded-full border border-border-strong bg-white pl-4 pr-1.5 shadow-sm focus-within:border-primary">
          <input name="q" defaultValue={q} placeholder="Search by name or ID" aria-label="Search students by name or ID number" enterKeyHint="search" autoComplete="off"
            className="h-full min-w-0 flex-1 bg-transparent text-base text-ink outline-none placeholder:text-muted-foreground" />
          <button type="submit" aria-label="Search" className="grid size-9 shrink-0 place-items-center rounded-full bg-primary text-white hover:bg-primary-hover"><Search className="size-4" aria-hidden /></button>
        </div>
      </form>
      <div className="mb-5 flex flex-wrap gap-2 text-sm">
        {PLANS.map(([k, l]) => (
          <Link key={k} href={link({ plan: k, page: "1" })} className={`rounded-full px-5 py-2 font-semibold shadow-sm ${plan === k ? "bg-ink text-white" : "border border-border bg-white text-ink hover:bg-muted"}`}>{l}</Link>
        ))}
      </div>
      {error ? <Alert tone="danger" className="mb-6">Students could not be loaded.</Alert> : null}
      {rows.length === 0 && !error ? <p className="text-sm text-muted-foreground">No students found.</p> : null}
      <ul className="space-y-3">
        {rows.map((s) => (
          <li key={s.id}>
            <Link href={`/admin/users?q=${encodeURIComponent(s.email)}`} className="flex items-center gap-3 rounded-2xl border border-border bg-white p-4 shadow-sm transition-colors hover:border-border-strong">
              <span aria-hidden className={`grid size-12 shrink-0 place-items-center rounded-full text-base font-bold text-ink ${AVATAR[avatarIndex(s.id)]}`}>{initials(s.full_name || s.email)}</span>
              <span className="min-w-0 flex-1">
                <span className="flex flex-wrap items-center gap-1.5">
                  <span className="font-semibold text-ink [overflow-wrap:anywhere]">{s.full_name || "No name"}</span>
                  {s.has_pe ? <Badge tone="green">PE</Badge> : null}
                  {s.has_me ? <Badge tone="green">ME</Badge> : null}
                  {!s.has_pe && !s.has_me ? <Badge tone="neutral">Free</Badge> : null}
                  {s.is_team ? <Badge tone="outline">Team</Badge> : null}
                </span>
                <span className="mt-1 flex items-center gap-1.5 text-sm text-muted-foreground"><Mail className="size-4 shrink-0" aria-hidden /><span className="min-w-0 [overflow-wrap:anywhere]">{s.email}</span></span>
                <span className="mt-0.5 flex flex-wrap items-center gap-x-3 gap-y-0.5 text-sm text-muted-foreground">
                  <IdCard className="size-4 shrink-0" aria-hidden />
                  <span>ID: {s.citizen_id ? <span className="font-medium text-ink">{s.citizen_id}</span> : "not given"}</span>
                  <span>Joined {shortDate(s.created_at)}</span>
                </span>
              </span>
              <ChevronRight className="size-5 shrink-0 text-muted-foreground" aria-hidden />
            </Link>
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
