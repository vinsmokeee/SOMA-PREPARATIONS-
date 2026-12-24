import {pipeline,env} from "@huggingface/transformers";import fs from "fs";
env.allowRemoteModels=false;env.localModelPath=process.cwd()+"/wh/";
const p=await pipeline("automatic-speech-recognition","onnx-community/whisper-base.en",{dtype:"q8"});
const L=JSON.parse(fs.readFileSync("lines.json")),N=s=>s.toLowerCase().replace(/[^a-z0-9 ]/g," ").split(/\s+/).filter(Boolean);
const ed=(a,b)=>{let d=[...Array(b.length+1).keys()];for(let i=1;i<=a.length;i++){let q=d[0];d[0]=i;for(let j=1;j<=b.length;j++){const t=d[j];d[j]=Math.min(d[j]+1,d[j-1]+1,q+(a[i-1]!==b[j-1]));q=t;}}return d[b.length];};
for(const v of process.argv.slice(2)){let e=0,n=0,sec=0;const bad=[];for(let i=0;i<L.length;i++){const b=fs.readFileSync(`${v}_${String(i).padStart(3,"0")}.f32`),a=new Float32Array(b.buffer.slice(b.byteOffset,b.byteOffset+b.length));sec+=a.length/24000;const m=Math.floor(a.length*2/3),r=new Float32Array(m);for(let k=0;k<m;k++){const x=k*1.5,f=x|0;r[k]=a[f]+((a[f+1]??0)-a[f])*(x-f);}const t=(await p(r)).text,q=ed(N(L[i]),N(t));e+=q;n+=N(L[i]).length;if(q>2)bad.push([i,(a.length/24000).toFixed(1),t]);}console.log(v,"error",(e/n).toFixed(3),"sec",sec.toFixed(0),bad);}
