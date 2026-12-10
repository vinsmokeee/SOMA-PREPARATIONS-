import { describe, expect, it } from "vitest";
import { priceView, seatsLabel } from "@/lib/commerce/launch-offer";

const base = { price: 1199, promo_price: 999, promo_seats: 100, promo_starts_at: null, promo_ends_at: null };

describe("launch offer words", () => {
  it("says Available at the start, then the real count", () => {
    expect(seatsLabel({ promoPrice: 999, seats: 100, left: 100 })).toBe("Launch Offer · 100 Seats Available");
    expect(seatsLabel({ promoPrice: 999, seats: 100, left: 63 })).toBe("Launch Offer · 63 Seats Left");
    expect(seatsLabel({ promoPrice: 999, seats: 100, left: 5 })).toBe("Launch Offer · Only 5 Seats Left");
    expect(seatsLabel({ promoPrice: 999, seats: 100, left: 1 })).toBe("Launch Offer · Only 1 Seat Left");
  });
  it("goes back to the normal price by itself when no seats are left", () => {
    expect(priceView(base, { promoPrice: 999, seats: 100, left: 0 }, null).price).toBe(1199);
    expect(priceView(base, { promoPrice: 999, seats: 100, left: 3 }, null).price).toBe(999);
    expect(priceView(base, undefined, null).price).toBe(1199);
  });
});
