// Screenshot of the ME paper page with the "used today's AI markings" note above the mock button (15 Dec 2026).
const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH || undefined });
  const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  await p.goto('http://localhost:3123/dev/home-preview?screen=me-paper-limit', { waitUntil: 'networkidle' });
  await p.waitForTimeout(800);
  await p.locator('#mock-h').scrollIntoViewIfNeeded();
  await p.locator('section:has(#mock-h)').screenshot({ path: `${process.argv[2]}/mock-limit.png` });
  await b.close();
})();
