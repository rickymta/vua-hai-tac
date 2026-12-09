# -*- coding: utf-8 -*-
# Sinh admin/data/items.json, heroes.json, grants.json và meta.json.
#
# Tên lấy từ dữ liệu client mà người chơi thấy: các XML trong xmls.txt (file zip) của client Flash
# (itemconfig.xml, heroes.xml, pet.xml, mountsRiding.xml, HorseDecorationItem.xml, title.xml).
# btstore của máy chủ chỉ dùng để biết id nào hợp lệ và nhóm vật phẩm. Mục máy chủ có mà client không có
# thì vẫn giữ, lấy tên từ XML của trang admin cũ (_admincp_v4) hoặc tên của vật phẩm cấp nó, và đánh dấu
# "nc": 1 (không có ở client).
#
# Python 2.7 (trong container) và Python 3, chỉ dùng thư viện chuẩn. Đường dẫn ra tính theo vị trí script.
#   python build_catalog.py             sinh lại luôn
#   python build_catalog.py --if-stale  chỉ sinh lại khi nguồn đổi (Catalog.php gọi nền khi thấy nguồn đổi)
import os
import re
import sys
import json
import collections
import hashlib
import io
import subprocess
import time
import zipfile

try:
    import fcntl
except ImportError:  # Windows: chạy thử cục bộ, không khoá
    fcntl = None

try:
    unichr
except NameError:
    unichr = chr

HERE = os.path.dirname(os.path.abspath(__file__))
OUT = os.path.join(os.path.dirname(HERE), 'data')
CLIENT = os.environ.get('VHT_CLIENT_XMLS', '/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt')
CONF = os.environ.get('VHT_CATALOG_SRC', '/home/pirate/www/_admincp_v4/config')
BTSTORE = os.environ.get('VHT_BTSTORE', '/home/pirate/rpcfw/data/btstore')
PHP = os.environ.get('VHT_PHP', '/home/pirate/programs/php/bin/php')
PHP_INI = os.environ.get('VHT_PHP_INI', '/home/pirate/programs/php/lib/php.ini')
# Tăng khi đổi định dạng đầu ra: --if-stale sinh lại cả khi nguồn không đổi.
VERSION = 2
BTSTORE_DEPS = ('ITEMS', 'CREATURES', 'PET', 'MOUNTS_RIDING', 'HORSE_DECORATION_ITEM', 'TITLE')

RESOURCE_KEYS = ('use_gold', 'use_belly', 'use_energy', 'use_execution', 'use_domineer',
                 'use_star_stone', 'use_sea_soul', 'use_element')
TYPE_CAT = {7: 'normal', 19: 'normal', 1: 'equip', 17: 'jewelry', 6: 'fruit', 16: 'dress', 22: 'hero_dress', 18: 'mount',
            2: 'gem', 10: 'boat', 20: 'element', 3: 'card', 13: 'fragment', 14: 'goodwill',
            15: 'fish', 4: 'gift', 5: 'randgift', 21: 'spirit', 12: 'normal', 8: 'mission'}

# XML của client không phải lúc nào cũng hợp lệ (vd. itemconfig.xml có name="..."info="..." dính nhau; Flash
# vẫn đọc được), nên đọc thẻ và thuộc tính bằng regex thay vì ElementTree.
COMMENT_RE = re.compile(r'<!--.*?-->', re.S)
TAG_RE = re.compile(r'<([A-Za-z_][\w.-]*)\s([^<>]*?)/?>', re.S)
ATTR_RE = re.compile(r'([A-Za-z_][\w:.-]*)\s*=\s*"([^"]*)"')
ENT_RE = re.compile(r'&(#x[0-9a-fA-F]+|#[0-9]+|quot|amp|lt|gt|apos);')
ENTS = {'quot': u'"', 'amp': u'&', 'lt': u'<', 'gt': u'>', 'apos': u"'"}


def u(s):
    if isinstance(s, bytes):
        return s.decode('utf-8')
    return s


def unescape(s):
    def rep(m):
        e = m.group(1)
        if e.startswith('#x'):
            return unichr(int(e[2:], 16))
        if e.startswith('#'):
            return unichr(int(e[1:]))
        return ENTS[e]
    return ENT_RE.sub(rep, s)


def clean(name):
    return u' '.join(unescape(name).split()) if name is not None else u''


def read_tags(text, tag, id_attr, name_attr, extra=()):
    """{id: (tên, {thuộc tính thêm})} cho mọi thẻ <tag ...> có id số và tên khác rỗng. Trùng id: lấy thẻ đầu."""
    rows = {}
    text = COMMENT_RE.sub(u'', u(text))
    for m in TAG_RE.finditer(text):
        if m.group(1) != tag:
            continue
        a = dict(ATTR_RE.findall(m.group(2)))
        try:
            i = int(a.get(id_attr, ''))
        except ValueError:
            continue
        n = clean(a.get(name_attr))
        if n and i not in rows:
            rows[i] = (n, dict((k, clean(a.get(k))) for k in extra))
    return rows


