cd "$(dirname "$0")"; F=Merit-Guide-video-11.mp4
venv/bin/python mix.py & node render.cjs & wait
ffmpeg -v error -y -f concat -safe 0 -i l.txt -i mix.wav -map 0:v -map 1:a -af loudnorm=I=-16:TP=-1.5,aresample=48000 -c:v copy -c:a aac -b:a 192k -ac 2 -movflags +faststart $F
rm -f f_*.png; ffmpeg -nostats -i $F -vf "scale=320:-1,blackdetect=d=0.1" -af volumedetect -f null - 2>&1 | grep -E "black_start|mean_vol|max_vol" & ffmpeg -v error -y -i $F -vf "fps=1/9.3,scale=640:-1" f_%02d.png & wait
python3 sheet.py fin.png 640 360 $(ls f_*.png); ffprobe -v error -show_entries format=duration,size $F
python3 - <<'P'
import json
S=json.load(open('subs.json')); f=lambda t:"%02d:%02d:%02d,%03d"%(t//3600,t//60%60,t%60,min(999,round(t%1*1000)))
open('Merit-Guide-subtitles-11.srt','w').write("\n".join(f"{i+1}\n{f(s['a'])} --> {f(s['b'])}\n{s['text']}\n" for i,s in enumerate(S)))
P
