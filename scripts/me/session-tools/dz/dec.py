import sys, io, collections
sys.path.insert(0, '/home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dz')
from fontmap import glyph_text
from fontTools.ttLib import TTFont
from pdfminer.converter import PDFLayoutAnalyzer
from pdfminer.pdfinterp import PDFPageInterpreter, PDFResourceManager
from pdfminer.pdfpage import PDFPage
pdf, pno = sys.argv[1], int(sys.argv[2])
maps = {}
import re
def nm(g):
    b = g.split('.')[0]
    if re.fullmatch(r'uni([0-9A-F]{4})+', b):
        return ''.join(chr(int(b[i:i+4], 16)) for i in range(3, len(b), 4))
    if re.fullmatch(r'u[0-9A-F]{4,6}', b):
        return chr(int(b[1:], 16))
    if '_' in b and all(re.fullmatch(r'uni[0-9A-F]{4}', x) for x in b.split('_')):
        return ''.join(chr(int(x[3:], 16)) for x in b.split('_'))
    return ''
out = []
class Dev(PDFLayoutAnalyzer):
    def render_char(self, matrix, font, fontsize, scaling, rise, cid, ncs, gs):
        bf = getattr(font, 'basefont', '')
        if bf not in maps:
            ff = font.descriptor.get('FontFile2')
            if ff is not None:
                tt = TTFont(io.BytesIO(ff.resolve().get_data()))
                gt = glyph_text(tt); order = tt.getGlyphOrder()
                maps[bf] = {i: nm(g) or gt.get(g, '') for i, g in enumerate(order)}
            else:
                maps[bf] = {}
        t = maps[bf].get(cid)
        if not t:
            try: t = font.to_unichr(cid)
            except Exception: t = '<%d>' % cid
        out.append((round(matrix[5]), round(matrix[4],1), t))
        return font.char_width(cid) * fontsize * scaling * 0.01 if False else 1
rm = PDFResourceManager(); dev = Dev(rm); it = PDFPageInterpreter(rm, dev)
for i, p in enumerate(PDFPage.get_pages(open(pdf, 'rb'))):
    if i + 1 == pno:
        it.process_page(p); break
print({k:len(v) for k,v in maps.items()}, file=sys.stderr)
lines = []; cur = None
for y, x, t in out:
    if cur is None or abs(y - cur) > 4:
        lines.append([]); cur = y
    lines[-1].append(t)
print('\n'.join(''.join(l) for l in lines))
