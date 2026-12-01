"""Render the dictionary's Dzongkha glyphs on numbered contact sheets, to check each glyph against its decoded text.
usage: sheets.py <glyphs dir> -> <dir>/sheet_N.png and <dir>/sheet_N.txt (number, glyph id, decoded text)"""
import json, os, sys
import freetype
from PIL import Image, ImageDraw

D = sys.argv[1]
rows = json.load(open(os.path.join(D, 'rows.json')))
rows.sort(key=lambda r: -r['n'])
faces = {}
W, H, COLS, PER = 170, 150, 8, 80


def glyph_img(fn, gid, px=96):
    f = faces.get(fn) or faces.setdefault(fn, freetype.Face(os.path.join(D, 'uchen', fn)))
    f.set_pixel_sizes(0, px)
    f.load_glyph(gid, freetype.FT_LOAD_RENDER)
    b = f.glyph.bitmap
    im = Image.frombytes('L', (b.width, b.rows), bytes(b.buffer)) if b.width and b.rows else Image.new('L', (1, 1))
    return im, f.glyph.bitmap_left, f.glyph.bitmap_top


for s in range(0, len(rows), PER):
    page = rows[s:s + PER]
    sheet = Image.new('L', (W * COLS, H * ((len(page) + COLS - 1) // COLS)), 255)
    dr = ImageDraw.Draw(sheet)
    lines = []
    for i, r in enumerate(page):
        n = s + i + 1
        x, y = (i % COLS) * W, (i // COLS) * H
        im, left, top = glyph_img(r['fn'], r['cid'])
        base = y + 100
        sheet.paste(Image.eval(im, lambda v: 255 - v), (x + 40 + left, base - top))
        dr.text((x + 4, y + 4), str(n), fill=0)
        dr.line([(x, y), (x + W, y)], fill=200); dr.line([(x, y), (x, y + H)], fill=200)
        lines.append(f"{n}\t{r['cid']}\t{r['t']}\t{r['n']}")
    k = s // PER + 1
    sheet.save(os.path.join(D, f'sheet_{k}.png'))
    open(os.path.join(D, f'sheet_{k}.txt'), 'w').write('\n'.join(lines) + '\n')
    print('sheet', k, len(page))
