# -*- coding: utf-8 -*-
"""Áp bản dịch props_vi.VI vào zh_CN$Globalization_properties.as.

Dùng: py -3 apply_props.py <vào.as> <ra.as>
Chỉ thay giá trị của các khoá có trong VI. Thoát mã 1 nếu còn chữ Hán,
thiếu khoá, hoặc lệch {n} / số thẻ HTML so với bản gốc.
"""
import re, sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from props_vi import VI

CJK = re.compile('[㐀-鿿豈-﫿]')
src, dst = sys.argv[1], sys.argv[2]
raw = open(src, 'rb').read()
t = raw.decode('utf-8')
pat = re.compile(r'"([^"]+)":"((?:[^"\\]|\\.)*)"')
errs = []
seen = set()

def tags(s):
    return sorted(re.findall(r'</?[a-zA-Z]+', s))

def sub(m):
    k, v = m.group(1), m.group(2)
    if k not in VI:
        return m.group(0)
    seen.add(k)
    n = VI[k]
    if sorted(re.findall(r'\{\d\}', v)) != sorted(re.findall(r'\{\d\}', n)):
        errs.append('placeholder %s: %s -> %s' % (k, v, n))
    if tags(v) != tags(n):
        errs.append('tags %s' % k)
    if v.count('\\n') != n.count('\\n'):
        errs.append('newline %s' % k)
    if '"' in n:
        errs.append('quote %s' % k)
    return '"%s":"%s"' % (k, n)

out = pat.sub(sub, t)
for k in VI:
    if k not in seen:
        errs.append('key not found: %s' % k)
left = [(k, v) for k, v in pat.findall(out) if CJK.search(v)]
for k, v in left:
    errs.append('CHUA DICH %s: %s' % (k, v[:60]))
print('translated', len(seen), 'remaining CJK', len(left))
for e in errs:
    print(e)
open(dst, 'wb').write(out.encode('utf-8'))
sys.exit(1 if errs else 0)
