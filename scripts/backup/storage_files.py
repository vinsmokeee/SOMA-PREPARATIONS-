"""Downloads every uploaded file listed in storage.objects (bucket<TAB>name<TAB>size) using the Supabase Storage
API with the secret key, or uploads them back during a restore. Checks each size against the database record."""
import json, os, sys, urllib.parse, urllib.request

def req(method, path, data=None, ctype=None):
    url = os.environ["SUPABASE_URL"].rstrip("/") + path
    key = os.environ["SUPABASE_SECRET_KEY"]
    r = urllib.request.Request(url, data=data, method=method, headers={"Authorization": f"Bearer {key}", "apikey": key})
    if ctype:
        r.add_header("Content-Type", ctype)
    with urllib.request.urlopen(r, timeout=120) as resp:
        return resp.read()

def safe_join(root, bucket, name):
    p = os.path.normpath(os.path.join(root, bucket, name))
    if not p.startswith(os.path.normpath(root) + os.sep):
        raise SystemExit(f"unsafe path in storage: {bucket}/{name}")
    return p

def download(listing, root):
    bad = 0; n = 0
    for line in open(listing, encoding="utf-8"):
        if not line.strip():
            continue
        bucket, name, size = line.rstrip("\n").split("\t")
        body = req("GET", f"/storage/v1/object/{urllib.parse.quote(bucket)}/{urllib.parse.quote(name)}")
        dest = safe_join(root, bucket, name)
        os.makedirs(os.path.dirname(dest), exist_ok=True)
        with open(dest, "wb") as f:
            f.write(body)
        n += 1
        if size and int(size) != len(body):
            bad += 1
            print(f"size differs: {bucket}/<file {n}>", file=sys.stderr)
    print(f"files downloaded: {n}, size mismatches: {bad}")
    if bad:
        sys.exit(1)

def upload(root):
    n = 0
    for bucket in sorted(os.listdir(root)):
        base = os.path.join(root, bucket)
        for dirpath, _, names in os.walk(base):
            for fn in sorted(names):
                full = os.path.join(dirpath, fn)
                name = os.path.relpath(full, base).replace(os.sep, "/")
                with open(full, "rb") as f:
                    data = f.read()
                req("POST", f"/storage/v1/object/{urllib.parse.quote(bucket)}/{urllib.parse.quote(name)}", data, "application/octet-stream")
                n += 1
    print(f"files uploaded: {n}")

if __name__ == "__main__":
    if sys.argv[1] == "download":
        download(sys.argv[2], sys.argv[3])
    elif sys.argv[1] == "upload":
        upload(sys.argv[2])
    else:
        raise SystemExit("usage: storage_files.py download LISTING DIR | upload DIR")
