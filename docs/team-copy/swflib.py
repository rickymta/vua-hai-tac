"""Đọc/ghi SWF tối thiểu cho gen_teamwar_small.py: thẻ (tag), DefineSprite, PlaceObject2/3, MATRIX, SymbolClass,
bảng chuỗi của DoABC/DoABC2 và khung bao (bounds) của shape/sprite."""
import struct
import zlib


class BitReader:
    def __init__(self, data, pos=0):
        self.data, self.pos, self.bit = data, pos, 0

    def ub(self, n):
        v = 0
        for _ in range(n):
            byte = self.data[self.pos]
            v = (v << 1) | ((byte >> (7 - self.bit)) & 1)
            self.bit += 1
            if self.bit == 8:
                self.bit, self.pos = 0, self.pos + 1
        return v

    def sb(self, n):
        v = self.ub(n)
        if n and v & (1 << (n - 1)):
            v -= 1 << n
        return v

    def align(self):
        if self.bit:
            self.bit, self.pos = 0, self.pos + 1
        return self.pos


class BitWriter:
    def __init__(self):
        self.bits = []

    def ub(self, n, v):
        for i in range(n - 1, -1, -1):
            self.bits.append((v >> i) & 1)

    def sb(self, n, v):
        self.ub(n, v & ((1 << n) - 1))

    def bytes(self):
        b = self.bits + [0] * (-len(self.bits) % 8)
        return bytes(int("".join(map(str, b[i:i + 8])), 2) for i in range(0, len(b), 8))


def nbits_signed(*vals):
    n = 1
    for v in vals:
        while not (-(1 << (n - 1)) <= v < (1 << (n - 1))):
            n += 1
    return n


def read_rect(data, pos):
    br = BitReader(data, pos)
    n = br.ub(5)
    xmin, xmax, ymin, ymax = br.sb(n), br.sb(n), br.sb(n), br.sb(n)
    return (xmin, xmax, ymin, ymax), br.align()


def read_matrix(data, pos):
    """Trả (a, b, c, d, tx, ty) với a,d = scale (float), b,c = rotate/skew, tx,ty = twips; và vị trí sau matrix."""
    br = BitReader(data, pos)
    a = d = 1.0
    b = c = 0.0
    if br.ub(1):
        n = br.ub(5)
        a, d = br.sb(n) / 65536.0, br.sb(n) / 65536.0
    if br.ub(1):
        n = br.ub(5)
        b, c = br.sb(n) / 65536.0, br.sb(n) / 65536.0
    n = br.ub(5)
    tx, ty = br.sb(n), br.sb(n)
    return (a, b, c, d, tx, ty), br.align()


def write_matrix(m):
    a, b, c, d, tx, ty = m
    bw = BitWriter()
    ia, id_ = int(round(a * 65536)), int(round(d * 65536))
    if ia != 65536 or id_ != 65536:
        bw.ub(1, 1)
        n = nbits_signed(ia, id_)
        bw.ub(5, n); bw.sb(n, ia); bw.sb(n, id_)
    else:
        bw.ub(1, 0)
    ib, ic = int(round(b * 65536)), int(round(c * 65536))
    if ib or ic:
        bw.ub(1, 1)
        n = nbits_signed(ib, ic)
        bw.ub(5, n); bw.sb(n, ib); bw.sb(n, ic)
    else:
        bw.ub(1, 0)
    tx, ty = int(round(tx)), int(round(ty))
    n = nbits_signed(tx, ty) if (tx or ty) else 0
    bw.ub(5, n)
    if n:
        bw.sb(n, tx); bw.sb(n, ty)
    return bw.bytes()


def parse_tags(data, pos, end):
    tags = []
    while pos < end:
        cl = struct.unpack_from("<H", data, pos)[0]
        code, ln = cl >> 6, cl & 0x3f
        hdr = 2
        if ln == 0x3f:
            ln = struct.unpack_from("<I", data, pos + 2)[0]
            hdr = 6
        tags.append([code, data[pos + hdr:pos + hdr + ln]])
        pos += hdr + ln
        if code == 0:
            break
    return tags


