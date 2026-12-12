import Link from "next/link";
import { ChevronLeft, ChevronRight, IdCard, Mail, Search } from "lucide-react";
import { Alert } from "@/components/ui/alert";

const AVATAR = ["bg-[#cfd6f6]", "bg-[#cfe0fa]", "bg-[#fbdcc2]", "bg-[#d3efdc]", "bg-[#ecd3ee]"];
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
  const glass = "border border-white/70 bg-white/55 shadow-[0_8px_30px_rgba(80,90,170,0.12)] backdrop-blur-xl";
  return (
    <div className="relative isolate -mx-4 overflow-hidden bg-gradient-to-b from-[#eef0ff] via-[#e2e7fb] to-[#eaedfd] px-4 pb-8 pt-5 text-[#0f1330] sm:mx-0 sm:rounded-3xl sm:px-8">
      <div aria-hidden className="pointer-events-none absolute -right-24 -top-24 -z-10 size-72 rounded-full bg-[#cdd6fb]/70 blur-3xl" />
      <div aria-hidden className="pointer-events-none absolute -bottom-28 -left-20 -z-10 size-80 rounded-full bg-[#c9d4fa]/70 blur-3xl" />
      <Link href="/admin" aria-label="Back to the admin home" className={`grid size-11 place-items-center rounded-full ${glass}`}><ChevronLeft className="size-5" aria-hidden /></Link>
      <h1 className="mt-6 text-4xl font-extrabold tracking-tight">Students</h1>
      <p className="mt-1 text-base text-[#55597a]">{total.toLocaleString("en")} {total === 1 ? "student" : "students"}{q ? " found" : " (free and subscribed)"}.</p>
      <form className="mt-5" role="search">
        <input type="hidden" name="plan" value={plan} />
        <div className={`flex h-14 items-center gap-1 rounded-full pl-1.5 pr-5 focus-within:ring-2 focus-within:ring-[#8b97e6] ${glass}`}>
          <button type="submit" aria-label="Search" className="grid size-11 shrink-0 place-items-center rounded-full text-[#2b2f55] hover:bg-white/60"><Search className="size-5" aria-hidden /></button>
          <input name="q" defaultValue={q} placeholder="Search by name or ID" aria-label="Search students by name or ID number" enterKeyHint="search" autoComplete="off"
            className="h-full min-w-0 flex-1 bg-transparent text-base text-[#0f1330] outline-none placeholder:text-[#7b7fa0]" />
        </div>
      </form>
      <div className="mb-5 mt-4 flex flex-wrap gap-2.5 text-base">
        {PLANS.map(([k, l]) => (
          <Link key={k} href={link({ plan: k, page: "1" })} className={`rounded-full px-6 py-2 font-semibold ${plan === k ? "bg-[#12142b] text-white shadow-[0_6px_18px_rgba(18,20,43,0.35)]" : glass}`}>{l}</Link>
        ))}
      </div>
      {error ? <Alert tone="danger" className="mb-6">Students could not be loaded.</Alert> : null}
      {rows.length === 0 && !error ? <p className="text-sm text-[#55597a]">No students found.</p> : null}
      <ul className="space-y-3.5">
        {rows.map((s) => (
          <li key={s.id}>
            <Link href={`/admin/users?q=${encodeURIComponent(s.email)}`} className={`flex items-center gap-3 rounded-3xl p-3.5 transition-colors hover:bg-white/75 ${glass}`}>
              <span aria-hidden className={`grid size-12 shrink-0 place-items-center rounded-full text-base font-bold text-[#12142b] ${AVATAR[avatarIndex(s.id)]}`}>{initials(s.full_name || s.email)}</span>
              <span className="min-w-0 flex-1">
                <span className="flex flex-wrap items-center gap-1.5">
                  <span className="text-lg font-semibold [overflow-wrap:anywhere]">{s.full_name || "No name"}</span>
                  {s.has_pe ? <Tag>PE</Tag> : null}
                  {s.has_me ? <Tag>ME</Tag> : null}
                  {!s.has_pe && !s.has_me ? <Tag tone="free">Free</Tag> : null}
                  {s.is_team ? <Tag tone="team">Team</Tag> : null}
                </span>
                <span className="mt-1 flex items-center gap-2 text-sm text-[#55597a]"><Mail className="size-4 shrink-0" aria-hidden /><span className="min-w-0 [overflow-wrap:anywhere]">{s.email}</span></span>
                <span className="mt-0.5 flex flex-wrap items-center gap-x-3 gap-y-0.5 text-sm text-[#55597a]">
                  <span className="flex items-center gap-2"><IdCard className="size-4 shrink-0" aria-hidden />ID: {s.citizen_id ? <span className="font-medium text-[#0f1330]">{s.citizen_id}</span> : "not given"}</span>
                  <span>Joined {shortDate(s.created_at)}</span>
                </span>
              </span>
              <span aria-hidden className="grid size-8 shrink-0 place-items-center rounded-full bg-white/60 text-[#2b2f55]"><ChevronRight className="size-4" /></span>
            </Link>
          </li>
        ))}
      </ul>
      {pages > 1 ? (
        <nav aria-label="Pages" className="mt-6 flex items-center gap-3 text-sm text-[#0f1330]">
          {page > 1 ? <Link href={link({ page: String(page - 1) })} className={`rounded-full px-5 py-2 font-semibold ${glass}`}>Previous</Link> : null}
          <span className="text-[#55597a]">Page {page} of {pages}</span>
          {page < pages ? <Link href={link({ page: String(page + 1) })} className={`rounded-full px-5 py-2 font-semibold ${glass}`}>Next</Link> : null}
        </nav>
      ) : null}
    </div>
  );
}

function Tag({ children, tone = "plan" }: { children: React.ReactNode; tone?: "plan" | "free" | "team" }) {
  const c = tone === "plan" ? "bg-[#cdeed3] text-[#0b6b2a]" : tone === "team" ? "bg-[#e3dcf6] text-[#46308a]" : "bg-[#e6e8f3] text-[#4a4f72]";
  return <span className={`rounded-full px-2.5 py-0.5 text-sm font-medium ${c}`}>{children}</span>;
}
