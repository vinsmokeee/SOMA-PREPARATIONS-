import {load} from "pocket-tts-onnx";import fs from "fs";
const t=await load({modelsUrl:process.env.PM});const T=["Prepare... with Merit!","Prepare, with Merit.","Merit Guide. Prepare with Merit!","Prepare with Merit!"];const out=[];
for(const v of t.voices.map(x=>x.id??x))for(let i=0;i<T.length;i++)for(const s of [1,2,3]){const a=await t.speak(T[i],{voice:v,seed:s});const n=`sl/${v}_${i}_${s}`;fs.writeFileSync(n+".f32",Buffer.from(a.buffer,a.byteOffset,a.byteLength));out.push([n,T[i]]);}
fs.writeFileSync("sl.json",JSON.stringify(out));console.log(out.length);
