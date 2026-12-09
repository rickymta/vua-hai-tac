#!/usr/bin/env python
# -*- coding: utf-8 -*-
"""
Minimal WebSocket -> TCP bridge for Ruffle's socketProxy.

Ruffle cannot open raw TCP sockets from the browser. It opens a WebSocket to
the URL configured in `socketProxy` and sends/receives the raw socket bytes as
binary frames. This bridge accepts those WebSocket connections and relays the
bytes to a fixed TCP target (the game's lcserver).

Pure standard library; runs on Python 2.6+ (CentOS 6) and Python 3.

Usage:
    python ws_tcp_bridge.py --listen 0.0.0.0:8003 --target 127.0.0.1:8002
"""
import base64
import hashlib
import optparse
import socket
import struct
import sys
import threading
import time

GUID = "258EAFA5-E914-47DA-95CA-C5AB0DC85B11"
PY3 = sys.version_info[0] >= 3


def log(msg):
    sys.stdout.write("%s %s\n" % (time.strftime("%Y-%m-%d %H:%M:%S"), msg))
    sys.stdout.flush()


def recv_exact(sock, n):
    buf = bytearray()
    while len(buf) < n:
        chunk = sock.recv(n - len(buf))
        if not chunk:
            raise EOFError("connection closed")
        buf.extend(chunk)
    return buf


def read_http_request(sock):
    data = bytearray()
    while b"\r\n\r\n" not in bytes(data):
        chunk = sock.recv(4096)
        if not chunk:
            raise EOFError("closed during handshake")
        data.extend(chunk)
        if len(data) > 65536:
            raise ValueError("handshake too large")
    head, _, rest = bytes(data).partition(b"\r\n\r\n")
    lines = head.decode("latin-1").split("\r\n")
    headers = {}
    for line in lines[1:]:
        if ":" in line:
            k, v = line.split(":", 1)
            headers[k.strip().lower()] = v.strip()
    return lines[0], headers, rest


def handshake(sock):
    request_line, headers, rest = read_http_request(sock)
    key = headers.get("sec-websocket-key")
    if not key or "websocket" not in headers.get("upgrade", "").lower():
        body = b"WebSocket endpoint for Ruffle socketProxy\n"
        sock.sendall(b"HTTP/1.1 400 Bad Request\r\nContent-Type: text/plain\r\n"
                     b"Content-Length: " + str(len(body)).encode() + b"\r\n\r\n" + body)
        raise ValueError("not a websocket request: %s" % request_line)
    accept = base64.b64encode(hashlib.sha1((key + GUID).encode("ascii")).digest())
    resp = (b"HTTP/1.1 101 Switching Protocols\r\n"
            b"Upgrade: websocket\r\n"
            b"Connection: Upgrade\r\n"
            b"Sec-WebSocket-Accept: " + accept + b"\r\n")
    proto = headers.get("sec-websocket-protocol")
    if proto:
        # Echo the first offered subprotocol (e.g. "binary") so browsers accept it.
        resp += b"Sec-WebSocket-Protocol: " + proto.split(",")[0].strip().encode("ascii") + b"\r\n"
    sock.sendall(resp + b"\r\n")
    return rest


def build_frame(payload, opcode=0x2):
    n = len(payload)
    header = bytearray([0x80 | opcode])
    if n < 126:
        header.append(n)
    elif n < 65536:
        header.append(126)
        header.extend(struct.pack("!H", n))
    else:
        header.append(127)
        header.extend(struct.pack("!Q", n))
    return bytes(header) + bytes(payload)


class WsReader(object):
    """Reads WebSocket frames from a socket (client frames are masked)."""

    def __init__(self, sock, initial=b""):
        self.sock = sock
        self.buf = bytearray(initial)

    def _need(self, n):
        while len(self.buf) < n:
            chunk = self.sock.recv(65536)
            if not chunk:
                raise EOFError("websocket closed")
            self.buf.extend(chunk)

    def _take(self, n):
        self._need(n)
        out = self.buf[:n]
        del self.buf[:n]
        return out

    def read_frame(self):
        b1, b2 = self._take(2)
        fin = b1 & 0x80
        opcode = b1 & 0x0F
        masked = b2 & 0x80
        length = b2 & 0x7F
        if length == 126:
            length = struct.unpack("!H", bytes(self._take(2)))[0]
        elif length == 127:
            length = struct.unpack("!Q", bytes(self._take(8)))[0]
        mask = self._take(4) if masked else None
        payload = self._take(length)
        if mask:
            for i in range(length):
                payload[i] ^= mask[i % 4]
        return fin, opcode, payload


