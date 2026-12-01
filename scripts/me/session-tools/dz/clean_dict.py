"""Write a clean text copy of the DDC dictionary PDF: pdfminer text with the damaged glyphs of the 'DDC Uchen' font
repaired (glyph id -> correct letters, checked by eye on rendered glyph sheets and in word contexts, 1 Dec 2026).
usage: clean_dict.py <dictionary.pdf> <out.txt>   (pages separated by form feed)"""
import sys
from pdfminer.high_level import extract_pages
from pdfminer.layout import LAParams, LTTextContainer
import pdfminer.pdffont as pf

FIX = {1280: 'འི', 1198: 'རྩ', 1090: 'བྱ', 926: 'ལྟ', 1347: 'སླ', 1053: 'སྤྱ', 1047: 'སྤྱ', 1224: 'རྫ', 1174: 'སྨ',
       981: 'སྡ', 1120: 'སྦ', 1150: 'མྱ', 678: 'སྐྱི', 1180: 'སྨྱ', 1353: 'སྭ', 1031: 'པྲི'}
orig = pf.PDFCIDFont.to_unichr


def to_unichr(self, cid):
    if 'DDC Uchen' in (getattr(self, 'basefont', '') or '') and 'Numbers' not in self.basefont and cid in FIX:
        return FIX[cid]
    return orig(self, cid)


pf.PDFCIDFont.to_unichr = to_unichr
out = []
for page in extract_pages(sys.argv[1], laparams=LAParams(line_margin=0.3, char_margin=3.0)):
    lines = []
    for el in page:
        if isinstance(el, LTTextContainer):
            lines.append(el.get_text())
    out.append(''.join(lines))
open(sys.argv[2], 'w', encoding='utf-8').write('\f'.join(out))
print(len(out), 'pages')
