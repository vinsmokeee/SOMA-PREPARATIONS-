/**
 * Launch price for the first N buyers of a package (founder, 10 Dec 2026).
 * Pure helpers (no database): the page gets the seats left from `packages_launch_offers()`.
 * The price actually charged is always decided by the database when the order is made.
 */
export type LaunchOffer = { promoPrice: number; seats: number; left: number };

type PriceFields = {
  price: number;
  promo_price: number | null;
  promo_seats?: number | null;
  promo_starts_at: string | null;
  promo_ends_at: string | null;
};

export type PriceView = {
  /** What a new buyer pays right now. */
  price: number;
  /** The normal price (shown crossed out while the launch price is on). */
  normal: number;
  /** Set while launch seats are left. */
  launch: LaunchOffer | null;
  /** Date-based promotion without a seat limit. */
  datePromo: boolean;
};

/** `now` is null on pages that are built ahead of time (public pages): date-only promotions are then not applied to the shown price. */
export function priceView(p: PriceFields, offer: LaunchOffer | undefined, now: Date | null): PriceView {
  if (p.promo_seats != null) {
    // Seat-limited launch price: on only while seats are left; then the normal price, by itself.
    if (offer && offer.left > 0) return { price: offer.promoPrice, normal: p.price, launch: offer, datePromo: false };
    return { price: p.price, normal: p.price, launch: null, datePromo: false };
  }
  if (p.promo_price !== null && now) {
    const started = !p.promo_starts_at || new Date(p.promo_starts_at) <= now;
    const notEnded = !p.promo_ends_at || new Date(p.promo_ends_at) > now;
    if (started && notEnded) return { price: p.promo_price, normal: p.price, launch: null, datePromo: true };
  }
  return { price: p.price, normal: p.price, launch: null, datePromo: false };
}

/** The words on the launch pill: "100 Seats Available" at the start, then the real count, "Only 5 Seats Left" near the end. */
export function seatsLabel(offer: LaunchOffer): string {
  const seat = (n: number) => `${n} Seat${n === 1 ? "" : "s"}`;
  if (offer.left >= offer.seats) return `Launch Offer · ${seat(offer.seats)} Available`;
  if (offer.left <= 5) return `Launch Offer · Only ${seat(offer.left)} Left`;
  return `Launch Offer · ${seat(offer.left)} Left`;
}
