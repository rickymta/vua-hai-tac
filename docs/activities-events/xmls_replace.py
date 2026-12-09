"""Thay một số file XML bên trong xmls.txt (zip) của client, giữ nguyên từng byte nén của các file khác
(bản gốc nén tốt hơn zlib của Python, nén lại toàn bộ sẽ làm file to thêm ~1 MB).

Usage: python xmls_replace.py <xmls.txt in> <xmls.txt out> name.xml=path/to/new.xml [...]
"""
import struct
import sys
import zipfile
import zlib

src, dst = sys.argv[1], sys.argv[2]
repl = {}
for a in sys.argv[3:]:
    name, path = a.split("=", 1)
    repl[name] = open(path, "rb").read()

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
names = [i.filename for i in infos]
for n in repl:
    assert n in names, "no entry " + n

out = bytearray()
central = bytearray()
for i in infos:
    off = i.header_offset
    sig, ver, flag, meth, mt, md, crc, csz, usz, nlen, elen = struct.unpack("<IHHHHHIIIHH", raw[off:off + 30])
    assert sig == 0x04034b50
    name = raw[off + 30:off + 30 + nlen]
    extra = raw[off + 30 + nlen:off + 30 + nlen + elen]
    data = raw[off + 30 + nlen + elen:off + 30 + nlen + elen + csz]
    if i.filename in repl:
        body = repl[i.filename]
        co = zlib.compressobj(9, zlib.DEFLATED, -15)
        data = co.compress(body) + co.flush()
        meth, crc, csz, usz = 8, zlib.crc32(body) & 0xffffffff, len(data), len(body)
    new_off = len(out)
    out += struct.pack("<IHHHHHIIIHH", 0x04034b50, ver, flag, meth, mt, md, crc, csz, usz, nlen, elen) + name + extra + data
    central += struct.pack("<IHHHHHHIIIHHHHHII", 0x02014b50, i.create_version, ver, flag, meth, mt, md, crc, csz, usz,
                           nlen, 0, 0, 0, 0, i.external_attr, new_off) + name
cd_off = len(out)
out += central
out += struct.pack("<IHHHHIIH", 0x06054b50, 0, 0, len(infos), len(infos), len(central), cd_off, 0)
open(dst, "wb").write(bytes(out))
chk = zipfile.ZipFile(dst)
for n in names:
    assert chk.read(n) == (repl[n] if n in repl else zf.read(n)), n
print("replaced:", ", ".join(sorted(repl)))