def tag_bytes(code, body):
    # Luôn dùng dạng dài cho các thẻ có thể chứa bitmap/sprite để an toàn; dạng ngắn khi < 63 byte.
    if len(body) < 0x3f and code not in (6, 21, 35, 36, 20, 90):
        return struct.pack("<H", (code << 6) | len(body)) + body
    return struct.pack("<HI", (code << 6) | 0x3f, len(body)) + body


def read_swf(path):
    raw = open(path, "rb").read()
    sig = raw[:3]
    if sig == b"FWS":
        data = raw
    elif sig == b"CWS":
        data = raw[:8] + zlib.decompress(raw[8:])
    elif sig == b"ZWS":
        import lzma
        # ZWS: 4 byte độ dài nén, 5 byte props LZMA, rồi dữ liệu.
        props = raw[12:17]
        dec = lzma.LZMADecompressor(lzma.FORMAT_RAW, filters=[lzma._decode_filter_properties(lzma.FILTER_LZMA1, props)])
        data = b"FWS" + raw[3:8] + dec.decompress(raw[17:])
    else:
        raise ValueError("không phải SWF: " + path)
    version = data[3]
    rect, p = read_rect(data, 8)
    header_rest = data[8:p + 4]  # rect + frameRate + frameCount
    tags = parse_tags(data, p + 4, len(data))
    return {"version": version, "header_rest": header_rest, "tags": tags, "sig": sig}


def write_swf(swf, path, compress=True):
    body = swf["header_rest"] + b"".join(tag_bytes(c, b) for c, b in swf["tags"])
    total = 8 + len(body)
    if compress:
        out = b"CWS" + bytes([swf["version"]]) + struct.pack("<I", total) + zlib.compress(body, 9)
    else:
        out = b"FWS" + bytes([swf["version"]]) + struct.pack("<I", total) + body
    open(path, "wb").write(out)


def read_cstr(data, pos):
    e = data.index(b"\0", pos)
    return data[pos:e], e + 1


def symbol_classes(tags):
    m = {}
    for code, body in tags:
        if code == 76:
            n = struct.unpack_from("<H", body, 0)[0]
            p = 2
            for _ in range(n):
                cid = struct.unpack_from("<H", body, p)[0]
                name, p = read_cstr(body, p + 2)
                m[name.decode("utf-8")] = cid
    return m


def build_symbol_class(pairs):
    out = struct.pack("<H", len(pairs))
    for cid, name in pairs:
        out += struct.pack("<H", cid) + name.encode("utf-8") + b"\0"
    return out


# ---------- ABC: chỉ đọc/ghi bảng chuỗi, phần còn lại giữ nguyên ----------

def read_u30(data, pos):
    v = 0
    shift = 0
    while True:
        b = data[pos]
        pos += 1
        v |= (b & 0x7f) << shift
        if not b & 0x80:
            return v, pos
        shift += 7


def write_u30(v):
    out = bytearray()
    while True:
        b = v & 0x7f
        v >>= 7
        if v:
            out.append(b | 0x80)
        else:
            out.append(b)
            return bytes(out)


def abc_split(abc):
    """Trả (prefix trước bảng chuỗi, danh sách chuỗi bytes, phần sau bảng chuỗi)."""
    p = 4
    n, p = read_u30(abc, p)
    for _ in range(max(n - 1, 0)):
        _, p = read_u30(abc, p)
    n, p = read_u30(abc, p)
    for _ in range(max(n - 1, 0)):
        _, p = read_u30(abc, p)
    n, p = read_u30(abc, p)
    p += 8 * max(n - 1, 0)
    prefix = abc[:p]
    n, p = read_u30(abc, p)
    strings = []
    for _ in range(max(n - 1, 0)):
        ln, p = read_u30(abc, p)
        strings.append(abc[p:p + ln])
        p += ln
    return prefix, strings, abc[p:]


