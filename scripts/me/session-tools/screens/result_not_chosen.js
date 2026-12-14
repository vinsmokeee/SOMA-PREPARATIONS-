const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch();
  const p = await (await b.newContext({ ...devices['iPhone 13'] })).newPage();
  await p.goto('http://localhost:3123/dev/home-preview?screen=me-marked', { waitUntil: 'networkidle' });
  await p.addStyleTag({ content: 'nav.fixed, [class*="bottom-0"][class*="fixed"] { display:none !important }' });
  await p.locator('li', { hasText: 'Question 12' }).first().screenshot({ path: `${process.argv[2]}/not-chosen.png` });
  await b.close();
})();
