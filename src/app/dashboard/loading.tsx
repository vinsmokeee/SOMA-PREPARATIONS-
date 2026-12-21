/** Shown at once while the next student page is being prepared, so a tap on Back or a menu link feels instant (founder, 21 Dec 2026: "back buttons are slow"). */
export default function DashboardLoading() {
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
