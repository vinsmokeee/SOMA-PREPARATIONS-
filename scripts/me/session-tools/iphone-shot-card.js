const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch(); const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  await p.goto('http://localhost:3123/dev/home-preview', { waitUntil: 'networkidle' });
  const el = p.getByText('Verified by our team', { exact: true });
  console.log(await el.count());
  await el.first().evaluate(e => e.scrollIntoView({ block: 'center' })); await p.waitForTimeout(400);
  await p.screenshot({ path: `${process.env.S}/checked.png` });
  await b.close();
})();
