import ast,sys
# usage: tup2sql.py <paper prefix> module.py... -> SQL value lines (stdout)
pre=sys.argv[1]
for f in sys.argv[2:]:
    for l in open(f):
        l=l.strip()
        if l.startswith("('"+pre):
            t=ast.literal_eval(l.rstrip(',')); q=lambda s:"'"+str(s).replace("'","''")+"'"
            print(f"({q(t[0])}, {q(t[1])}, {int(t[2])}, {q(t[3])}),")
