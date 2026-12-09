"""Client side of add_pet_evolution.php: add the evolution chains of pets 200000-200008 to xmls.txt (a zip).

What it rewrites, and nothing else (every other byte of every zip entry is kept):
  pet.xml         base pet 2000kk: maxId = last stage. After it, one <pet> per stage 2100..-2108..: a copy of
                  the base with id, petUpID (= its own id, as in the original chains), maxId and
                  base_comprehend (base + und_add of that stage) changed.
  pet_growup.xml  one row per stage (id = the stage's petUpID): upNeedValue, upNeedLv, upedPetID (next stage,
                  empty for the last one, as 108260 in the original data) and grow_allExp.

The plan JSON (written by add_pet_evolution.php) holds the ids and the stage table, so client and server
match. Old copies of the stage elements are removed before inserting, so this can be re-run.

Usage: py -3 -I add_pet_evolution_client.py <plan.json> <xmls.txt in> <xmls.txt out>
"""
import json
import re
import struct
import sys
import zipfile
import zlib


def edit_pet(xml, plan, log):
    for p in plan['pets']:
        ids = p['ids']
        base, last = ids[0], ids[-1]
        for i in ids[1:]:
            xml, n = re.subn(r'\n[ \t]*<pet id="%d"[^>]*/>' % i, '', xml)
        found = list(re.finditer(r'<pet id="%d"[^>]*/>' % base, xml))
        assert len(found) == 1, 'pet %d matched %d times' % (base, len(found))
        m = found[0]
        el = m.group(0)
        el = re.sub(r'maxId="\d*"', 'maxId="%d"' % last, el)
        assert ('petUpID="%d"' % base) in el, el[:200]
        bc = int(re.search(r'base_comprehend="(\d+)"', el).group(1))
        line_start = xml.rfind('\n', 0, m.start()) + 1
        indent = xml[line_start:m.start()]
        clones = []
        for s, i in enumerate(ids):
            if s == 0:
                continue
            c = el.replace('<pet id="%d"' % base, '<pet id="%d"' % i, 1)
            c = c.replace('petUpID="%d"' % base, 'petUpID="%d"' % i, 1)
            c = re.sub(r'base_comprehend="\d+"', 'base_comprehend="%d"' % (bc + plan['stages'][s]['und_add']), c)
            clones.append(indent + c)
        xml = xml[:m.start()] + el + '\n' + '\n'.join(clones) + xml[m.end():]
        log.append('pet.xml: %d maxId=%d, +%d stages' % (base, last, len(clones)))
    return xml


def edit_growup(xml, plan, log):
    rows = []
    for p in plan['pets']:
        ids = p['ids']
        for i in ids:
            xml = re.sub(r'\n[ \t]*<pet_growup id="%d"[^>]*/>' % i, '', xml)
        for s, i in enumerate(ids):
            st = plan['stages'][s]
            nxt = str(ids[s + 1]) if s + 1 < len(ids) else ''
            rows.append('  <pet_growup id="%d" upNeedValue="%d" upNeedLv="%d" upedPetID="%s" grow_allExp="%d"/>'
                        % (i, st['need_exp'], st['need_lv'], nxt, st['total_before']))
    end = xml.rfind('</root>')
    assert end > 0
    head = xml[:end].rstrip('\r\n \t')
    nl = '\r\n' if '\r\n' in xml[:2000] else '\n'
    xml = head + nl + nl.join(rows) + nl + xml[end:]
    log.append('pet_growup.xml: %d rows' % len(rows))
    return xml


def main():
    plan = json.load(open(sys.argv[1], encoding='utf-8'))
    sys.stdout.reconfigure(encoding='utf-8')
    log = rewrite_zip(sys.argv[2], sys.argv[3], {'pet.xml': lambda x, log: edit_pet(x, plan, log),
                                                 'pet_growup.xml': lambda x, log: edit_growup(x, plan, log)})
    print('\n'.join(log))


def rewrite_zip(src, dst, edits):
    """Write src to dst with edits[name](text, log) applied; other entries keep their bytes. Returns the log."""
    raw = open(src, 'rb').read()
    zf = zipfile.ZipFile(src)
    infos = zf.infolist()
    assert all(not (i.flag_bits & 8) for i in infos), 'data descriptor present'
    assert raw.count(b'PK\x05\x06') == 1
    log = []
    cd = b''
    out = bytearray()
    for i in infos:
        h = raw[i.header_offset:i.header_offset + 30]
        sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, el = struct.unpack('<IHHHHHIIIHH', h)
        assert sig == 0x04034b50
        nm = raw[i.header_offset + 30:i.header_offset + 30 + nl_]
        extra = raw[i.header_offset + 30 + nl_:i.header_offset + 30 + nl_ + el]
        data = raw[i.header_offset + 30 + nl_ + el:i.header_offset + 30 + nl_ + el + csz]
        if i.filename in edits:
            assert meth == 8
            before = zf.read(i)
            xml = edits[i.filename](before.decode('utf-8'), log).encode('utf-8')
            if xml != before:
                c = zlib.compressobj(9, zlib.DEFLATED, -15)
                data = c.compress(xml) + c.flush()
                crc = zlib.crc32(xml) & 0xffffffff
                csz, usz = len(data), len(xml)
        newoff = len(out)
        out += struct.pack('<IHHHHHIIIHH', sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, len(extra)) + nm + extra + data
        cd += struct.pack('<IHHHHHHIIIHHHHHII', 0x02014b50, i.create_version | (i.create_system << 8), ver, flag, meth, mt, md,
                          crc, csz, usz, nl_, len(i.extra), len(i.comment), 0, i.internal_attr, i.external_attr,
                          newoff) + nm + i.extra + i.comment
    cdoff = len(out)
    out += cd
    out += struct.pack('<IHHHHIIH', 0x06054b50, 0, 0, len(infos), len(infos), len(cd), cdoff, len(zf.comment)) + zf.comment
    open(dst, 'wb').write(out)
    return log


if __name__ == '__main__':
    main()
