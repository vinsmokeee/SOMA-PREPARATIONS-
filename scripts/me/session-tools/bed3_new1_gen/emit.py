import sys; sys.path.insert(0,'.')
import genA1,genA2,genA3,genB, json
A=genA1.out[:-1]+genA2.out+genA3.out
B=genB.out
print(len(genA1.out),len(genA2.out),len(genA3.out),len(A),len(B))
assert len(A)==125 and len(B)==125
hdr=open('hdr.py').read()
lines=[]
for pre,L in (("A",A),("B",B)):
    for i,q in enumerate(L,1):
        key=f"{pre}N{i}"
        lines.append("m(%r, %s, %r, %r, %r, %r)," % (key, "LR" if pre=="A" else "DI", q["stem"], q["opts"], q["ans"], q["exp"]))
        if pre=="A" and i==125: lines.append("# ---------------- Section B")
open('/home/user/SOMA-PREPARATIONS-/scripts/me/me_bed3_new1.py','w').write(hdr+"\n".join(lines)+"\n]\n")
