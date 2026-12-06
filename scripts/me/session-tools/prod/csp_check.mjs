// Visits pages of a running build and lists anything the Content-Security-Policy
// (report-only) would block, plus the security headers actually served.
// Usage: BASE=http://localhost:3300 node scripts/me/session-tools/prod/csp_check.mjs
import { chromium } from "playwright";
const BASE = process.env.BASE ?? "http://localhost:3300";
const PAGES = ["/", "/packages", "/pe", "/me", "/about", "/faq", "/contact", "/practice", "/samples", "/resources", "/current-affairs",
  "/terms", "/privacy", "/login", "/register", "/forgot-password", "/access",
  "/dev/home-preview?screen=me", "/dev/home-preview?screen=pe", "/dev/exam-preview?stage=PE", "/dev/exam-preview?stage=ME",
  "/dev/exam-preview?sample=choose", "/dev/written-preview", "/dev/training-preview", "/dev/analytics-preview", "/does-not-exist"];
const browser = await chromium.launch();
const page = await browser.newPage();
const violations = [];
page.on("console", (m) => { const t = m.text(); if (/Content Security Policy|Content-Security-Policy/i.test(t)) violations.push(`${page.url()} :: ${t.slice(0, 220)}`); });
let headersShown = false;
for (const p of PAGES) {
  const res = await page.goto(BASE + p, { waitUntil: "networkidle" }).catch((e) => ({ error: e.message }));
  if (res?.error) { console.log("ERR", p, res.error); continue; }
  if (!headersShown && res) {
    const h = res.headers();
    for (const k of ["content-security-policy-report-only", "content-security-policy", "strict-transport-security", "x-frame-options", "x-content-type-options", "referrer-policy", "permissions-policy"]) console.log(`${k}: ${h[k] ?? "(missing)"}`);
    headersShown = true;
  }
  console.log(String(res?.status()).padEnd(4), p);
}
await browser.close();
console.log(`\nCSP reports: ${violations.length}`);
for (const v of [...new Set(violations)]) console.log(" -", v);
