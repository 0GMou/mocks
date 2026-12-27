#!/usr/bin/python3
"""Serves /srv/panel over HTTPS: panel <port>."""
import functools
import http.server
import ssl
import sys

context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
context.load_cert_chain("/etc/panel/cert.pem", "/etc/panel/key.pem")
handler = functools.partial(http.server.SimpleHTTPRequestHandler, directory="/srv/panel")
server = http.server.ThreadingHTTPServer(("0.0.0.0", int(sys.argv[1])), handler)
server.socket = context.wrap_socket(server.socket, server_side=True, do_handshake_on_connect=False)
server.serve_forever()
