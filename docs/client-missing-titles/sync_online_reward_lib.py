"""Make the client's online_reward_lib.xml (inside assets/T9NuoYa/assets/xmls/xmls.txt) show the rewards the
server really gives (rpcfw/data/btstore/REWARD_ONLINE_LIB).

Why: 70 of the 336 client rows had drifted from the server. The top-up reward panel (charity) listed hero
cards 70636/70640/70642 that exist in neither the server's ITEMS nor the client's heroes.xml; hovering them
crashed IconInfoMC.showDirectUseItem (Error #1009). Other rows showed amounts the server never pays.

For each client row that differs, type_N/value_N are taken from the server. Item ids the client's
itemconfig.xml does not know are left out (the client throws on unknown item templates), and so are
ids missing from the server's ITEMS (CharityLogic skips them, the player never gets them). prizeInfo_N is kept
when that slot did not change, else rebuilt from the item name for type 5/20 (the only types whose tooltip
uses it) or left empty. Rows that exist only on the server are not added: nothing in the client asks for them.

Usage: python sync_online_reward_lib.py <rol.json> <items.json> <xmls.txt in> <xmls.txt out>
rol.json: {"<id>": [{"type": "9", "value": "..."}, ...], ...} dumped from btstore REWARD_ONLINE_LIB.
items.json: [<id>, ...], the keys of btstore ITEMS.
Only the online_reward_lib.xml entry of the zip is rewritten; every other entry is copied byte for byte.
"""
import json
import re
import struct
import sys
import zipfile
import zlib
from xml.sax.saxutils import escape

rol_json, items_json, src, dst = sys.argv[1:5]
server = json.load(open(rol_json, encoding="utf-8"))
server_items = set(json.load(open(items_json, encoding="utf-8")))
ENTRY = "online_reward_lib.xml"
SLOTS = 7

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
assert raw.count(b"PK\x05\x06") == 1

itemconfig = zf.read("itemconfig.xml").decode("utf-8")
names = {}
for m in re.finditer(r'<item [^>]*>', itemconfig):
    a = dict(re.findall(r'(\w+)="([^"]*)"', m.group(0)))
    if "id" in a:
        names[int(a["id"])] = a.get("name", "")


def known(part):
    iid = int(part.split("|")[0])
    return iid in names and iid in server_items


def clean(typ, value):
    """Server slot -> client slot, or None to drop it."""
    if typ == "9":
        parts = [p for p in value.split(",") if p and known(p)]
        return ",".join(parts) if parts else None
    if typ in ("5", "20") and not known(value):
        return None
    return value


def edit(xml_bytes):
    xml = xml_bytes.decode("utf-8")
    changed = []
    dropped = set()

    def fix(m):
        tag = m.group(0)
        a = dict(re.findall(r'(\w+)="([^"]*)"', tag))
        rid = a["id"]
        if rid not in server:
            return tag
        old = [(a.get("type_%d" % k, ""), a.get("value_%d" % k, "")) for k in range(1, SLOTS + 1)]
        new = []
        for e in server[rid]:
            v = clean(e["type"], e["value"])
            if e["type"] == "9":
                dropped.update(p.split("|")[0] for p in e["value"].split(",") if p and not known(p))
            if v is not None:
                new.append((e["type"], v))
        new += [("", "")] * (SLOTS - len(new))
        assert len(new) == SLOTS, rid
        if new == old:
            return tag
        changed.append(int(rid))
        for k in range(1, SLOTS + 1):
            t, v = new[k - 1]
            info = a.get("prizeInfo_%d" % k, "")
            if (t, v) != old[k - 1]:
                info = ""
                if t == "5":
                    info = names.get(int(v), "")
                elif t == "20":
                    iid, _, n = v.partition("|")
                    info = "%s x%s" % (names.get(int(iid), ""), n or "1")
            for key, val in (("type_%d" % k, t), ("value_%d" % k, v), ("prizeInfo_%d" % k, info)):
                val = escape(val, {'"': "&quot;"})
                tag, n = re.subn(r'\b%s="[^"]*"' % key, '%s="%s"' % (key, val.replace("\\", "\\\\")), tag, count=1)
                assert n == 1, (rid, key)
        return tag

    xml = re.sub(r'<online_reward_lib [^>]*>', fix, xml)
    print(ENTRY + ": synced", len(changed), "rows:", sorted(changed))
    print("server items left out (unknown to the client or not in ITEMS):", sorted(dropped, key=int))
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
