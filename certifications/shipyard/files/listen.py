#!/usr/bin/python3
"""Listens in a port: escucha <tcp|udp> <port>."""
import socket
import sys

kind = {"tcp": socket.SOCK_STREAM, "udp": socket.SOCK_DGRAM}[sys.argv[1]]
door = socket.socket(socket.AF_INET, kind)
door.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
door.bind(("0.0.0.0", int(sys.argv[2])))
if kind == socket.SOCK_STREAM:
    door.listen()
while True:
    if kind == socket.SOCK_STREAM:
        door.accept()[0].close()
    else:
        door.recvfrom(2048)
