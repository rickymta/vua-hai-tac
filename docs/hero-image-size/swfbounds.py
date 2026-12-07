#!/usr/bin/env python3
"""Do khung (bounds, pixel) cua lop <name>_stand trong cac SWF model battle/*.swf.
Tinh hop cua moi frame (chi khung hinh hoc tu DefineShape/Sprite/Text/Bits, ap ma tran)."""
import struct, sys, zlib, os, json

try:
    import lzma
except ImportError:
    lzma = None


class Bits:
    def __init__(s, d, p=0):
        s.d, s.p, s.b = d, p, 0
    def ub(s, n):
        v = 0
        for _ in range(n):
            byte = s.d[s.p]
            v = (v << 1) | ((byte >> (7 - s.b)) & 1)
            s.b += 1
            if s.b == 8:
                s.b = 0; s.p += 1
        return v
    def sb(s, n):
        if n == 0: return 0
        v = s.ub(n)
        if v & (1 << (n - 1)): v -= 1 << n
        return v
    def fb(s, n):
        return s.sb(n) / 65536.0
    def align(s):
        if s.b: s.b = 0; s.p += 1


def rect(bt):
    n = bt.ub(5)
    r = [bt.sb(n) for _ in range(4)]
    bt.align()
    return r  # xmin xmax ymin ymax (twips)


def matrix(bt):
    a = d = 1.0; b = c = 0.0
    if bt.ub(1):
        n = bt.ub(5); a = bt.fb(n); d = bt.fb(n)
    if bt.ub(1):
        n = bt.ub(5); b = bt.fb(n); c = bt.fb(n)
    n = bt.ub(5); tx = bt.sb(n); ty = bt.sb(n)
    bt.align()
    return (a, b, c, d, tx, ty)


def mul(m1, m2):  # m1 applied after m2 (parent * child)
    a1, b1, c1, d1, x1, y1 = m1
    a2, b2, c2, d2, x2, y2 = m2
    return (a1 * a2 + c1 * b2, b1 * a2 + d1 * b2, a1 * c2 + c1 * d2, b1 * c2 + d1 * d2,
            a1 * x2 + c1 * y2 + x1, b1 * x2 + d1 * y2 + y1)


def xform(m, r):
    a, b, c, d, tx, ty = m
    xs, ys = [], []
    for x in (r[0], r[1]):
        for y in (r[2], r[3]):
            xs.append(a * x + c * y + tx); ys.append(b * x + d * y + ty)
    return [min(xs), max(xs), min(ys), max(ys)]


def union(r1, r2):
    if r1 is None: return r2
    if r2 is None: return r1
    return [min(r1[0], r2[0]), max(r1[1], r2[1]), min(r1[2], r2[2]), max(r1[3], r2[3])]


def read_tags(body, pos, end):
    out = []
    while pos < end:
        cl = struct.unpack_from('<H', body, pos)[0]; pos += 2
        code, ln = cl >> 6, cl & 0x3f
        if ln == 0x3f:
            ln = struct.unpack_from('<I', body, pos)[0]; pos += 4
        out.append((code, pos, ln))
        pos += ln
        if code == 0: break
    return out


def load(path):
    data = open(path, 'rb').read()
    sig = data[:3]
    if sig == b'CWS': body = zlib.decompress(data[8:])
    elif sig == b'FWS': body = data[8:]
    elif sig == b'ZWS':
        body = lzma.LZMADecompressor(lzma.FORMAT_RAW, filters=[{'id': lzma.FILTER_LZMA1, **lzma._decode_filter_properties(lzma.FILTER_LZMA1, data[12:17])}]).decompress(data[17:])
    else: raise ValueError(sig)
    bt = Bits(body); rect(bt); hl = bt.p + 4
    return body, read_tags(body, hl, len(body))


SHAPE = {2, 22, 32, 83, 11, 33, 37, 46, 84}


def analyze(path):
    body, tags = load(path)
    bounds = {}   # char id -> rect for shapes/texts
    sprites = {}  # id -> list of frames: list of display lists snapshots
    symbols = {}
    for code, p, ln in tags:
        if code in SHAPE:
            cid = struct.unpack_from('<H', body, p)[0]
            bounds[cid] = rect(Bits(body, p + 2))
        elif code == 39:
            cid = struct.unpack_from('<H', body, p)[0]
            sub = read_tags(body, p + 4, p + ln)
            frames = []; dl = {}
            for sc, sp, sl in sub:
                if sc in (26, 70):
                    bt = Bits(body, sp)
                    if sc == 26:
                        fl = body[sp]; bt.p = sp + 1
                    else:
                        fl = body[sp]; bt.p = sp + 2
                    depth = struct.unpack_from('<H', body, bt.p)[0]; bt.p += 2
                    if sc == 70 and (body[sp + 1] & 0x08 or (body[sp + 1] & 0x10 and fl & 0x02)):
                        # has class name: skip string
                        if body[sp + 1] & 0x08:
                            e = body.index(b'\0', bt.p); bt.p = e + 1
                    move = fl & 1
                    ch = None
                    if fl & 0x02:
                        ch = struct.unpack_from('<H', body, bt.p)[0]; bt.p += 2
                    m = None
                    if fl & 0x04:
                        m = matrix(bt)
                    ent = dl.get(depth, [None, (1, 0, 0, 1, 0, 0)])
                    if not move or depth not in dl:
                        ent = [ch, m or (1, 0, 0, 1, 0, 0)]
                    else:
                        ent = list(ent)
                        if ch is not None: ent[0] = ch
                        if m is not None: ent[1] = m
                    dl[depth] = ent
                elif sc in (5, 28):
                    depth = struct.unpack_from('<H', body, sp + (2 if sc == 5 else 0))[0]
                    dl.pop(depth, None)
                elif sc == 1:
                    frames.append({k: tuple(v) for k, v in dl.items()})
            sprites[cid] = frames
        elif code == 76:
            n = struct.unpack_from('<H', body, p)[0]; q = p + 2
            for _ in range(n):
                cid = struct.unpack_from('<H', body, q)[0]; q += 2
                e = body.index(b'\0', q); symbols[body[q:e].decode('utf8', 'replace')] = cid; q = e + 1
    cache = {}

    def sb(cid, frame=None, depth=0):
        if depth > 20: return None
        if cid in bounds: return bounds[cid]
        if cid not in sprites: return None
        key = (cid, frame)
        if key in cache: return cache[key]
        fr = sprites[cid]
        idxs = range(len(fr)) if frame is None else [min(frame, len(fr) - 1)] if fr else []
        r = None
        for i in idxs:
            for ch, m in fr[i].values():
                if ch is None: continue
                cb = sb(ch, None if frame is None else 0, depth + 1)
                if cb: r = union(r, xform(m, cb))
        cache[key] = r
        return r
    return symbols, sb


if __name__ == '__main__':
    d = sys.argv[1]
    res = {}
    for f in sorted(os.listdir(d)):
        if not f.endswith('.swf') or f.endswith('_small.swf'): continue
        name = f[:-4]
        try:
            syms, sb = analyze(os.path.join(d, f))
        except Exception as e:
            res[name] = {'err': str(e)}; continue
        cls = name + '_stand'
        if cls not in syms: continue
        cid = syms[cls]
        r1 = sb(cid, 0); ra = sb(cid, None)
        tw = lambda r: None if r is None else [round(v / 20, 1) for v in r]
        res[name] = {'frame1': tw(r1), 'all': tw(ra)}
    json.dump(res, open(sys.argv[2], 'w'), indent=0)
    print(len(res))
