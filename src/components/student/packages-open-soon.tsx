import { CalendarClock } from "lucide-react";
import { formatDate } from "@/lib/utils";

/** Small notice for students who log in before the Premium packages open. The date comes from the packages' "sale starts" date. */
export function PackagesOpenSoon({ opensOn }: { opensOn: string }) {
  return (
    <div role="status" className="mx-auto mb-4 flex max-w-lg items-start gap-3 rounded-2xl border border-[#f0e0b8] bg-warning-soft px-4 py-3 text-sm">
      <CalendarClock className="mt-0.5 size-4 shrink-0 text-warning" aria-hidden />
      <p className="leading-relaxed text-foreground/90">
        <span className="font-semibold text-ink">Premium packages open on {formatDate(opensOn)}.</span>{" "}
        The PE and ME packages open together.
      </p>
    </div>
  );
}
