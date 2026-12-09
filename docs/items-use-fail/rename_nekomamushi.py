"""Rename the pet "Cat Viper" to Nekomamushi in the client's xmls.txt (a zip).

What it rewrites, and nothing else (every other byte of every zip entry is kept):
  itemconfig.xml  item 110230 (pet egg): name and the "Sau khi Dùng nhận được ..." info
                  item 900013 (its fragment): name and info
  pet.xml         pet 200008: name

Each change is an exact old -> new string inside that one element, so the script can be re-run:
an element that already has the new text is skipped. If an element has neither the old nor the
new text (someone else edited it), the script stops without writing.

Usage: py -3 -I rename_nekomamushi.py <xmls.txt in> <xmls.txt out>
"""
import re
import struct
import sys
import zipfile
import zlib

# file -> list of (element regex, [(old, new), ...])
CHANGES = {
    'itemconfig.xml': [
        (r'<item [^>]*?id="110230"[^>]*/>', [
            ('name="Cat Viper"', 'name="Nekomamushi"'),
            ('Sau khi Dùng nhận được Cat Viper,', 'Sau khi Dùng nhận được Nekomamushi,'),
        ]),
        (r'<item [^>]*?id="900013"[^>]*/>', [
            ('name="Mảnh Mèo Viper"', 'name="Mảnh Nekomamushi"'),
            ('info="Thu thập 100 mảnh viper mèo để tổng hợp viper mèo"',
             'info="Thu thập 100 mảnh Nekomamushi để tổng hợp thú cưng Nekomamushi"'),
        ]),
    ],
    'pet.xml': [
        (r'<pet id="200008"[^>]*/>', [
            ('name="Cat Viper"', 'name="Nekomamushi"'),
        ]),
    ],
}


def edit(name, xml, log):
    for pat, pairs in CHANGES[name]:
        found = list(re.finditer(pat, xml))
        assert len(found) == 1, '%s: %s matched %d times' % (name, pat, len(found))
        m = found[0]
        el = m.group(0)
        for old, new in pairs:
            if el.count(old) == 1:
                el = el.replace(old, new)
                log.append('%s: %s -> %s' % (name, old, new))
            elif new not in el:
                sys.exit('%s: neither %r nor %r in %s' % (name, old, new, el[:200]))
        xml = xml[:m.start()] + el + xml[m.end():]
    return xml


def main():
    src, dst = sys.argv[1], sys.argv[2]
    sys.stdout.reconfigure(encoding='utf-8')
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
        if i.filename in CHANGES:
            assert meth == 8
            before = zf.read(i)
            xml = edit(i.filename, before.decode('utf-8'), log).encode('utf-8')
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
    print('\n'.join(log) if log else 'nothing to change')


if __name__ == '__main__':
    main()
