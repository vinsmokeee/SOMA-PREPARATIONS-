import { Logo } from "@/components/brand/logo";

/** Grey placeholder shown at once while a page is being prepared, so every tap answers immediately (founder, 21 and 23 Dec 2026). */
export function LoadingBlock() {
  return (
    <div className="animate-pulse space-y-4" role="status" aria-label="Loading">
      <div className="h-8 w-40 rounded-full bg-muted" />
      <div className="h-5 w-64 max-w-full rounded-full bg-muted" />
      <div className="h-40 rounded-3xl bg-muted" />
      <div className="h-24 rounded-3xl bg-muted" />
      <div className="h-24 rounded-3xl bg-muted" />
      <span className="sr-only">Loading…</span>
    </div>
  );
}

/**
 * The same for a whole area (student, administration, editor desks) while its menu and access check load. Without it, moving
 * from one area to another showed nothing at all until everything was ready.
 */
export function ShellLoading({ home }: { home: string }) {
  return (
    <div className="flex min-h-full flex-1 flex-col lg:flex-row">
      <aside className="hidden w-64 shrink-0 border-r border-border bg-muted/50 lg:block" />
      <div className="flex min-w-0 flex-1 flex-col">
        <header className="flex h-16 items-center justify-center border-b border-border px-4 lg:hidden"><Logo href={home} /></header>
        <main className="flex-1 px-4 pb-10 pt-5 sm:px-6 lg:px-10 lg:py-10"><div className="mx-auto w-full max-w-6xl"><LoadingBlock /></div></main>
      </div>
    </div>
  );
}
