const { chromium } = require("playwright"); const fs = require("fs"); const BASE = "http://localhost:3300";
const URLS = process.argv.slice(2).concat(["/dashboard"]);
(async () => {
  const br = await chromium.launch({ executablePath: "/opt/pw-browsers/chromium" });
  for (const signed of [true, false]) {
    const cx = await br.newContext({ viewport: { width: 390, height: 844 } }); const c = JSON.parse(fs.readFileSync("/tmp/nav/cookie.json"));
    if (signed) await cx.addCookies([{ name: c.name, value: c.value, url: BASE }]);
    const res = {};
    for (let i = 0; i < URLS.length; i += 6) await Promise.all(URLS.slice(i, i + 6).map(async (u) => {
      const p = await cx.newPage(); await p.goto(BASE + u).catch(() => {}); await p.waitForTimeout(2500);
      const text = await p.locator("body").innerText(); const at = new URL(p.url()).pathname;
      const staff = /Question bank|Users & roles|Orders & payments|ME by subject|Editor desk|Administration|Audit log|Verify and publish/.test(text);
      const k = `${at}${staff ? " SHOWS-STAFF" : ""}${u !== "/dashboard" && at === u && !/not found|could not be found|404/i.test(text) ? " OPENED: " + text.slice(0, 120).replace(/\n/g, " ") : ""}`;
      (res[k] ||= []).push(u); await p.close();
    }));
    console.log(signed ? "== plain student" : "== signed out", URLS.length, "pages");
    for (const [k, v] of Object.entries(res)) console.log("  ->", k, `(${v.length})`, v.length < 4 ? v.join(" ") : "");
  }
  await br.close();
})();
