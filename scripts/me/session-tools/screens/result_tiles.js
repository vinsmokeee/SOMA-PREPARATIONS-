const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch();
  const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  for (const s of ['me-marking', 'me-marked']) {
    await p.goto(`http://localhost:3123/dev/home-preview?screen=${s}`, { waitUntil: 'networkidle' });
    await p.waitForTimeout(900);
    await p.locator('section').first().screenshot({ path: `${process.argv[2]}/tiles-${s}.png` });
  }
  await b.close();
})();
