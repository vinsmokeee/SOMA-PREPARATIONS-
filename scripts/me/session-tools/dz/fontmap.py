"""Recover correct Unicode for glyphs of an embedded OpenType font whose PDF ToUnicode map is incomplete.

glyph -> text from the font's cmap, then reversed GSUB (single, multiple, alternate, ligature, and the
substitutions inside contextual/chaining lookups), repeated until nothing new is learnt.
"""
from fontTools.ttLib import TTFont


def glyph_text(font: TTFont):
    order = font.getGlyphOrder()
    txt = {}
    for cp, g in font.getBestCmap().items():
        txt.setdefault(g, chr(cp))
    if 'GSUB' not in font:
        return txt
    lookups = font['GSUB'].table.LookupList.Lookup

    def subtables(lk):
        for st in lk.SubTable:
            if lk.LookupType == 7:
                yield st.ExtSubTable.LookupType, st.ExtSubTable
            else:
                yield lk.LookupType, st

    changed = True
    while changed:
        changed = False
        for lk in lookups:
            for typ, st in subtables(lk):
                if typ == 1:
                    for a, b in st.mapping.items():
                        if a in txt and b not in txt:
                            txt[b] = txt[a]; changed = True
                elif typ == 2:
                    for a, outs in st.mapping.items():
                        if a in txt and len(outs) == 1 and outs[0] not in txt:
                            txt[outs[0]] = txt[a]; changed = True
                        elif a in txt and len(outs) > 1:
                            # split: give whole text to first, empty to rest if unknown
                            if outs[0] not in txt:
                                txt[outs[0]] = txt[a]; changed = True
                            for o in outs[1:]:
                                if o not in txt:
                                    txt[o] = ''; changed = True
                elif typ == 3:
                    for a, alts in st.alternates.items():
                        for b in alts:
                            if a in txt and b not in txt:
                                txt[b] = txt[a]; changed = True
                elif typ == 4:
                    for first, ligs in st.ligatures.items():
                        for lig in ligs:
                            comps = [first] + list(lig.Component)
                            if lig.LigGlyph not in txt and all(c in txt for c in comps):
                                txt[lig.LigGlyph] = ''.join(txt[c] for c in comps); changed = True
    return txt