def names(rows):
    return dict((k, v[0]) for k, v in rows.items())


def read_file(path):
    with io.open(path, 'rb') as f:
        return f.read().decode('utf-8', 'replace')


def load_client(path):
    z = zipfile.ZipFile(path)
    try:
        got = set(z.namelist())

        def entry(n):
            if n not in got:
                raise RuntimeError('xmls.txt thieu %s' % n)
            return z.read(n).decode('utf-8', 'replace')
        return {
            'items': names(read_tags(entry('itemconfig.xml'), 'item', 'id', 'name')),
            'heroes': read_tags(entry('heroes.xml'), 'heroes', 'htid', 'name', ('tname',)),
            'pet': names(read_tags(entry('pet.xml'), 'pet', 'id', 'name')),
            'ride': names(read_tags(entry('mountsRiding.xml'), 'mountsRiding', 'id', 'name')),
            'decoration': names(read_tags(entry('HorseDecorationItem.xml'), 'HorseDecorationItem', 'id', 'name')),
            'title': names(read_tags(entry('title.xml'), 'title', 'titleID', 'titleName')),
        }
    finally:
        z.close()


def load_old():
    """Tên ở XML của trang admin cũ: chỉ dùng khi client không có, và làm tên phụ để tìm."""
    out = {'items': {}, 'heroes': {}}
    for kind, fname, tag, ida in (('items', 'itemconfig.xml', 'item', 'id'), ('heroes', 'heroes.xml', 'heroes', 'htid')):
        p = os.path.join(CONF, fname)
        if os.path.isfile(p):
            out[kind] = names(read_tags(read_file(p), tag, ida, 'name'))
    return out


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
    """Nhóm của một vật phẩm btstore, hoặc None nếu loại bỏ."""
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


def entry(key, i, name, aliases, nc):
    """Một dòng danh mục: a = tên phụ để tìm (khác tên chính), nc = không có ở client."""
    r = collections.OrderedDict([(key, i), ('name', name)])
    a = []
    for x in aliases:
        x = clean(x)
        if x and x != name and x not in a:
            a.append(x)
    if a:
        r['a'] = a
    if nc:
        r['nc'] = 1
    return r


def build_items(client, old, bt, pets):
    out = []
    for sid in sorted(bt['items'], key=int):
        i = int(sid)
        info = bt['items'][sid]
        cat = classify(info, pets)
        if cat is None:
            continue
        cn = client['items'].get(i)
        on = old['items'].get(i)
        r = entry('id', i, cn or on or (u'Vật phẩm %d' % i), [on], cn is None)
        r['cat'] = cat
        out.append(r)
    return out


def build_heroes(client, old, creatures):
    """Tướng: id có trong heroes.xml của client (hoặc của trang cũ) và trong CREATURES (HeroUtil::checkHtid)."""
    out = []
    for i in sorted(set(client['heroes']) | set(old['heroes'])):
        if i not in creatures:
            continue
        c = client['heroes'].get(i)
        on = old['heroes'].get(i)
        if c is not None:
            out.append(entry('htid', i, c[0], [on, c[1].get('tname')], False))
        else:
            out.append(entry('htid', i, on, [], True))
    return out


def build_grants(client, items, bt, pets):
    """Cấp thẳng. ride/decoration/title: mọi id trong btstore. pet/copet: theo trứng (loại trứng quyết định pet chính
    hay phụ). item = vật phẩm đầu tiên cấp ra mục đó (0 nếu không có)."""
    valid = {'ride': set(int(x) for x in bt['ride']), 'decoration': set(int(x) for x in bt['deco']),
             'title': set(int(x) for x in bt['title'])}
    by_item = {'ride': {}, 'decoration': {}, 'pet': {}, 'copet': {}, 'title': {}}
    keys = {'mount': ('ride', 'use_mount_template_id'), 'decoration': ('decoration', 'use_decoration'),
            'pet_egg': ('pet', 'use_pet_template_id'), 'copet_egg': ('copet', 'use_pet_template_id'),
            'title': ('title', 'use_title')}
    for r in items:  # theo id tăng dần
        gtype, key = keys.get(r['cat'], (None, None))
        if gtype is None:
            continue
        gid = bt['items'][str(r['id'])]['u'].get(key)
        if isinstance(gid, int) and (gtype in ('pet', 'copet') and gid in pets or gid in valid.get(gtype, ())):
            by_item[gtype].setdefault(gid, r)
    out = {}
    for g in ('ride', 'decoration', 'pet', 'copet', 'title'):
        names_ = client['pet' if g in ('pet', 'copet') else g]
        ids = sorted(by_item[g]) if g in ('pet', 'copet') else sorted(valid[g])
        rows = []
        for i in ids:
            it = by_item[g].get(i)
            cn = names_.get(i)
            name = cn or (it['name'] if it else u'%s %d' % (g, i))
            r = entry('id', i, name, [it['name'] if it else None], cn is None)
            r['item'] = it['id'] if it else 0
            rows.append(r)
        out[g] = rows
    return out


