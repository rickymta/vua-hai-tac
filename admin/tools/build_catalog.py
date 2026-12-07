# -*- coding: utf-8 -*-
# Sinh admin/data/items.json và heroes.json từ XML của trang admin cũ.
# Python 2.7, chỉ dùng thư viện chuẩn. Đường dẫn ra tính theo vị trí script.
import os
import sys
import json
import collections
import io
import subprocess
import time
import xml.etree.ElementTree as ET

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), 'data')
CONF = os.environ.get('VHT_CATALOG_SRC', '/home/pirate/www/_admincp_v4/config')
PHP = os.environ.get('VHT_PHP', '/home/pirate/programs/php/bin/php')
PHP_INI = os.environ.get('VHT_PHP_INI', '/home/pirate/programs/php/lib/php.ini')

RESOURCE_KEYS = ('use_gold', 'use_belly', 'use_energy', 'use_execution', 'use_domineer',
                 'use_star_stone', 'use_sea_soul', 'use_element')
TYPE_CAT = {7: 'normal', 19: 'normal', 1: 'equip', 17: 'jewelry', 6: 'fruit', 16: 'dress', 22: 'hero_dress', 18: 'mount',
            2: 'gem', 10: 'boat', 20: 'element', 3: 'card', 13: 'fragment', 14: 'goodwill',
            15: 'fish', 4: 'gift', 5: 'randgift', 21: 'spirit', 12: 'normal', 8: 'mission'}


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


def load_btstore():
    here = os.path.join(HERE, 'dump_btstore.php')
    cmd = [PHP]
    if os.path.isfile(PHP_INI):
        cmd += ['-c', PHP_INI]
    out = None
    for attempt in range(3):  # PHP CLI thỉnh thoảng thoát 254 không có đầu ra
        try:
            out = subprocess.check_output(cmd + [here])
            break
        except subprocess.CalledProcessError:
            if attempt == 2:
                raise
            time.sleep(1)
    return json.loads(out.decode('utf-8'), object_pairs_hook=collections.OrderedDict)


def classify(info, pets):
    """Trả (cat, None) hoặc (None, None) nếu loại bỏ."""
    t = info['t']
    use = info['u']
    if t == 11:
        tid = use.get('use_pet_template_id')
        if tid is None or tid not in pets:
            return None
        return 'pet_egg' if info['e'] == 1 else ('copet_egg' if info['e'] == 0 else None)
    if t == 9:
        for k in use:  # json_decode giữ thứ tự khoá của use_info
            if k == 'use_title':
                return 'title'
            if k == 'use_decoration':
                return 'decoration'
            if k in RESOURCE_KEYS:
                return 'resource'
        return 'direct'
    return TYPE_CAT.get(t)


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
    bt = load_btstore()
    pets = set(int(x) for x in bt['pet'])
    valid = {'ride': set(int(x) for x in bt['ride']), 'decoration': set(int(x) for x in bt['deco']),
             'title': set(int(x) for x in bt['title']), 'pet': pets, 'copet': pets}
    out_items = []
    grants = {'ride': {}, 'decoration': {}, 'pet': {}, 'copet': {}, 'title': {}}
    for r in items:  # items đã sắp theo id tăng dần
        info = bt['items'].get(str(r['id']))
        if info is None:
            continue
        cat = classify(info, pets)
        if cat is None:
            continue
        out_items.append({'id': r['id'], 'name': r['name'], 'cat': cat})
        use = info['u']
        gtype, key = {'mount': ('ride', 'use_mount_template_id'), 'decoration': ('decoration', 'use_decoration'),
                      'pet_egg': ('pet', 'use_pet_template_id'), 'copet_egg': ('copet', 'use_pet_template_id'),
                      'title': ('title', 'use_title')}.get(cat, (None, None))
        if gtype is not None and use.get(key) in valid[gtype]:
            grants[gtype].setdefault(use[key], {'id': use[key], 'name': r['name'], 'item': r['id']})
    out_grants = {}
    for g in grants:
        out_grants[g] = [grants[g][k] for k in sorted(grants[g])]
    write('heroes.json', heroes)
    write('items.json', out_items)
    write('grants.json', out_grants)
    for g in sorted(out_grants):
        print('grants %s: %d' % (g, len(out_grants[g])))
    return 0


if __name__ == '__main__':
    sys.exit(main())
