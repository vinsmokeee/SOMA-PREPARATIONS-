// Start a test from PE home, submit it, then Back: must land on the result once, and PE home must be fresh.
const { chromium } = require("playwright"); const fs = require("fs"); const BASE = "http://localhost:3300", DIR = process.env.NAV_DIR ?? "/tmp";
(async () => {
  const br = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH ?? "/opt/pw-browsers/chromium" }); const cx = await br.newContext({ viewport: { width: 390, height: 844 } });
  const c = JSON.parse(fs.readFileSync(`${DIR}/cookie.json`)); await cx.addCookies([{ name: c.name, value: c.value, url: BASE }]); const p = await cx.newPage(); p.setDefaultTimeout(8000);
  p.on("pageerror", (e) => console.log("PAGE ERROR", e.message.slice(0, 200))); const at = async (l) => console.log(l.padEnd(28), new URL(p.url()).pathname, "history", await p.evaluate(() => history.length));
  const asked = async () => (await (await fetch("http://localhost:54399/log")).json()).filter((x) => x === "my_training").length;
  try {
    await p.goto(`${BASE}/dashboard/pe`); await p.waitForTimeout(1500); await p.getByRole("button", { name: /Start today|Start.*test/ }).first().click(); await p.waitForTimeout(500); if (!p.url().includes("/exam/")) await p.getByRole("button", { name: /start/i }).last().click(); await p.waitForURL(/\/exam\//); await p.waitForTimeout(1000); await at("exam open");
    await p.getByRole("button", { name: /review|submit|finish/i }).last().click(); await p.waitForTimeout(600);
    const b = p.getByRole("button", { name: /submit/i }).last(); if (await b.isVisible().catch(() => false)) await b.click(); await p.waitForTimeout(600);
    const y = p.getByRole("button", { name: /yes|submit/i }).last(); if (p.url().includes("/exam/") && await y.isVisible().catch(() => false)) await y.click();
    await p.waitForURL(/results/); await p.waitForTimeout(1500); await at("after submit"); console.log("exam room still on screen:", await p.getByRole("timer").count()); await asked();
    await p.getByRole("button", { name: "Back" }).click(); await p.waitForTimeout(1500); await at("Back from result"); console.log("home asked the server", await asked(), "times (1 or more = fresh)");
    await p.goBack(); await p.waitForTimeout(1200); await at("phone swipe back"); await p.goBack(); await p.waitForTimeout(1200); await at("phone swipe back again");
  } catch (e) { console.log("FAIL", e.message.slice(0, 300), p.url(), (await p.locator("body").innerText()).slice(0, 600)); await p.screenshot({ path: `${DIR}/fail.png` }); }
  await br.close();
})();
