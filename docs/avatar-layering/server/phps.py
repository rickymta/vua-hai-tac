# Minimal PHP serialize/unserialize (ints, floats, strings, bools, null, arrays) preserving key order.
def loads(b):
    pos = 0
    def rd_until(ch):
        nonlocal pos
        j = b.index(ch, pos); s = b[pos:j]; pos = j + 1; return s
    def val():
        nonlocal pos
        t = b[pos:pos+1]; pos += 2
        if t == b'i': return int(rd_until(b';'))
        if t == b'd': return float(rd_until(b';'))
        if t == b'b': return rd_until(b';') == b'1'
        if t == b'N': pos -= 1; return None
        if t == b's':
            n = int(rd_until(b':')); pos += 1; s = b[pos:pos+n]; pos += n + 2; return s.decode('utf-8')
        if t == b'a':
            n = int(rd_until(b':')); pos += 1; d = {}
            for _ in range(n):
                k = val(); d[k] = val()
            pos += 1; return d
        raise ValueError('type %r at %d' % (t, pos))
    v = val(); return v
def dumps(v):
    if v is None: return b'N;'
    if isinstance(v, bool): return b'b:%d;' % (1 if v else 0)
    if isinstance(v, int): return b'i:%d;' % v
    if isinstance(v, float): return ('d:%r;' % v).encode()
    if isinstance(v, str):
        e = v.encode('utf-8'); return b's:%d:"' % len(e) + e + b'";'
    if isinstance(v, dict):
        out = [b'a:%d:{' % len(v)]
        for k, x in v.items(): out.append(dumps(k)); out.append(dumps(x))
        out.append(b'}'); return b''.join(out)
    raise TypeError(type(v))
