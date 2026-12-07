"""Cho phép 1 người đánh phụ bản tổ đội, phía client: sửa copy_team.xml trong assets/T9NuoYa/assets/xmls/xmls.txt.

- minPlayerNum="1" cho mọi <copy_team>. TeamModule TeamMediator.onStart() so số thành viên với minPlayerNum và hiện
  tip "teamModule.33" thay vì gửi team.start; khung "Số tổ đội" hiện "min～max". TeamMopupMediator lấy max các
  minPlayerNum của đội quân hoạt động (numLimitType=0).
- maxWin (chỉ để hiển thị "Thắng l.tiếp") nâng lên bằng số tiểu đội quái (armyIdGroup) nếu đang nhỏ hơn, theo đúng
  quy tắc của solo_group_army.php bên server, để số hiển thị khớp với btstore GROUP_ARMY.max_win_times.

Chỉ entry copy_team.xml của zip được ghi lại, mọi entry khác chép nguyên từng byte. Ghi ra file tạm rồi os.replace.
Dùng: python solo_copy_team_xml.py <xmls.txt vào> <xmls.txt ra>
"""
import os
import re
import struct
import sys
import zipfile
import zlib

sys.stdout.reconfigure(encoding="utf-8")

src, dst = sys.argv[1], sys.argv[2]
ENTRY = "copy_team.xml"

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
assert raw.count(b"PK\x05\x06") == 1


def set_attr(tag, key, val):
    tag, n = re.subn(r'\b%s="[^"]*"' % key, '%s="%s"' % (key, val), tag, count=1)
    assert n == 1, key
    return tag


def edit(xml_bytes):
    xml = xml_bytes.decode("utf-8")
    n_min = n_win = 0

    def fix(m):
        nonlocal n_min, n_win
        tag = m.group(0)
        get = lambda k: re.search(r'\b%s="([^"]*)"' % k, tag).group(1)
        if get("minPlayerNum") != "1":
            tag = set_attr(tag, "minPlayerNum", "1")
            n_min += 1
        squads = len([x for x in get("armyIdGroup").split(",") if x.strip()])
        win = get("maxWin")
        if max(1, int(win or 0)) < squads:
            tag = set_attr(tag, "maxWin", str(squads))
            n_win += 1
        return tag

    xml2 = re.sub(r"<copy_team [^>]*/>", fix, xml)
    print(ENTRY + ": minPlayerNum đổi", n_min, "/ maxWin đổi", n_win)
    return xml2.encode("utf-8")


cd = b""
out = bytearray()
done = False
for i in infos:
    h = raw[i.header_offset:i.header_offset + 30]
    sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, el = struct.unpack("<IHHHHHIIIHH", h)
    assert sig == 0x04034b50
    name = raw[i.header_offset + 30:i.header_offset + 30 + nl_]
    extra = raw[i.header_offset + 30 + nl_:i.header_offset + 30 + nl_ + el]
    data = raw[i.header_offset + 30 + nl_ + el:i.header_offset + 30 + nl_ + el + csz]
    if i.filename == ENTRY:
        assert meth == 8
        xml = edit(zf.read(i))
        c = zlib.compressobj(9, zlib.DEFLATED, -15)
        data = c.compress(xml) + c.flush()
        crc = zlib.crc32(xml) & 0xffffffff
        csz = len(data)
        usz = len(xml)
        done = True
    newoff = len(out)
    out += struct.pack("<IHHHHHIIIHH", sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, len(extra)) + name + extra + data
    cd += struct.pack("<IHHHHHHIIIHHHHHII", 0x02014b50, i.create_version | (i.create_system << 8), ver, flag, meth, mt, md,
                      crc, csz, usz, nl_, len(i.extra), len(i.comment), 0, i.internal_attr, i.external_attr,
                      newoff) + name + i.extra + i.comment
assert done
cdoff = len(out)
out += cd
out += struct.pack("<IHHHHIIH", 0x06054b50, 0, 0, len(infos), len(infos), len(cd), cdoff, len(zf.comment)) + zf.comment

# Kiểm tra: zip đọc lại được, CRC đúng, mọi entry khác giữ nguyên nội dung.
tmp = dst + ".tmp"
open(tmp, "wb").write(out)
with zipfile.ZipFile(tmp) as z2:
    assert z2.testzip() is None
    for i in infos:
        if i.filename != ENTRY:
            assert z2.read(i.filename) == zf.read(i), i.filename
zf.close()
os.replace(tmp, dst)
print("đã ghi", dst)
