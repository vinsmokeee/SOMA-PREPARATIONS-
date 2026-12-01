"""Collect every Dzongkha glyph used in a PDF with the text pdfminer gives it, and save each glyph's outline.

usage: glyphs.py <pdf> <outdir>   -> outdir/glyphs.json  [{key, font, cid, texts, n}], outdir/fonts/<objid>.ttf
"""
import collections, json, os, sys
from pdfminer.converter import PDFLayoutAnalyzer
from pdfminer.pdfinterp import PDFPageInterpreter, PDFResourceManager
from pdfminer.pdfpage import PDFPage

pdf, out = sys.argv[1], sys.argv[2]
os.makedirs(os.path.join(out, 'fonts'), exist_ok=True)
seen = collections.defaultdict(lambda: {'texts': collections.Counter(), 'n': 0, 'pages': []})
fontfiles = {}


class Dev(PDFLayoutAnalyzer):
    page = 0

    def render_char(self, matrix, font, fontsize, scaling, rise, cid, ncs, graphicstate):
        name = getattr(font, 'basefont', '') or getattr(font, 'fontname', '')
        if not any(x in name for x in ('Uchen', 'Jomolhari', 'DDC', 'Joyig', 'Tibetan', 'Himalaya')):
            return 0
        try:
            t = font.to_unichr(cid)
        except Exception:
            t = None
        key = f'{name}|{cid}'
        s = seen[key]
        s['texts'][t] += 1
        s['n'] += 1
        if len(s['pages']) < 3 and self.page not in s['pages']:
            s['pages'].append(self.page)
        fd = getattr(font, 'descriptor', None) or {}
        ff = fd.get('FontFile2') if isinstance(fd, dict) else None
        if ff is not None and name not in fontfiles:
            try:
                data = ff.resolve().get_data()
                p = os.path.join(out, 'fonts', f'{len(fontfiles)}.ttf')
                open(p, 'wb').write(data)
                fontfiles[name] = p
            except Exception:
                pass
        return 1


rm = PDFResourceManager(caching=True)
dev = Dev(rm)
interp = PDFPageInterpreter(rm, dev)
with open(pdf, 'rb') as f:
    for i, page in enumerate(PDFPage.get_pages(f)):
        dev.page = i + 1
        interp.process_page(page)
res = [{'key': k, 'font': k.split('|')[0], 'cid': int(k.split('|')[1]), 'texts': dict(v['texts'].most_common()),
        'n': v['n'], 'pages': v['pages']} for k, v in seen.items()]
json.dump({'glyphs': res, 'fonts': fontfiles}, open(os.path.join(out, 'glyphs.json'), 'w'), ensure_ascii=False, indent=0)
print(len(res), 'glyphs;', len(fontfiles), 'font files')
