import { chromium } from "playwright";
const b = await chromium.launch(); const p = await b.newPage();
await p.addInitScript(() => { document.addEventListener("securitypolicyviolation", (e) => console.log("VIOL", e.violatedDirective, e.sourceFile, e.lineNumber, e.columnNumber, e.sample)); });
p.on("console", (m) => { if (m.text().startsWith("VIOL")) console.log(m.text()); });
await p.goto("http://localhost:3300/terms", { waitUntil: "networkidle" });
await b.close();
