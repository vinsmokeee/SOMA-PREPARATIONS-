const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch();
  const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  const dir = process.argv[2];
  for (const s of ['me-marking', 'me-marked']) {
    await p.goto(`http://localhost:3123/dev/home-preview?screen=${s}`, { waitUntil: 'networkidle' });
    await p.screenshot({ path: `${dir}/${s}-top.png` });
    const el = p.getByText('Your answer', { exact: false }).first();
    await el.scrollIntoViewIfNeeded();
    await p.evaluate(() => window.scrollBy(0, -120));
    await p.screenshot({ path: `${dir}/${s}-answer.png` });
  }
  await b.close();
})();