def abc_join(prefix, strings, rest):
    out = bytearray(prefix)
    out += write_u30(len(strings) + 1 if strings else 0)
    for s in strings:
        out += write_u30(len(s)) + s
    return bytes(out) + rest


# ---------- Khung bao ----------

SHAPE_TAGS = {2, 22, 32, 83}
SPRITE_TAG = 39


def char_id(code, body):
    if code in SHAPE_TAGS or code == SPRITE_TAG or code in (6, 21, 35, 36, 20, 90, 46, 84, 37, 11, 33, 7, 34):
        return struct.unpack_from("<H", body, 0)[0]
    return None


def parse_place(code, body):
    """PlaceObject2/3 -> dict(flags, depth, cid, matrix, matrix_span(start,end) trong body)."""
    f1 = body[0]
    p = 1
    f2 = 0
    if code == 70:
        f2 = body[1]
        p = 2
    depth = struct.unpack_from("<H", body, p)[0]
    p += 2
    if code == 70 and ((f2 & 0x08) or ((f2 & 0x10) and (f1 & 0x02))):
        _, p = read_cstr(body, p)
    cid = None
    if f1 & 0x02:
        cid = struct.unpack_from("<H", body, p)[0]
        p += 2
    mat = None
    span = (p, p)
    if f1 & 0x04:
        mat, e = read_matrix(body, p)
        span = (p, e)
    return {"f1": f1, "f2": f2, "depth": depth, "cid": cid, "matrix": mat, "span": span}


def transform_rect(r, m):
    xmin, xmax, ymin, ymax = r
    a, b, c, d, tx, ty = m
    pts = [(x, y) for x in (xmin, xmax) for y in (ymin, ymax)]
    xs = [a * x + c * y + tx for x, y in pts]
    ys = [b * x + d * y + ty for x, y in pts]
    return (min(xs), max(xs), min(ys), max(ys))


def union(r1, r2):
    if r1 is None:
        return r2
    if r2 is None:
        return r1
    return (min(r1[0], r2[0]), max(r1[1], r2[1]), min(r1[2], r2[2]), max(r1[3], r2[3]))


class Bounds:
    def __init__(self, tags):
        self.chars = {}
        for code, body in tags:
            cid = char_id(code, body)
            if cid is not None:
                self.chars[cid] = (code, body)
        self.cache = {}

    def of(self, cid, depth=0):
        if cid in self.cache:
            return self.cache[cid]
        if cid not in self.chars or depth > 30:
            return None
        code, body = self.chars[cid]
        r = None
        if code in SHAPE_TAGS or code in (46, 84):
            r, _ = read_rect(body, 2)
        elif code == SPRITE_TAG:
            r = self.sprite_frame1(body, depth)
        self.cache[cid] = r
        return r

    def sprite_frame1(self, body, depth=0):
        sub = parse_tags(body, 4, len(body))
        disp = {}
        for code, b in sub:
            if code in (26, 70):
                pl = parse_place(code, b)
                cur = disp.get(pl["depth"], [None, (1, 0, 0, 1, 0, 0)])
                if pl["cid"] is not None:
                    cur = [pl["cid"], cur[1] if (pl["f1"] & 1) else (1, 0, 0, 1, 0, 0)]
                if pl["matrix"] is not None:
                    cur[1] = pl["matrix"]
                disp[pl["depth"]] = cur
            elif code in (5, 28):
                disp.pop(struct.unpack_from("<H", b, 2 if code == 5 else 0)[0], None)
            elif code == 1:
                break
        r = None
        for cid, m in disp.values():
            if cid is None:
                continue
            cr = self.of(cid, depth + 1)
            if cr:
                r = union(r, transform_rect(cr, m))
        return r


