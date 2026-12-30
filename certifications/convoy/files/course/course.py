#!/usr/bin/python3
"""Tells the course to the ships that ask, and writes down who leaves: course <port>."""
import http.server
import sys
import time

COURSE = "/srv/course/course.txt"


class Bridge(http.server.BaseHTTPRequestHandler):
    def do_GET(self):
        ship, _, says = self.path.strip("/").partition("/")
        answer = b""
        if says == "goodbye":
            print(time.strftime("%T"), ship, "says goodbye", flush=True)
        else:
            with open(COURSE, "rb") as course:
                answer = course.read()
        self.send_response(200)
        self.send_header("Content-Length", str(len(answer)))
        self.end_headers()
        self.wfile.write(answer)

    def log_message(self, *_):
        """The log is only for those that leave."""


http.server.ThreadingHTTPServer(("0.0.0.0", int(sys.argv[1])), Bridge).serve_forever()
