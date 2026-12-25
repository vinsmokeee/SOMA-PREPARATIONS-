// Phone photos of the AI marking top-up screens (25 Dec 2026): node ai_topup.js <out folder>. Needs the fixture build on port 3123.
const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch({ executablePath: process.env.PW_CHROMIUM_PATH || undefined });
  for (const [dev, tag] of [['iPhone 13', ''], ['Desktop Chrome', '-pc']]) await Promise.all(['me-topup-soon', 'me-topup', 'me-topup-none', 'me-low', 'me-none', 'me-result-none'].map(async (n) => {
    const p = await (await b.newContext({ ...devices[dev], reducedMotion: 'reduce' })).newPage();
    await p.goto(`http://localhost:3123/dev/home-preview?screen=${n}`, { waitUntil: 'networkidle' });
    await p.waitForTimeout(700);
    const wide = await p.evaluate(() => document.documentElement.scrollWidth - innerWidth);
    if (wide > 0) console.log('TOO WIDE', n + tag, wide);
    await p.screenshot({ path: `${process.argv[2]}/${n}${tag}.png`, fullPage: true });
  }));
  await b.close();
})();
