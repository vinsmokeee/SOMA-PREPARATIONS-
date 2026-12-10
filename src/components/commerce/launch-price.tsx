import { cn } from "@/lib/utils";
import { formatNu } from "@/lib/utils";
import { seatsLabel, type PriceView } from "@/lib/commerce/launch-offer";

/**
 * The price line of a package. While launch seats are left: the launch price, how many seats are left,
 * and the normal price that applies after. Otherwise just the price.
 * `tone="dark"` is for the coloured package cards (white text), `tone="light"` for plain cards.
 */
export function LaunchPrice({ view, tone = "light", size = "text-3xl" }: { view: PriceView; tone?: "dark" | "light"; size?: string }) {
  const dark = tone === "dark";
  return (
    <div className="relative">
      <p className={cn("font-black tracking-tight", size, dark ? "text-white" : "text-ink")}>
        {formatNu(view.price)}
        {view.launch || view.datePromo ? (
          <span className={cn("ml-2 text-base font-semibold line-through", dark ? "text-white/70" : "text-muted-foreground")}>{formatNu(view.normal)}</span>
        ) : null}
      </p>
      {view.launch ? (
        <>
          <p className={cn("mt-3 rounded-2xl px-4 py-2.5 text-base font-semibold", dark ? "bg-white/20 text-white" : "bg-primary-soft text-primary")}>
            {seatsLabel(view.launch)}
          </p>
          <p className={cn("mt-2 text-sm font-medium", dark ? "text-white/85" : "text-muted-foreground")}>
            {formatNu(view.normal)} after the first {view.launch.seats} enrolments
          </p>
        </>
      ) : null}
    </div>
  );
}