def pipe_ws_to_tcp(reader, ws_sock, tcp_sock, tag, send_lock):
    try:
        while True:
            fin, opcode, payload = reader.read_frame()
            if opcode in (0x0, 0x1, 0x2):          # continuation / text / binary
                if payload:
                    tcp_sock.sendall(bytes(payload))
            elif opcode == 0x8:                     # close
                send_lock.acquire()
                try:
                    ws_sock.sendall(build_frame(b"", 0x8))
                finally:
                    send_lock.release()
                break
            elif opcode == 0x9:                     # ping -> pong
                send_lock.acquire()
                try:
                    ws_sock.sendall(build_frame(bytes(payload), 0xA))
                finally:
                    send_lock.release()
    except Exception as e:  # noqa
        log("%s ws->tcp end: %s" % (tag, e))
    finally:
        shutdown(tcp_sock)
        shutdown(ws_sock)


def pipe_tcp_to_ws(ws_sock, tcp_sock, tag, send_lock):
    try:
        while True:
            data = tcp_sock.recv(65536)
            if not data:
                break
            send_lock.acquire()
            try:
                ws_sock.sendall(build_frame(data, 0x2))
            finally:
                send_lock.release()
    except Exception as e:  # noqa
        log("%s tcp->ws end: %s" % (tag, e))
    finally:
        shutdown(ws_sock)
        shutdown(tcp_sock)


def shutdown(s):
    try:
        s.shutdown(socket.SHUT_RDWR)
    except Exception:
        pass
    try:
        s.close()
    except Exception:
        pass


def handle_client(ws_sock, addr, target):
    tag = "[%s:%d]" % addr
    try:
        ws_sock.settimeout(15)
        rest = handshake(ws_sock)
        ws_sock.settimeout(None)
    except Exception as e:  # noqa
        log("%s handshake failed: %s" % (tag, e))
        shutdown(ws_sock)
        return
    try:
        tcp_sock = socket.create_connection(target, 10)
        tcp_sock.settimeout(None)
    except Exception as e:  # noqa
        log("%s cannot reach %s:%d: %s" % (tag, target[0], target[1], e))
        try:
            ws_sock.sendall(build_frame(b"", 0x8))
        except Exception:
            pass
        shutdown(ws_sock)
        return
    log("%s connected -> %s:%d" % (tag, target[0], target[1]))
    lock = threading.Lock()
    reader = WsReader(ws_sock, rest)
    t = threading.Thread(target=pipe_tcp_to_ws, args=(ws_sock, tcp_sock, tag, lock))
    t.daemon = True
    t.start()
    pipe_ws_to_tcp(reader, ws_sock, tcp_sock, tag, lock)
    t.join(2)
    log("%s closed" % tag)


def parse_hostport(s):
    host, port = s.rsplit(":", 1)
    return host, int(port)


def main():
    p = optparse.OptionParser()
    p.add_option("--listen", default="0.0.0.0:8003", help="host:port to accept WebSocket connections")
    p.add_option("--target", default="127.0.0.1:8002", help="host:port of the TCP game server")
    opts, _ = p.parse_args()
    listen = parse_hostport(opts.listen)
    target = parse_hostport(opts.target)

    srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
    srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
    srv.bind(listen)
    srv.listen(64)
    log("ws->tcp bridge listening on %s:%d, target %s:%d" % (listen + target))
    while True:
        try:
            c, addr = srv.accept()
        except KeyboardInterrupt:
            break
        t = threading.Thread(target=handle_client, args=(c, addr, target))
        t.daemon = True
        t.start()


if __name__ == "__main__":
    main()
