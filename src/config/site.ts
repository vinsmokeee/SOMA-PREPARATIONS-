/**
 * Brand and site configuration.
 *
 * NAME (founder, 29 Nov 2026): Merit Guide (was SOMA Academy).
 * LOGO (founder, 29 Nov 2026): the official logo is /public/brand/merit-logo.png
 * (the founder's PNG with a transparent background, as supplied). The full
 * "Merit Guide" banner is /public/brand/merit-guide-wordmark.jpg (white border
 * trimmed only). merit-logo-256.png and the app icons are the logo with only
 * the empty border trimmed, so the whole logo shows larger (apple-icon gets a
 * white background because iPhones do not allow transparent icons). Never cut
 * into or alter the artwork itself.
 */
export const siteConfig = {
  name: "Merit Guide",
  shortName: "Merit Guide",
  tagline: "Your guide to the BCSE.",
  description:
    "Structured preparation for the Bhutan Civil Service Examination (BCSE): Preliminary Examination (PE) practice, Main Examination (ME) written-paper preparation, realistic timed simulations and clear explanations.",
  url: process.env.NEXT_PUBLIC_SITE_URL ?? "http://localhost:3000",
  logo: {
    src: "/brand/merit-logo-256.png" as string | null, // the founder's logo, empty border trimmed only (original: /brand/merit-logo.png)
    darkSrc: "/brand/merit-logo-dark-256.png", // brighter logo for dark mode (founder's PNG, 20 Dec 2026)
    width: 256,
    height: 256,
    alt: "Merit Guide",
  },
  wordmark: { src: "/brand/merit-guide-wordmark-trim.jpg", width: 1262, height: 307, alt: "Merit Guide" },
  contact: {
    // Business mailbox (founder, 7 Dec 2026). NEXT_PUBLIC_SUPPORT_EMAIL overrides it (e.g. a domain address later).
    email: process.env.NEXT_PUBLIC_SUPPORT_EMAIL ?? "meritguide.bt@gmail.com",
  },
} as const;

export const mainNav = [
  { href: "/pe", label: "PE preparation" },
  { href: "/me", label: "ME preparation" },
  { href: "/packages", label: "Packages" },
  { href: "/practice", label: "Free practice" },
  { href: "/current-affairs", label: "Current affairs" },
] as const;

export const footerNav = {
  Prepare: [
    { href: "/pe", label: "Preliminary Examination" },
    { href: "/me", label: "Main Examination" },
    { href: "/practice", label: "Free practice" },
    { href: "/samples", label: "Sample examinations" },
    { href: "/me", label: "AI answer marking and feedback" },
    { href: "/pe", label: "Your coach after every test" },
    { href: "/current-affairs", label: "Current affairs" },
    { href: "/resources", label: "Study resources" },
  ],
  "Merit Guide": [
    { href: "/about", label: "About Merit Guide" },
    { href: "/team", label: "Our team" },
    { href: "/packages", label: "Packages" },
    { href: "/faq", label: "FAQ" },
    { href: "/contact", label: "Contact & support" },
  ],
  Legal: [
    { href: "/terms", label: "Terms of use" },
    { href: "/subscription-terms", label: "Subscription terms" },
    { href: "/account-policy", label: "Account sharing" },
    { href: "/privacy", label: "Privacy" },
    { href: "/disclaimer", label: "Disclaimer" },
  ],
} as const;

/** Official sources referenced throughout the site. */
export const officialLinks = {
  rcsc: "https://www.rcsc.gov.bt",
  bcseRegistration: "https://bcse.rcsc.gov.bt/Login",
} as const;
