# -*- coding: utf-8 -*-
# Python 2.7. Gửi một yêu cầu FastCGI tối thiểu và in số byte STDOUT nhận được.
# Dùng: python fcgi_probe.py HOST PORT SCRIPT_FILENAME
import socket, struct, sys

def rec(t, body, rid=1):
    return struct.pack('>BBHHBB', 1, t, rid, len(body), 0, 0) + body

def nv(k, v):
    return struct.pack('>BB', len(k), len(v)) + k + v

host, port, script = sys.argv[1], int(sys.argv[2]), sys.argv[3]
params = nv('SCRIPT_FILENAME', script) + nv('REQUEST_METHOD', 'GET') + nv('SERVER_PROTOCOL', 'HTTP/1.1')
msg = rec(1, struct.pack('>HB5x', 1, 0)) + rec(4, params) + rec(4, '') + rec(5, '')
total = 0
try:
    s = socket.create_connection((host, port), 5)
    s.settimeout(5)
    s.sendall(msg)
    buf = ''
    while True:
        d = s.recv(65536)
        if not d:
            break
        buf += d
    while len(buf) >= 8:
        v, t, rid, clen, plen, _ = struct.unpack('>BBHHBB', buf[:8])
        if t == 6:
            total += clen
        buf = buf[8 + clen + plen:]
except Exception:
    pass
print(total)
