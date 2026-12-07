"""Sinh lịch "Quà đăng nhập" (signDay) theo tháng cho client và server.

Dùng:
    python docs/daily-sign/gen_signday.py <xmls.txt nguồn> <xmls.txt đích> <signDay.csv đích>

- Đọc signDay.xml trong xmls.txt nguồn, giữ 21 sự kiện cũ (id 1..21) nhưng sửa
  SignStopTime cho khỏi chồng lên nhau (sự kiện sau bắt đầu thì sự kiện trước kết thúc).
- Thêm sự kiện theo tháng dương lịch từ 12/2026 đến 12/2099: bắt đầu ngày 1 lúc 04:00,
  kết thúc ngày 1 tháng sau lúc 03:59:59 (khớp mốc đổi ngày 4 giờ sáng của server).
- Ghi xmls.txt đích: chỉ thay mục signDay.xml, các mục khác giữ nguyên từng byte.
- Ghi signDay.csv theo định dạng của rpcfw/module/reward/script/readSignDay.php
  để sinh btstore REWARD_SIGNDAY cho server.
"""
import re
import struct
import sys
import zipfile
import zlib
from datetime import datetime, timedelta

FIRST_MONTH = (2026, 12)
LAST_MONTH = (2099, 12)
SUPPLY_TIMES = 31          # số lần bổ sung tối đa trong một tháng
FILL_GOLD = 50             # vàng mỗi lần bổ sung (server cũng trừ đúng 50)
THRESHOLDS = (5, 10, 15, 20, 25)
PRIZE_SETS = ((796, 797, 798, 799, 800), (791, 792, 793, 794, 795))

ATTR_RE = re.compile(
    r'<signDay id="(\d+)" SignStartTime="(\d{14})" SignStopTime="(\d{14})" '
    r'SupplyTimes="(\d+)" Signgold="([^"]*)" SignMenuPrize="([^"]*)"/>')


def fmt(dt):
    return dt.strftime('%Y%m%d%H%M%S')


def build(old_xml):
    old = [list(m.groups()) for m in ATTR_RE.finditer(old_xml)]
    assert len(old) == 21 and [int(e[0]) for e in old] == list(range(1, 22)), old
    first_start = datetime(FIRST_MONTH[0], FIRST_MONTH[1], 1, 4, 0, 0)

    events = []
    for i, e in enumerate(old):
        nxt = old[i + 1][1] if i + 1 < len(old) else fmt(first_start)
        stop = datetime.strptime(nxt, '%Y%m%d%H%M%S') - timedelta(seconds=1)
        events.append([e[0], e[1], fmt(stop), e[3], e[4], e[5]])

    gold = ','.join('%d|%d' % (n, FILL_GOLD) for n in range(1, SUPPLY_TIMES + 1))
    y, m = FIRST_MONTH
    idx = len(old)
    while (y, m) <= LAST_MONTH:
        idx += 1
        ny, nm = (y + 1, 1) if m == 12 else (y, m + 1)
        start = datetime(y, m, 1, 4, 0, 0)
        stop = datetime(ny, nm, 1, 4, 0, 0) - timedelta(seconds=1)
        prizes = PRIZE_SETS[idx % 2]
        prize = ','.join('%d|%d' % (t, p) for t, p in zip(THRESHOLDS, prizes))
        events.append([str(idx), fmt(start), fmt(stop), str(SUPPLY_TIMES), gold, prize])
        y, m = ny, nm

    lines = ['<root>']
    for e in events:
        lines.append('  <signDay id="%s" SignStartTime="%s" SignStopTime="%s" SupplyTimes="%s" '
                     'Signgold="%s" SignMenuPrize="%s"/>' % tuple(e))
    lines.append('</root>')
    return '\n'.join(lines) + '\n', events


def csv_text(events):
    def human(s):
        return '%s-%s-%s %s:%s:%s' % (s[0:4], s[4:6], s[6:8], s[8:10], s[10:12], s[12:14])
    out = ['id,SignStartTime,SignStopTime,SupplyTimes,Signgold,SignMenuPrize']
    for e in events:
        out.append('%s,%s,%s,%s,"%s","%s"' % (e[0], human(e[1]), human(e[2]), e[3], e[4], e[5]))
    return '\n'.join(out) + '\n'


def repack(src, dst, name, new_bytes):
    raw = open(src, 'rb').read()
    zf = zipfile.ZipFile(src)
    infos = zf.infolist()
    assert all(not (i.flag_bits & 8) for i in infos), 'data descriptor present'
    assert raw.count(b'PK\x05\x06') == 1
    cd = b''
    out = bytearray()
    hit = 0
    for i in infos:
        h = raw[i.header_offset:i.header_offset + 30]
        sig, ver, flag, meth, mt, md, crc, csz, usz, nl, el = struct.unpack('<IHHHHHIIIHH', h)
        assert sig == 0x04034b50
        fname = raw[i.header_offset + 30:i.header_offset + 30 + nl]
        extra = raw[i.header_offset + 30 + nl:i.header_offset + 30 + nl + el]
        data = raw[i.header_offset + 30 + nl + el:i.header_offset + 30 + nl + el + csz]
        if i.filename == name:
            assert meth == 8
            c = zlib.compressobj(9, zlib.DEFLATED, -15)
            data = c.compress(new_bytes) + c.flush()
            crc = zlib.crc32(new_bytes) & 0xffffffff
            csz = len(data)
            usz = len(new_bytes)
            hit += 1
        newoff = len(out)
        out += struct.pack('<IHHHHHIIIHH', sig, ver, flag, meth, mt, md, crc, csz, usz, nl, len(extra)) + fname + extra + data
        cd += struct.pack('<IHHHHHHIIIHHHHHII', 0x02014b50, i.create_version | (i.create_system << 8), ver, flag, meth, mt, md,
                          crc, csz, usz, nl, len(i.extra), len(i.comment), 0, i.internal_attr, i.external_attr, newoff) + fname + i.extra + i.comment
    assert hit == 1, hit
    cdoff = len(out)
    out += cd
    out += struct.pack('<IHHHHIIH', 0x06054b50, 0, 0, len(infos), len(infos), len(cd), cdoff, len(zf.comment)) + zf.comment
    open(dst, 'wb').write(out)


def main():
    src, dst, csv_path = sys.argv[1:4]
    old_xml = zipfile.ZipFile(src).read('signDay.xml').decode('utf-8')
    new_xml, events = build(old_xml)
    repack(src, dst, 'signDay.xml', new_xml.encode('utf-8'))
    open(csv_path, 'w', newline='\n').write(csv_text(events))
    # kiểm tra lại: đọc được, các mục khác không đổi
    a, b = zipfile.ZipFile(src), zipfile.ZipFile(dst)
    assert b.testzip() is None
    for i in a.infolist():
        if i.filename != 'signDay.xml':
            assert a.read(i) == b.read(i.filename), i.filename
    assert b.read('signDay.xml').decode() == new_xml
    print('events:', len(events), 'last:', events[-1][:3])


if __name__ == '__main__':
    main()
