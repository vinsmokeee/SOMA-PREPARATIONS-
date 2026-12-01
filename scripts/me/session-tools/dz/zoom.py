"""Render chosen glyph numbers (from the contact sheets) large, side by side. usage: zoom.py <dir> <n> [<n>...]"""
import json, os, sys
import freetype
from PIL import Image, ImageDraw
D = sys.argv[1]
rows = sorted(json.load(open(os.path.join(D, 'rows.json'))), key=lambda r: -r['n'])
nums = [int(x) for x in sys.argv[2:]]
W, H = 260, 300
sheet = Image.new('L', (W * len(nums), H), 255); dr = ImageDraw.Draw(sheet)
for i, n in enumerate(nums):
    r = rows[n - 1]
    f = freetype.Face(os.path.join(D, 'uchen', r['fn'])); f.set_pixel_sizes(0, 180)
    f.load_glyph(r['cid'], freetype.FT_LOAD_RENDER); b = f.glyph.bitmap
    im = Image.frombytes('L', (b.width, b.rows), bytes(b.buffer))
    sheet.paste(Image.eval(im, lambda v: 255 - v), (i * W + 40 + f.glyph.bitmap_left, 200 - f.glyph.bitmap_top))
    dr.text((i * W + 4, 4), str(n), fill=0)
out = os.path.join(D, 'zoom.png'); sheet.save(out); print(out)
