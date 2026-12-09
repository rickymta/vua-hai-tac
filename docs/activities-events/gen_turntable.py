"""Sinh conf/Turntable.cfg.php của rpcfw từ XML client (xmls.txt): turntable.xml, turntable_reward.xml, vip.xml.

Máy chủ phải quay đúng các ô mà client vẽ, nên bảng được lấy thẳng từ XML client:
- dòng cuối của turntable.xml (dòng client đang dùng, id 75: 20160301100000 -> 20990308100000);
- các mục của turntable_reward.xml mà dòng đó tham chiếu;
- vip.xml: turntableTimes "lần làm mới vàng|lần quay vàng" mỗi ngày theo VIP.

Usage: python gen_turntable.py <xmls.txt> <rpcfw/conf dir>
"""
import sys
import zipfile
import xml.etree.ElementTree as ET

src, out = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(src)


def rows(name, tag):
    root = ET.fromstring(z.read(name).decode("utf-8"))
    return [e.attrib for e in root.iter(tag)]


def i(v):
    v = (v or "").strip()
    return int(v) if v else 0


def ids(s):
    return [int(x) for x in (s or "").split(",") if x.strip()]


def pairs(s):
    """'a|b,c|d' -> [(a, b), (c, d)]"""
    ret = []
    for p in (s or "").split(","):
        if p.strip():
            a = p.split("|")
            ret.append((int(a[0]), int(a[1]) if len(a) > 1 else 0))
    return ret


def arr(lst):
    return "array(" + ", ".join(str(x) for x in lst) + ")"


def kv(lst):
    return "array(" + ", ".join("%d => %d" % (a, b) for a, b in lst) + ")"


row = rows("turntable.xml", "turntable")[-1]
rewards = {r["id"]: r for r in rows("turntable_reward.xml", "turntable_reward")}
vip = rows("vip.xml", "vip")

mats = {}
for k in range(1, 11):
    v = ids(row.get("Material_%d" % k))
    if v:
        mats[k] = v
used = set(ids(row["SuperiorGoods"]) + ids(row["NormalGoods"]))
for v in mats.values():
    used.update(v)

L = ["<?php", "/**", " * Thế Giới Tầm Bảo / Quay thưởng vui vẻ (turntable).",
     " * SINH TỰ ĐỘNG bởi docs/activities-events/gen_turntable.py từ turntable.xml, turntable_reward.xml, vip.xml",
     " * (xmls.txt). Đừng sửa tay. Dòng XML nguồn: id %s." % row["id"], " */", "class TurntableConf", "{"]
L.append("\t/** id dòng turntable.xml, lịch mặc định (YmdHis), cấp cần. */")
L.append("\tconst ROW_ID = %d;" % i(row["id"]))
L.append("\tconst START = '%s';" % row["starttime"])
L.append("\tconst END = '%s';" % row["endtime"])
L.append("\tconst NEED_LEVEL = %d;" % i(row["needlevel"]))
fr = [i(x) for x in row["FreeTime"].split("|")]
rc = [i(x) for x in row["RefreshCost"].split("|")]
ro = [i(x) for x in row["RollCost"].split("|")]
L.append("\t/** FreeTime = 'làm mới miễn phí|quay miễn phí' mỗi ngày. */")
L.append("\tconst FREE_REFRESH = %d;" % fr[0])
L.append("\tconst FREE_ROLL = %d;" % fr[1])
L.append("\t/** Giá vàng: [0] vòng cao cấp, [1] vòng thường. */")
L.append("\tpublic static $REFRESH_COST = %s;" % arr(rc))
L.append("\tpublic static $ROLL_COST = %s;" % arr(ro))
L.append("\t/** PriorWheelPrize: số món quý trên vòng cao cấp => trọng số. */")
L.append("\tpublic static $PRIOR_NUM = %s;" % kv(pairs(row["PriorWheelPrize"])))
L.append("\t/** PriorWheelProperty: mẫu số của GetitemProperty món quý (món quý trúng với xác suất w / mẫu số). */")
L.append("\tconst PRIOR_BASE = %d;" % i(row["PriorWheelProperty"]))
L.append("\tpublic static $SUPERIOR = %s;" % arr(ids(row["SuperiorGoods"])))
L.append("\tpublic static $NORMAL = %s;" % arr(ids(row["NormalGoods"])))
L.append("\t/** MinorWheelPrize: bộ nguyên liệu => trọng số; MinorWheelNum: bộ => số ô lấy từ bộ đó. */")
L.append("\tpublic static $MINOR_SET = %s;" % kv(pairs(row["MinorWheelPrize"])))
L.append("\tpublic static $MINOR_NUM = %s;" % kv(pairs(row["MinorWheelNum"])))
L.append("\tpublic static $MATERIAL = array(")
for k, v in mats.items():
    L.append("\t\t%d => %s," % (k, arr(v)))
L.append("\t);")
L.append("\t/** Hũ Beri (vòng cao cấp của bản mới): bellyRatio, bountyBase, bountyRaioBase, bountyInit, bountyMax. */")
L.append("\tconst BELLY_RATIO = %d;" % i(row.get("bellyRatio")))
L.append("\tconst POND_ADD_PRIOR = %d;" % i(row.get("bountyBase")))
L.append("\tconst POND_ADD_MINOR = %d;" % i(row.get("bountyRaioBase")))
L.append("\tconst POND_INIT = %d;" % i(row.get("bountyInit")))
L.append("\tconst POND_MAX = %d;" % i(row.get("bountyMax")))
L.append("\tconst SHIP_FREE = %d;" % i(row.get("shipFreeTimes")))
L.append("\t/** id thưởng => array(item, num, refresh: trọng số lên vòng, get: trọng số trúng). */")
L.append("\tpublic static $REWARDS = array(")
for rid in sorted(used):
    r = rewards[str(rid)]
    a = r["itemid"].split("|")
    L.append("\t\t%d => array('item' => %d, 'num' => %d, 'refresh' => %d, 'get' => %d)," % (
        rid, i(a[0]), i(a[1]) if len(a) > 1 else 1, i(r["RefreshProperty"]), i(r["GetitemProperty"])))
L.append("\t);")
L.append("\t/** VIP => array(lần làm mới vàng, lần quay vàng) mỗi ngày (vip.xml turntableTimes). */")
L.append("\tpublic static $VIP_TIMES = array(")
for n, v in enumerate(vip):
    t = (v.get("turntableTimes") or "0|0").split("|")
    L.append("\t\t%d => array(%d, %d)," % (i(v.get("level", str(n))), i(t[0]), i(t[1])))
L.append("\t);")
L.append("}")
L.append("/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */")
L.append("")
open(out + "/Turntable.cfg.php", "w", encoding="utf-8", newline="\n").write("\n".join(L))
print("row", row["id"], "rewards", len(used), "vip", len(vip))
