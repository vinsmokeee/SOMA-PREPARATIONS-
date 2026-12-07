import http.server, os, sys, urllib.parse
root = sys.argv[1]
class H(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        if self.headers.get("apikey") != "test-secret": self.send_response(401); self.end_headers(); return
        p = urllib.parse.unquote(self.path.split("/storage/v1/object/", 1)[1])
        f = os.path.join(root, p)
        if not os.path.isfile(f): self.send_response(404); self.end_headers(); return
        b = open(f, "rb").read(); self.send_response(200); self.send_header("Content-Length", str(len(b))); self.end_headers(); self.wfile.write(b)
    def log_message(self, *a): pass
http.server.HTTPServer(("127.0.0.1", 8765), H).serve_forever()