def stamp(path):
    st = os.stat(path)
    return [st.st_size, int(st.st_mtime)]


def deps():
    """Các file nguồn mà Catalog.php theo dõi (đường dẫn => [kích thước, mtime])."""
    d = collections.OrderedDict()
    d[CLIENT] = stamp(CLIENT)
    for n in BTSTORE_DEPS:
        p = os.path.join(BTSTORE, n)
        if os.path.isfile(p):
            d[p] = stamp(p)
    return d


def md5(path):
    h = hashlib.md5()
    with io.open(path, 'rb') as f:
        for chunk in iter(lambda: f.read(1 << 20), b''):
            h.update(chunk)
    return h.hexdigest()


def write(name, data, quiet=False):
    if not os.path.isdir(OUT):
        os.makedirs(OUT)
    p = os.path.join(OUT, name)
    tmp = '%s.tmp%d' % (p, os.getpid())
    with io.open(tmp, 'w', encoding='utf-8') as f:
        f.write(u(json.dumps(data, ensure_ascii=False, separators=(',', ':'))))
        f.write(u'\n')
    if os.name == 'nt' and os.path.exists(p):
        os.remove(p)
    os.rename(tmp, p)  # đổi tên nguyên tử: PHP đọc song song không thấy file dở
    if not quiet and isinstance(data, list):
        print('%s: %d muc' % (p, len(data)))


def read_meta():
    try:
        with io.open(os.path.join(OUT, 'meta.json'), encoding='utf-8') as f:
            return json.load(f)
    except (IOError, OSError, ValueError):
        return None


def btstore_md5():
    h = hashlib.md5()
    for n in BTSTORE_DEPS:
        p = os.path.join(BTSTORE, n)
        if os.path.isfile(p):
            h.update(md5(p).encode('ascii'))
    return h.hexdigest()


def build(if_stale):
    client_md5 = md5(CLIENT)
    bt_md5 = btstore_md5()
    meta = read_meta()
    if if_stale and meta and meta.get('v') == VERSION and meta.get('client_md5') == client_md5 \
            and meta.get('btstore_md5') == bt_md5:
        meta['deps'] = deps()  # chỉ mtime đổi (vd. docker cp lại cùng nội dung): cập nhật dấu, không sinh lại
        write('meta.json', meta)
        print('danh muc da moi, chi cap nhat dau thoi gian')
        return 0
    client = load_client(CLIENT)
    if not client['items'] or not client['heroes']:
        sys.stderr.write('danh muc rong: kiem tra %s\n' % CLIENT)
        return 1
    old = load_old()
    bt = load_btstore()
    pets = set(int(x) for x in bt['pet'])
    items = build_items(client, old, bt, pets)
    heroes = build_heroes(client, old, set(int(x) for x in bt['creatures']))
    grants = build_grants(client, items, bt, pets)
    write('heroes.json', heroes)
    write('items.json', items)
    write('grants.json', grants)
    counts = collections.OrderedDict()
    counts['items'] = [len(items), sum(1 for r in items if r.get('nc'))]
    counts['heroes'] = [len(heroes), sum(1 for r in heroes if r.get('nc'))]
    for g in grants:
        counts[g] = [len(grants[g]), sum(1 for r in grants[g] if r.get('nc'))]
        print('grants %s: %d (khong co o client: %d)' % (g, counts[g][0], counts[g][1]))
    print('items khong co o client: %d, heroes khong co o client: %d' % (counts['items'][1], counts['heroes'][1]))
    write('meta.json', collections.OrderedDict([
        ('v', VERSION), ('built', int(time.time())), ('client', CLIENT), ('client_md5', client_md5),
        ('btstore_md5', bt_md5), ('counts', counts), ('deps', deps())]))
    print('nguon client %s md5 %s' % (CLIENT, client_md5))
    return 0


def main(argv):
    if_stale = '--if-stale' in argv
    if not os.path.isdir(OUT):
        os.makedirs(OUT)
    lock = None
    if fcntl is not None:
        lock = io.open(os.path.join(OUT, '.build.lock'), 'ab')
        try:
            fcntl.flock(lock.fileno(), fcntl.LOCK_EX | (fcntl.LOCK_NB if if_stale else 0))
        except (IOError, OSError):
            print('dang co tien trinh khac sinh danh muc, bo qua')
            return 0
    try:
        return build(if_stale)
    finally:
        if lock is not None:
            lock.close()


if __name__ == '__main__':
    sys.exit(main(sys.argv[1:]))
