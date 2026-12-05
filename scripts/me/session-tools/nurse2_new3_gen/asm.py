import random
import b_gen, b_hand, c_gen
from common import mk
rng = random.Random(9)
drop = ["All nurses in the ward are trained", "A health centre has 5 staff", "Choose the odd one out:"]
bg = [q for q in b_gen.B if not any(q[0].startswith(d) for d in drop)]
SRC = "Source: Radiation Emergency Medical Management (US HHS), START Adult Triage (text version) https://remm.hhs.gov/startalgotext.htm (web search summary only; page not opened)"
items = []
for h in b_hand.H:
    q = mk(rng, h[0], h[1], h[2], h[3]); items.append(q + ((SRC,) if h[4] else ()))
for q in bg: items.append(tuple(q))
rng.shuffle(items)
def lit(L): return "[\n" + "".join("    " + repr(tuple(x)) + ",\n" for x in L) + "]"
tpl = open('tpl.txt').read()
open('/home/user/SOMA-PREPARATIONS-/scripts/me/me_technical2_nursing_new3.py','w').write(tpl.replace("@@B@@", lit(items)).replace("@@C@@", lit(c_gen.C)))
