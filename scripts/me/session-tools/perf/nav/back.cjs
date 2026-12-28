// Back button: one tap must open the page at once, with no spinner, also when only the end of the address changes and when the page
// was opened from a link (nothing remembered). Needs fake-supabase.mjs and `next start -p 3300`. 200 ms phone delay.
const { chromium } = require("playwright"); const fs = require("fs"); const BASE = "http://localhost:3300", DIR = process.env.NAV_DIR ?? "/tmp";
(async () => {
  const br = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH ?? "/opt/pw-browsers/chromium" });
  const c = JSON.parse(fs.readFileSync(`${DIR}/cookie.json`)); const parts = c.value.match(/.{1,3180}/g);
  const cases = [["/dashboard/profile", "/dashboard/pe"], ["/dashboard/notebook", "/dashboard/pe"], ["/dashboard/pe", "/dashboard?choose=1"], ["/dashboard/pe?plans=1", "/dashboard/pe"], ["/dashboard/me?change=1", "/dashboard/me"], ["/dashboard/subscription", "/dashboard/pe"]];
  for (const [from, to] of cases) {
    const cx = await br.newContext({ viewport: { width: 390, height: 844 } });
    await cx.addCookies(parts.map((v, i) => ({ name: parts.length > 1 ? `${c.name}.${i}` : c.name, value: v, url: BASE })));
    const p = await cx.newPage(); p.on("pageerror", (e) => console.log("PAGE ERROR", e.message.slice(0, 200)));
    await p.addInitScript(() => localStorage.setItem("mg_stage", "PE"));
    const cdp = await cx.newCDPSession(p); await cdp.send("Network.enable"); await cdp.send("Network.emulateNetworkConditions", { offline: false, latency: 200, downloadThroughput: 5e5, uploadThroughput: 2e5 });
    await p.goto(BASE + from); const b = p.getByRole("button", { name: "Back" }); await b.waitFor(); await p.waitForTimeout(Number(process.env.REST ?? 3000));
    const later = p.getByRole("dialog").getByRole("button", { name: /later|not now|skip|close/i }).first(); if (await later.isVisible().catch(() => false)) { await later.click(); await p.waitForTimeout(1500); }
    const t = Date.now(); await b.click(); let done = null, spin = false;
    while (Date.now() - t < 6000) {
      const s = await p.evaluate(() => ({ at: location.pathname + location.search, load: !!document.querySelector('[aria-label="Loading"]'), spin: !!document.querySelector("#main .animate-spin, main .animate-spin") })).catch(() => ({}));
      spin ||= s.spin; if (s.at === to && !s.load) { done = Date.now() - t; break; } await p.waitForTimeout(10);
    }
    await p.waitForTimeout(700); spin ||= await p.locator("main .animate-spin").count() > 0;
    console.log(from.padEnd(26), "->", new URL(p.url()).pathname + new URL(p.url()).search, "| shown after", done, "ms | spinner:", spin ? "YES" : "no"); await cx.close();
  }
  await br.close();
})();
