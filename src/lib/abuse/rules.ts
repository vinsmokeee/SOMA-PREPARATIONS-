/**
 * Rate-limit rules (production readiness phase 4). Limits are per window in seconds.
 * Deliberately generous for anything keyed on the network address: many students in Bhutan share one address
 * (mobile carriers and institutions), so a tight per-address limit would block real students. The log-only
 * period shows whether any rule would have blocked a real student before it is enforced.
 */
export const RULES = {
  login_ip: { limit: 100, window: 900 },      // all sign-in attempts from one address
  login_fail: { limit: 5, window: 900 },       // wrong passwords for one e-mail from one address, then a short wait
  register_ip: { limit: 20, window: 3600 },
  forgot_ip: { limit: 20, window: 3600 },
  forgot_email: { limit: 3, window: 3600 },
  device_link_user: { limit: 5, window: 3600 },
  contact_ip: { limit: 10, window: 3600 },
  contact_email: { limit: 3, window: 86400 },
  coupon_user: { limit: 30, window: 600 },
  order_user: { limit: 10, window: 3600 },
} as const;

export type RuleName = keyof typeof RULES;

export function waitMessage(seconds: number): string {
  const m = Math.max(1, Math.ceil(seconds / 60));
  return `Too many attempts. Please wait ${m} minute${m === 1 ? "" : "s"} and try again.`;
}
