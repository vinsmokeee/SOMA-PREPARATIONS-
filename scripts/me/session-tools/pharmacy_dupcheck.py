import importlib.util, sys, re, difflib, itertools
sys.path.insert(0, 'scripts/me')
items = []
for y in [2023,2022,2021,2020,2019,2018,2016,2015,2013,2012,2011,2010]:
    s = importlib.util.spec_from_file_location(f"p{y}", f"scripts/me/me_technical3_pharmacy_{y}.py"); m = importlib.util.module_from_spec(s); s.loader.exec_module(m)
    for x in m.Q:
        t = re.sub(r'\W+', ' ', x['stem'].lower()).strip()
        if x['type'] == 'passage': t = t[-300:]
        items.append((y, x['key'], x['type'], t))
for a, b in itertools.combinations(items, 2):
    if a[2] != b[2]: continue
    r = difflib.SequenceMatcher(None, a[3], b[3]).ratio()
    if r > 0.8: print(round(r, 2), a[0], a[1], '|', b[0], b[1], '::', a[3][:90], '||', b[3][:90])
print(len(items), 'items')
