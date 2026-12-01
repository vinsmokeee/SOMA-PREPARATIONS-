"""Print the glyph sequence (font, cid, decoded text) of one PDF page. usage: seq.py <pdf> <page> [max]"""
import sys
from pdfminer.converter import PDFLayoutAnalyzer
from pdfminer.pdfinterp import PDFPageInterpreter, PDFResourceManager
from pdfminer.pdfpage import PDFPage
pdf, pno = sys.argv[1], int(sys.argv[2]); mx = int(sys.argv[3]) if len(sys.argv) > 3 else 200
out = []
class Dev(PDFLayoutAnalyzer):
    def render_char(self, matrix, font, fontsize, scaling, rise, cid, ncs, gs):
        out.append((getattr(font, 'basefont', ''), cid, font.to_unichr(cid) if True else None, round(matrix[4]), round(matrix[5])))
        return 1
rm = PDFResourceManager(); dev = Dev(rm); it = PDFPageInterpreter(rm, dev)
with open(pdf, 'rb') as f:
    for i, p in enumerate(PDFPage.get_pages(f)):
        if i + 1 == pno:
            it.process_page(p); break
for o in out[:mx]:
    print(*o, sep='\t')
