"""Row count and checksum of every table in data.sql (sorted COPY lines, so row order does not matter), and size
+ sha256 of every file. verify.sh recomputes the same from a restored database and compares."""
import hashlib, json, os, re, sys

def tables_from_dump(path):
    out = {}; cur = None; lines = []
    copy = re.compile(r'^COPY ([^ ]+) \((.*)\) FROM stdin;$')
    for raw in open(path, encoding="utf-8"):
        line = raw.rstrip("\n")
        if cur is None:
            m = copy.match(line)
            if m:
                cur = (m.group(1), m.group(2)); lines = []
        elif line == "\\.":
            out[cur[0]] = {"columns": cur[1], "rows": len(lines), "sha256": digest(lines)}
            cur = None
        else:
            lines.append(line)
    return out

def digest(lines):
    h = hashlib.sha256()
    for l in sorted(lines):
        h.update(l.encode("utf-8")); h.update(b"\n")
    return h.hexdigest()

def files(root):
    res = {}
    for dirpath, _, names in os.walk(root):
        for fn in names:
            full = os.path.join(dirpath, fn)
            rel = os.path.relpath(full, root).replace(os.sep, "/")
            data = open(full, "rb").read()
            res[rel] = {"size": len(data), "sha256": hashlib.sha256(data).hexdigest()}
    return res

if __name__ == "__main__":
    d = sys.argv[1]
    m = {"tables": tables_from_dump(os.path.join(d, "data.sql")), "files": files(os.path.join(d, "files"))}
    json.dump(m, open(os.path.join(d, "manifest.json"), "w"), indent=1, sort_keys=True)
