const { chromium, devices } = require('playwright');
(async () => {
  const [tag] = process.argv.slice(2);
  const b = await chromium.launch(); const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  for (const [name, url, scroll] of [['home','/',0],['footer','/',1],['about','/about',0]]) {
    await p.goto('http://localhost:3123'+url, { waitUntil: 'networkidle' });
    if (scroll) await p.evaluate(() => window.scrollTo(0, document.body.scrollHeight));
    await p.waitForTimeout(500);
    await p.screenshot({ path: `${process.env.S}/${tag}-${name}.png` });
  }
  await b.close();
})();
