const { chromium } = require('playwright');
(async () => {
  const b = await chromium.launch();
  for (const url of process.argv.slice(2)) {
    for (const run of ['cold', 'warm']) {
      const ctx = run === 'cold' ? await b.newContext() : (global.ctx || await b.newContext());
      global.ctx = ctx;
      const p = await ctx.newPage();
      let js = 0, css = 0, font = 0, img = 0, other = 0, n = 0;
      p.on('response', async r => { try { const h = r.headers(); const len = parseInt(h['content-length'] || '0') || (await r.body()).length; const t = r.request().resourceType(); n++;
        if (t === 'script') js += len; else if (t === 'stylesheet') css += len; else if (t === 'font') font += len; else if (t === 'image') img += len; else other += len; } catch {} });
      const t0 = Date.now();
      await p.goto(url, { waitUntil: 'load' });
      const nav = await p.evaluate(() => { const e = performance.getEntriesByType('navigation')[0]; const fcp = performance.getEntriesByName('first-contentful-paint')[0]; return { ttfb: Math.round(e.responseStart), dcl: Math.round(e.domContentLoadedEventEnd), load: Math.round(e.loadEventEnd), fcp: fcp ? Math.round(fcp.startTime) : null }; });
      await p.waitForTimeout(500);
      console.log(`${run.padEnd(4)} ${url}  ttfb=${nav.ttfb}ms fcp=${nav.fcp}ms dcl=${nav.dcl}ms load=${nav.load}ms  requests=${n} js=${(js/1024).toFixed(0)}KB css=${(css/1024).toFixed(0)}KB fonts=${(font/1024).toFixed(0)}KB img=${(img/1024).toFixed(0)}KB`);
      await p.close();
    }
  }
  await b.close();
})();
