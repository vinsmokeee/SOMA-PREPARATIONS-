import json, sys
mod, js = sys.argv[1], sys.argv[2]
d = json.load(open(js))["mcq"]
s = open(mod).read()
assert "__MCQ__" in s
s = s.replace('r"""__MCQ__"""', 'r"""' + json.dumps(d, indent=0, ensure_ascii=False) + '"""')
open(mod, "w").write(s)
