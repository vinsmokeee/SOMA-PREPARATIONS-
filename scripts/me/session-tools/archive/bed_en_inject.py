import sys
mod, ptxt, dtxt = sys.argv[1:4]
fixes = [tuple(x.split('=>')) for x in sys.argv[4:]]
p = open(ptxt).read().strip(); d = open(dtxt).read().strip()
for a, b in fixes:
    a = a.replace('\\n', '\n'); b = b.replace('\\n', '\n')
    assert a in p, a
    p = p.replace(a, b)
s = open(mod).read()
assert '"""' not in p + d
s = s.replace('@@PASSAGE@@', p).replace('@@PRECIS@@', d)
open(mod, 'w').write(s)
