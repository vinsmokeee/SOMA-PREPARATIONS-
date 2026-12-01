#!/bin/bash
# usage: ctx2.sh cid [cid...] : 4 contexts per glyph from the pages where it is used
G=/tmp/claude-0/-home-user-SOMA-PREPARATIONS-/0bd4e93e-965e-5d59-8f92-3f48621e7a2f/scratchpad/dzref
for c in "$@"; do
  P=$(python3 -c "import json;d=json.load(open('$G/glyphs/glyphs.json'));print(','.join(str(p) for x in d['glyphs'] if x['cid']==$c and 'DDC Uchen' in x['font'] and 'Numbers' not in x['font'] for p in x['pages']))")
  python3 /home/user/SOMA-PREPARATIONS-/scripts/me/session-tools/dz/ctx.py $G/dictionary.pdf $c $P 2>/dev/null | head -4
done
