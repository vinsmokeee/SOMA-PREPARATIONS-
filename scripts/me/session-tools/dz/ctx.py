"""Show text contexts of given glyph ids on some pages: ctx.py <pdf> <cid,cid> <page,page>"""
import sys
from pdfminer.converter import PDFLayoutAnalyzer
from pdfminer.pdfinterp import PDFPageInterpreter, PDFResourceManager
from pdfminer.pdfpage import PDFPage
pdf = sys.argv[1]; cids = {int(x) for x in sys.argv[2].split(',')}; pages = {int(x) for x in sys.argv[3].split(',')}
seq = []
class Dev(PDFLayoutAnalyzer):
    def render_char(self, matrix, font, fontsize, scaling, rise, cid, ncs, gs):
        if 'Uchen' in getattr(font, 'basefont', ''):
            seq.append((cid, font.to_unichr(cid)))
        return 1
rm = PDFResourceManager(); dev = Dev(rm); it = PDFPageInterpreter(rm, dev)
with open(pdf, 'rb') as f:
    for i, p in enumerate(PDFPage.get_pages(f)):
        if i + 1 in pages:
            it.process_page(p)
        if i + 1 > max(pages):
            break
for k, (cid, t) in enumerate(seq):
    if cid in cids:
        print(cid, ''.join(x[1] for x in seq[max(0, k - 6):k]) + '[' + str(cid) + ']' + ''.join(x[1] for x in seq[k + 1:k + 6]))
