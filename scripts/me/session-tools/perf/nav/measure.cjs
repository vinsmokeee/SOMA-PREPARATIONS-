// Times taps in the signed-in shell (phone size, 200 ms network). Needs fake-supabase.mjs and `next start -p 3300` running.
// Prints: ms until something changes on screen (first), ms until the real page is there (done).
const { chromium } = require("playwright"); const fs = require("fs");
const BASE = "http://localhost:3300", DIR = process.env.NAV_DIR ?? "/tmp";
(async () => {
  const br = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH ?? "/opt/pw-browsers/chromium" }); const cx = await br.newContext({ viewport: { width: 390, height: 844 }, hasTouch: true, isMobile: true });
  const c = JSON.parse(fs.readFileSync(`${DIR}/cookie.json`)); const parts = c.value.match(/.{1,3180}/g);
  await cx.addCookies(parts.map((v, i) => ({ name: parts.length > 1 ? `${c.name}.${i}` : c.name, value: v, url: BASE })));
  const p = await cx.newPage(); p.on("pageerror", (e) => console.log("PAGE ERROR", e.message.slice(0, 200)));
  const cdp = await cx.newCDPSession(p); await cdp.send("Network.enable");
  await cdp.send("Network.emulateNetworkConditions", { offline: false, latency: 200, downloadThroughput: 5e5, uploadThroughput: 2e5 });
  async function tap(label, act, path, doneText) {
    const t = Date.now(); await act(); let first = null, done = null;
    while (Date.now() - t < 15000) {
      const s = await p.evaluate((d) => { const m = document.querySelector("#main"); return { path: location.pathname, load: !!document.querySelector('[aria-label="Loading"]'), ok: !!m && m.innerText.includes(d) }; }, doneText).catch(() => ({}));
      if (first === null && (s.load || s.path === path)) first = Date.now() - t;
      if (s.path === path && s.ok && !s.load) { done = Date.now() - t; break; }
      await p.waitForTimeout(15);
    }
    console.log(label.padEnd(44), "first", String(first).padStart(5), "done", String(done).padStart(5)); await p.waitForTimeout(Number(process.env.REST ?? 2500));
  }
  const menu = async () => { await p.locator('button[aria-label="Open my menu"],button[aria-label="Open navigation"]').first().click(); await p.waitForTimeout(1500); };
  const item = (t) => () => p.locator('[role=dialog] a', { hasText: t }).first().click();
  const back = () => p.getByRole("button", { name: "Back" }).click();
  await p.goto(`${BASE}/dashboard/pe`); await p.waitForTimeout(4000);
  await menu(); await tap("menu -> My profile", item("My profile"), "/dashboard/profile", "rofile");
  await tap("Back -> PE home", back, "/dashboard/pe", process.env.PE_TEXT ?? "PE");
  await menu(); await tap("menu -> My profile again", item("My profile"), "/dashboard/profile", "rofile");
  await tap("Back -> PE home again", back, "/dashboard/pe", process.env.PE_TEXT ?? "PE");
  await tap("Back -> PE/ME choice", back, "/dashboard", "ME");
  await menu(); await tap("menu -> Administration", item(/^Administration/), "/admin", "Good day");
  await p.waitForTimeout(3000);
  await menu(); await tap("admin menu -> Students", item("Students"), "/admin/students", "tudents");
  await menu(); await tap("admin menu -> Overview", item("Overview"), "/admin", "Good day");
  await menu(); await tap("admin menu -> ME by subject", item("ME by subject"), "/editor/subjects", "ubject");
  await menu(); await tap("editor menu -> Administration", item("Administration"), "/admin", "Good day");
  await menu(); await tap("admin menu -> Student view", item("Student view"), "/dashboard/pe", "PE");
  // A save must clear the remembered pages: open PE home (remembered), save something, go back: the server must be asked again.
  const asked = async () => (await (await fetch("http://localhost:54399/log")).json()).filter((x) => x === "my_training").length;
  await p.locator('a[aria-label^="Notifications"]').first().click(); await p.waitForTimeout(1500); await asked();
  await back(); await p.waitForTimeout(1500); console.log("Back without a save: server asked", await asked(), "times (0 = remembered)");
  await p.locator('a[aria-label^="Notifications"]').first().click(); await p.waitForTimeout(1500);
  await p.getByText("as read").click(); await p.waitForTimeout(1500); await asked();
  await back(); await p.waitForTimeout(1500); console.log("Back after a save: server asked", await asked(), "times (1 or more = fresh)");
  if (process.env.SHOT) await p.screenshot({ path: process.env.SHOT });
  await br.close();
})();
