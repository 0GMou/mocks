#!/usr/bin/env python3
"""Serves the pages that a file of TOML describes: inn /etc/inn.toml"""
import html
import http.server
import ssl
import sys
import threading
import tomllib

LOG = "/var/log/inn.log"
FRAME = """<!doctype html>
<html lang="en"><meta charset="utf-8"><title>{title}</title>
<h1>{title}</h1>
{body}
<p>Cookies that your browser has sent here: <b>{cookies}</b></p></html>
"""
WORD = "<p>The word of this page is <b>{word}</b></p>"
COUNTER = """<p>Visits that your cookie counts: <b>{visits}</b></p>
<p>Visits that the storage of your browser counts: <b id="stored"></b></p>
<script>
const name = "{name}";
const stored = Number(localStorage.getItem(name)) + 1;
localStorage.setItem(name, stored);
document.getElementById("stored").textContent = stored;
</script>
"""


class Page(http.server.BaseHTTPRequestHandler):
    page = {}

    def do_GET(self):
        # Without the whole address there is no page, and it says what has arrived.
        if self.path != self.page.get("path", "/"):
            self.answer(404, f"<p>There is nothing in <code>{html.escape(self.path)}</code></p>")
        elif "cookie" in self.page:
            self.count(self.page["cookie"])
        else:
            self.answer(200, WORD.format(word=html.escape(self.page["word"])))

    def cookies(self):
        pairs = (pair.strip().partition("=") for pair in self.headers.get("Cookie", "").split(";"))
        return {name: value for name, _, value in pairs if name}

    def count(self, name):
        found = self.cookies().get(name, "")
        visits = (int(found) if found.isdecimal() else 0) + 1
        body = COUNTER.format(visits=visits, name=name)
        if visits >= 3:
            body += WORD.format(word=html.escape(self.page["word"]))
        # Only the names: what a cookie says can be the key of something.
        with open(LOG, "a", encoding="utf-8") as log:
            print(f"visits={visits} cookies={','.join(sorted(self.cookies())) or '-'}", file=log)
        self.answer(200, body, f"{name}={visits}; Path=/; SameSite=Lax")

    def answer(self, status, body, cookie=None):
        cookies = html.escape(", ".join(sorted(self.cookies())) or "none")
        content = FRAME.format(title=html.escape(self.page["title"]), body=body, cookies=cookies).encode()
        self.send_response(status)
        self.send_header("Content-Type", "text/html; charset=utf-8")
        self.send_header("Content-Length", str(len(content)))
        self.send_header("Cache-Control", "no-store")
        if cookie:
            self.send_header("Set-Cookie", cookie)
        self.end_headers()
        self.wfile.write(content)

    def log_message(self, *_):
        pass


def serve(page):
    handler = type("Handler", (Page,), {"page": page})
    server = http.server.ThreadingHTTPServer((page.get("address", "0.0.0.0"), page["port"]), handler)
    if "certificate" in page:
        context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
        context.load_cert_chain(page["certificate"], page["key"])
        server.socket = context.wrap_socket(server.socket, server_side=True, do_handshake_on_connect=False)
    threading.Thread(target=server.serve_forever).start()


with open(sys.argv[1], "rb") as declared:
    for one in tomllib.load(declared)["pages"]:
        serve(one)
