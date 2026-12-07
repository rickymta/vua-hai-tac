"""Align the client's training-mode table with the server (see README.md in this folder).

The client's ship-room templates come from roomconfig.xml (XmlManager.room), not from train_room.xml. Its train
room still gives mode 8 ("Kuja") an exp rate of 50000, while the server's btstore TRAIN_ROOM.train_lv_ratio[7] is
2099999999 (and so is the unused train_room.xml). A hero trained in mode 8 comes back from the server with
train_mode = 2099999999 / 10000; TrainRoom.getTrainModelByTrainRate finds no match, returns 0, and
getTrainModelNameByModel(0) throws #1010 inside HeroTrainingPosition.setData, so the "Huấn luyện partner" window
stops drawing at the first mode-8 hero.

This sets the 8th value of <expRate_pergrade> in roomconfig.xml to the server's value, read from the TRAIN_ROOM
btstore line passed on the command line (default 2099999999).

Usage: python sync_roomconfig_train_rate.py <xmls.txt in> <xmls.txt out> [rate]
Only the roomconfig.xml entry of the zip is rewritten; every other entry is copied byte for byte.
"""
import re
import struct
import sys
import zipfile
import zlib

src, dst = sys.argv[1], sys.argv[2]
RATE = int(sys.argv[3]) if len(sys.argv) > 3 else 2099999999
ENTRY = "roomconfig.xml"

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
assert raw.count(b"PK\x05\x06") == 1


def edit(xml_bytes):
    xml = xml_bytes.decode("utf-8")
    found = re.findall(r"<expRate_pergrade>([^<]*)</expRate_pergrade>", xml)
    assert len(found) == 1, found
    vals = found[0].split(",")
    assert len(vals) == 8, vals
    old = vals[7]
    vals[7] = str(RATE)
    xml = xml.replace("<expRate_pergrade>%s</expRate_pergrade>" % found[0],
                      "<expRate_pergrade>%s</expRate_pergrade>" % ",".join(vals), 1)
    print(ENTRY + ": expRate_pergrade mode 8", old, "->", RATE)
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
open(dst, "wb").write(out)
