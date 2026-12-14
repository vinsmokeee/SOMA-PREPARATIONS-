const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch();
  const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  await p.goto(`http://localhost:3123/dev/home-preview?screen=me-marked`, { waitUntil: 'networkidle' });
  await p.addStyleTag({ content: 'nav.fixed, [class*="bottom-0"][class*="fixed"] { display:none !important }' });
  const card = p.locator('li', { hasText: 'Your answer' }).first();
  await card.screenshot({ path: `${process.argv[2]}/me-marked-card.png` });
  await b.close();
})();
