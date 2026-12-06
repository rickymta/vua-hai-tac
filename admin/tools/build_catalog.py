# -*- coding: utf-8 -*-
# Sinh admin/data/items.json và heroes.json từ XML của trang admin cũ.
# Python 2.7, chỉ dùng thư viện chuẩn. Đường dẫn ra tính theo vị trí script.
import os
import sys
import json
import io
import xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), 'data')
CONF = os.environ.get('VHT_CATALOG_SRC', '/home/pirate/www/_admincp_v4/config')


def u(s):
    if isinstance(s, bytes):
        return s.decode('utf-8')
    return s


def collect(path, tag, id_attr, out_key):
    rows = {}
    for ev, el in ET.iterparse(path):
        if el.tag == tag:
            i = el.get(id_attr)
            n = el.get('name')
            if i is not None and n is not None:
                try:
                    rows[int(i)] = n.strip()
                except ValueError:
                    pass
            el.clear()
    return [{out_key: k, 'name': rows[k]} for k in sorted(rows)]


def write(name, data):
    if not os.path.isdir(OUT):
        os.makedirs(OUT)
    p = os.path.join(OUT, name)
    with io.open(p, 'w', encoding='utf-8') as f:
        f.write(u(json.dumps(data, ensure_ascii=False, separators=(',', ':'))))
        f.write(u'\n')
    print('%s: %d muc' % (p, len(data)))


def main():
    heroes = collect(os.path.join(CONF, 'heroes.xml'), 'heroes', 'htid', 'htid')
    items = collect(os.path.join(CONF, 'itemconfig.xml'), 'item', 'id', 'id')
    if not heroes or not items:
        sys.stderr.write('catalog rong: kiem tra %s\n' % CONF)
        return 1
    write('heroes.json', heroes)
    write('items.json', items)
    return 0


if __name__ == '__main__':
    sys.exit(main())
