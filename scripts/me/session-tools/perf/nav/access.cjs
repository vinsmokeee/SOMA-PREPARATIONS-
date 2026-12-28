// With STUDENT=1 on the fake database: staff pages must send a plain student away and show no staff content; signed out goes to login.
const { chromium } = require("playwright"); const fs = require("fs"); const BASE = "http://localhost:3300", DIR = process.env.NAV_DIR ?? "/tmp";
(async () => {
  const br = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH ?? "/opt/pw-browsers/chromium" });
  for (const signed of [true, false]) {
    const cx = await br.newContext({ viewport: { width: 390, height: 844 } }); const c = JSON.parse(fs.readFileSync(`${DIR}/cookie.json`));
    if (signed) await cx.addCookies([{ name: c.name, value: c.value, url: BASE }]);
    await Promise.all(["/admin", "/admin/students", "/admin/questions", "/editor/subjects", "/editor/pe", "/dashboard/pe"].map(async (u) => {
      const raw = (await (await cx.request.get(BASE + u)).text()).replace(/ME by subject · Merit Guide/g, ""); /* the tab title is not staff content */ const p = await cx.newPage(); await p.goto(BASE + u); await p.waitForTimeout(2500);
      console.log(signed ? "student" : "signed out", u.padEnd(18), "->", new URL(p.url()).pathname + new URL(p.url()).search, /Launch checklist|All students|Orders &amp; payments|ME by subject/.test(raw) ? "LEAK" : "no staff content");
    }));
  }
  await br.close();
})();
