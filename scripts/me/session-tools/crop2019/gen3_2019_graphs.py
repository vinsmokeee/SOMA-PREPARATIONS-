"""Crop and stack the two census graphs of BCSE 2019 General Paper III Q7 (pages 5-6 rendered at 300 dpi).
usage: python3 gen3_2019_graphs.py <dir with g3h-5.png, g3h-6.png> <out.png>"""
import sys
from PIL import Image, ImageDraw, ImageFont
d, out = sys.argv[1], sys.argv[2]
a = Image.open(f"{d}/g3h-5.png").crop((294, 630, 2334, 1914))
b = Image.open(f"{d}/g3h-6.png").crop((408, 618, 2481, 2421))
W, gap = 1000, 56
a = a.resize((W, int(a.height * W / a.width)), Image.LANCZOS)
b = b.resize((W, int(b.height * W / b.width)), Image.LANCZOS)
c = Image.new("RGB", (W, a.height + b.height + gap * 2), "white")
dr = ImageDraw.Draw(c)
f = ImageFont.truetype("/usr/share/fonts/truetype/dejavu/DejaVuSans-Bold.ttf", 24)
dr.text((10, 14), "Part a): population by age group (%), 2005 and 2017", fill="black", font=f)
c.paste(a, (0, gap))
dr.text((10, a.height + gap + 14), "Part b): population by dzongkhag, 2005 and 2017", fill="black", font=f)
c.paste(b, (0, a.height + gap * 2))
c.save(out, optimize=True)
print(c.size)
