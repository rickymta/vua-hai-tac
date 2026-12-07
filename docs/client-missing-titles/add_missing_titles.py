"""Add to the client's title.xml (inside assets/T9NuoYa/assets/xmls/xmls.txt, a zip) every title the
server's btstore TITLE defines but the client lacks.

Why: TitleListData.parseProtoData() (client) looks up every title the player owns; for an unknown id
TitleManager.getTitleNameByID() returns null and the handler dies with Error #1009. Everything the
client builds after it on login (HUD, bottom buttons, copy panel data) is then left empty.
The server has 418 titles, the client 386 (34 missing: 261, 278-310).

Usage: python add_missing_titles.py <titles.json> <xmls.txt in> <xmls.txt out>
titles.json: {"<id>": {"t": <btstore TITLE row>, ...}, ...} dumped from rpcfw/data/btstore/TITLE.
Only the title.xml entry of the zip is rewritten; every other entry is copied byte for byte.
"""
import json
import re
import struct
import sys
import zipfile
import zlib

titles_json, src, dst = sys.argv[1], sys.argv[2], sys.argv[3]
server = {int(k): v["t"] for k, v in json.load(open(titles_json, encoding="utf-8")).items()}

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
assert raw.count(b"PK\x05\x06") == 1


def edit(xml_bytes):
    xml = xml_bytes.decode("utf-8")
    have = {int(x) for x in re.findall(r'titleID="(\d+)"', xml)}
    missing = sorted(set(server) - have)
    nl = "\r\n" if "\r\n" in xml else "\n"
    lines = []
    for tid in missing:
        t = server[tid]
        props = "|".join(str(x) for x in t.get("ids") or [])
        vals = "|".join(str(x) for x in t.get("attrs") or [])
        lines.append(
            '  <title titleID="%d" titleName="Danh hiệu %d" titleDes="Danh hiệu chưa có mô tả." '
            'titelUrl="%s" titleTime="" type="%s" color="" properties="%s" values="%s" '
            'properties_unweaponed="" values_unweaponed="" unget_desc="Chưa có mô tả." '
            'unget_type="%s" priority_level="1" item_id=""/>'
            % (tid, tid, t.get("path") or "", t.get("type") or 5, props, vals, t.get("msg") or 0))
    assert xml.count("</root>") == 1
    xml = xml.replace("</root>", nl.join(lines) + nl + "</root>")
    print("title.xml: added", len(missing), "titles:", missing)
    return xml.encode("utf-8")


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
    if i.filename == "title.xml":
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
open(dst, "wb").write(out)
