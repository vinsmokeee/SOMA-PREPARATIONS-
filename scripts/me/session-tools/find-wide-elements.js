const { chromium, devices } = require('playwright');
(async () => {
  const b = await chromium.launch(); const ctx = await b.newContext({ ...devices['iPhone 13'] });
  const p = await ctx.newPage();
  await p.goto('http://localhost:3123' + process.argv[2], { waitUntil: 'networkidle' });
  console.log(await p.evaluate(() => {
    const out = [];
    const walk = (el, d) => {
      if (d > 9) return;
      const prev = el.style.width; el.style.width = 'min-content';
      const w = el.getBoundingClientRect().width; el.style.width = prev;
      if (w > 360) { out.push('  '.repeat(d) + el.tagName + '.' + (el.className?.baseVal ?? el.className).toString().slice(0,60) + ' min=' + Math.round(w)); [...el.children].forEach(c => walk(c, d + 1)); }
    };
    walk(document.body, 0); return out.join('\n');
  }));
  await b.close();
})();
