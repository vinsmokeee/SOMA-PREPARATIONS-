import {load,encodeWav} from "pocket-tts-onnx";import fs from "fs";
const [,,voice,inp,out]=process.argv;const t=await load({modelsUrl:process.env.PM});
if(inp==="voices"){console.log(t.voices);process.exit()}
const L=JSON.parse(fs.readFileSync(inp));for(let i=0;i<L.length;i++){const a=await t.speak(L[i],{voice,seed:+(process.env.SEED||1)});fs.writeFileSync(`${out}_${String(i).padStart(3,"0")}.f32`,Buffer.from(a.buffer,a.byteOffset,a.byteLength));}
console.log(t.sampleRate);