# ---------- Phụ thuộc giữa các character (để bỏ phần không dùng) ----------

BITMAP_TAGS = {6, 21, 35, 36, 20, 90}


def _fillstyles(br_data, p, shape_ver, deps):
    data = br_data
    n = data[p]; p += 1
    if n == 0xff and shape_ver >= 2:
        n = struct.unpack_from("<H", data, p)[0]; p += 2
    for _ in range(n):
        p = _fillstyle(data, p, shape_ver, deps)
    return p


def _fillstyle(data, p, shape_ver, deps):
    t = data[p]; p += 1
    if t == 0x00:
        p += 4 if shape_ver >= 3 else 3
    elif t in (0x10, 0x12, 0x13):
        _, p = read_matrix(data, p)
        br = BitReader(data, p)
        br.ub(2); br.ub(2)
        ng = br.ub(4)
        p = br.align()
        p += ng * (1 + (4 if shape_ver >= 3 else 3))
        if t == 0x13:
            p += 2
    elif t in (0x40, 0x41, 0x42, 0x43):
        deps.add(struct.unpack_from("<H", data, p)[0]); p += 2
        _, p = read_matrix(data, p)
    else:
        raise ValueError("fill style lạ %x" % t)
    return p


def _linestyles(data, p, shape_ver, deps):
    n = data[p]; p += 1
    if n == 0xff and shape_ver >= 2:
        n = struct.unpack_from("<H", data, p)[0]; p += 2
    for _ in range(n):
        if shape_ver == 4:
            p += 2
            br = BitReader(data, p)
            # LINESTYLE2: StartCap 2, Join 2, HasFill 1, NoHScale 1, NoVScale 1, PixelHinting 1, Reserved 5,
            # NoClose 1, EndCap 2 = 16 bit.
            br.ub(2); join = br.ub(2); has_fill = br.ub(1)
            br.ub(3); br.ub(5); br.ub(1); br.ub(2)
            p = br.align()
            if join == 2:
                p += 2
            if has_fill:
                p = _fillstyle(data, p, shape_ver, deps)
            else:
                p += 4
        else:
            p += 2 + (4 if shape_ver >= 3 else 3)
    return p


def shape_deps(code, body):
    ver = {2: 1, 22: 2, 32: 3, 83: 4}[code]
    deps = set()
    _, p = read_rect(body, 2)
    if ver == 4:
        _, p = read_rect(body, p)
        p += 1
    p = _fillstyles(body, p, ver, deps)
    p = _linestyles(body, p, ver, deps)
    br = BitReader(body, p)
    nf, nl = br.ub(4), br.ub(4)
    while True:
        if br.ub(1) == 0:  # non-edge
            flags = br.ub(5)
            if flags == 0:
                break
            if flags & 1:
                n = br.ub(5); br.sb(n); br.sb(n)
            if flags & 2:
                br.ub(nf)
            if flags & 4:
                br.ub(nf)
            if flags & 8:
                br.ub(nl)
            if flags & 16:
                p = br.align()
                p = _fillstyles(body, p, ver, deps)
                p = _linestyles(body, p, ver, deps)
                br = BitReader(body, p)
                nf, nl = br.ub(4), br.ub(4)
        else:
            straight = br.ub(1)
            n = br.ub(4) + 2
            if straight:
                if br.ub(1):
                    br.sb(n); br.sb(n)
                else:
                    br.ub(1); br.sb(n)
            else:
                br.sb(n); br.sb(n); br.sb(n); br.sb(n)
    return deps


def sprite_deps(body):
    deps = set()
    for code, b in parse_tags(body, 4, len(body)):
        if code == 4:
            deps.add(struct.unpack_from("<H", b, 0)[0])
        elif code in (26, 70):
            pl = parse_place(code, b)
            if pl["cid"] is not None:
                deps.add(pl["cid"])
    return deps
