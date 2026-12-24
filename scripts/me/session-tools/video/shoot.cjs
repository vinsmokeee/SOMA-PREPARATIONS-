const { chromium } = require("playwright");
const B="http://localhost:3300", O=__dirname+"/shots/"; const meta={};
(async()=>{
 const b=await chromium.launch({executablePath:"/opt/pw-browsers/chromium"});
 const page=async(vp)=>{const c=await b.newContext({viewport:vp,deviceScaleFactor:2,reducedMotion:"reduce"});return c.newPage();};
 const PH={width:390,height:646};
 const go=async(p,u)=>{await p.goto(B+u);await p.waitForTimeout(1300);await p.addStyleTag({content:"nextjs-portal{display:none!important}*{caret-color:transparent!important}"});};
 const box=async(p,n,k,l)=>{try{const r=await l.first().boundingBox({timeout:2500});(meta[n]||={})[k]=r&&[r.x+r.width/2,r.y+r.height/2];}catch{console.log("no",n,k);}};
 const full=(n,u,marks={})=>async()=>{const p=await page(PH);await go(p,u);await p.screenshot({path:O+n+".png",fullPage:true});for(const[k,t]of Object.entries(marks))await box(p,n,k,p.getByText(t));await p.close();};
 const jobs=[
  async()=>{const p=await page({width:1280,height:760});await go(p,"/");await p.screenshot({path:O+"home.png",fullPage:true});await box(p,"home","create",p.getByRole("link",{name:/Create a free account/}));await p.close();},
  async()=>{const p=await page(PH);await go(p,"/register");await p.screenshot({path:O+"reg0.png"});await p.getByLabel("Full name").fill("Pema Dorji");await p.screenshot({path:O+"reg1.png"});await p.screenshot({path:O+"reg.png",fullPage:true});await box(p,"reg","btn",p.getByRole("button",{name:/Create free account/}));await p.close();},
  full("choose","/dev/home-preview?screen=choose",{pe:"Preliminary Examination",me:"Main Examination"}),
  full("pe","/dev/home-preview?screen=pe-new",{free:"Start today"}), full("pep","/dev/home-preview?screen=pe",{mock:"Start a new mock test",plan:"Today’s plan"}),
  full("coach","/dev/home-preview?screen=result-coach"), full("result","/dev/home-preview?screen=result"),
  full("meentry","/dev/home-preview?screen=me-entry",{tech:"Technical Service"}), full("metech","/dev/home-preview?screen=me-technical",{civil:"Civil Engineering"}),
  full("me","/dev/home-preview?screen=me",{p3:"Paper III"}), full("mepaper","/dev/home-preview?screen=me-paper",{mock:"Take another mock paper"}),
  full("marked","/dev/home-preview?screen=me-marked",{ai:"AI marking",model:/Model answer/}), full("notebook","/dev/home-preview?screen=notebook-pe"),
  full("ca","/dev/home-preview?screen=ca-box"), full("scores","/dev/analytics-preview",{sub:"By subject"}),
  async()=>{const p=await page(PH);await go(p,"/dev/home-preview?screen=omr-practice");await p.evaluate(()=>scrollTo(0,130));await p.waitForTimeout(200);meta.omr=[];for(const i of [1,6,8]){const r=await p.locator("canvas").nth(i).boundingBox();meta.omr.push([r.x+r.width/2,r.y+r.height/2]);}await p.screenshot({path:O+"omr0.png"});const cs=await p.locator("canvas").all();console.log("omr canvases",cs.length);const pick=[1,2+4,0+8];let k=1;for(const i of pick){if(!cs[i])break;await shade(p,cs[i]);await p.screenshot({path:O+`omr${k++}.png`});}await p.close();},
  async()=>{const p=await page(PH);await go(p,"/dev/exam-preview?seconds=2280");const s=async n=>{await p.screenshot({path:O+n+".png"});};await s("ex0");let cs=await p.locator("canvas").all();console.log("ex canvases",cs.length);
   const c=cs[3];const r=await c.boundingBox();meta.ex={d:[r.x+r.width/2,r.y+r.height/2],r:[r.width,r.height]};await shade(p,c,s,"ex1");await p.waitForTimeout(700);await s("ex2");await box(p,"ex","next",p.getByRole("button",{name:/Next/}));await p.getByRole("button",{name:/Next/}).click();await p.waitForTimeout(500);await s("ex3");cs=await p.locator("canvas").all();const r2=await cs[2].boundingBox();meta.ex.c=[r2.x+r2.width/2,r2.y+r2.height/2];await shade(p,cs[2]);await p.waitForTimeout(500);await s("ex4");
   await box(p,"ex","review",p.getByRole("button",{name:/review/i}));await p.getByRole("button",{name:/review/i}).first().click();await p.waitForTimeout(300);await s("ex5");
   const pal=p.getByRole("button",{name:/\/25|palette|questions/i});await box(p,"ex","pal",pal);await pal.first().click();await p.waitForTimeout(600);await s("ex6");console.log("buttons",await p.getByRole("button").allInnerTexts());await p.close();},
  async()=>{const p=await page(PH);await go(p,"/dev/exam-preview?stage=ME&seconds=10100");const T="Gross National Happiness, or GNH, means development that balances material progress with well-being. It has four pillars: good governance, sustainable development, culture and environment.";await p.screenshot({path:O+"w0.png"});let k=1;const ta=p.locator("textarea");for(let n=9;n<T.length+9;n+=9){await ta.fill(T.slice(0,n));await p.waitForTimeout(60);await p.screenshot({path:O+`w${k++}.png`});}meta.w={n:k-1};await p.getByRole("button",{name:/Next/}).click();await p.waitForTimeout(500);await p.screenshot({path:O+"u0.png"});const up=p.getByText("Upload handwritten");await box(p,"u","up",up);await up.first().click();await p.waitForTimeout(600);await p.screenshot({path:O+"u1.png"});await p.close();},
 ];
 async function shade(p,c,s,n){const r=await c.boundingBox();const x=r.x+r.width/2,cy=r.y+r.height/2,R=17,N=26;await p.mouse.move(x-3,cy-R);await p.mouse.down();for(let i=0;i<=N;i++){const yy=cy-R+i*(2*R/N);const w=Math.sqrt(Math.max(0,R*R-(yy-cy)**2));await p.mouse.move(i%2?x-w:x+w,yy,{steps:4});if(s&&(i===8||i===17))await s(n+(i===8?"a":"b"));}await p.mouse.up();}
 if(process.argv[2]){const m0=JSON.parse(require("fs").readFileSync(O+"meta.json"));Object.assign(meta,m0);const k=jobs.filter(j=>/omr-practice|exam-preview\?seconds/.test(j.toString()));jobs.length=0;jobs.push(...k);}
 await Promise.all([0,1,2,3].map(async()=>{while(jobs.length){const j=jobs.shift();try{await j();}catch(e){console.log("ERR",e.message.slice(0,200));}}}));
 require("fs").writeFileSync(O+"meta.json",JSON.stringify(meta));await b.close();})();
