"""Sinh conf/TaskFight.cfg.php và conf/Bounty.cfg.php của rpcfw từ XML client (xmls.txt).

Máy chủ phải dùng đúng bảng nhiệm vụ / điểm / phần thưởng mà client hiển thị, nên bảng được sinh
thẳng từ task_activity_info.xml, bounty_operation.xml, bounty_reward.xml.

Usage: python gen_conf.py <xmls.txt> <rpcfw/conf dir>
"""
import re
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


def items(s):
    """'id|num,id|num' -> PHP array(id => num, ...)"""
    parts = [p for p in (s or "").split(",") if p.strip()]
    kv = []
    for p in parts:
        a = p.split("|")
        kv.append("%d => %d" % (int(a[0]), int(a[1]) if len(a) > 1 else 1))
    return "array(" + ", ".join(kv) + ")"


HEAD = "<?php\n/**\n * %s\n * SINH TỰ ĐỘNG bởi docs/activities-events/gen_conf.py từ %s (xmls.txt). Đừng sửa tay.\n */\n"

lines = [HEAD % ("Bảng nhiệm vụ Đại tác chiến NV (taskfight).", "task_activity_info.xml"), "class TaskFightConf\n{"]
lines.append("\t/** reward: 1 Beri, 2 C.tích, 3 vàng, 4 vật phẩm. type: kiểu hành động (EnActivityMgr::*). */")
lines.append("\tpublic static $TASKS = array(")
for r in rows("task_activity_info.xml", "task_activity_info"):
    it = [x for x in (r.get("reward_item") or "").split("|") if x]
    item = "array(%d => %d)" % (int(it[0]), int(it[1]) if len(it) > 1 else 1) if it else "array()"
    lines.append("\t\t%d => array('gold_cost' => %d, 'reward' => %d, 'belly' => %d, 'experience' => %d, 'gold' => %d, 'item' => %s, 'type' => %d),"
                 % (i(r["id"]), i(r.get("gold_cost")), i(r.get("reward")), i(r.get("reward_belly")),
                    i(r.get("reward_experience")), i(r.get("reward_gold")), item, i(r.get("type"))))
lines.append("\t);\n}\n")
open(out + "/TaskFight.cfg.php", "w", encoding="utf-8", newline="\n").write("\n".join(lines))

lines = [HEAD % ("Điểm và phần thưởng Bảng Wanted Hải Tặc (bounty).", "bounty_operation.xml, bounty_reward.xml"), "class BountyConf\n{"]
lines.append("\t/** id thao tác => điểm mỗi lần, điểm tối đa mỗi ngày, số vàng của 1 lần (thao tác tiêu vàng). */")
lines.append("\tpublic static $OPERATIONS = array(")
for r in rows("bounty_operation.xml", "bounty_operation"):
    sc = (r.get("score") or "0|0").split("|")
    lines.append("\t\t%d => array('score' => %d, 'max' => %d, 'gold' => %d)," % (i(r["id"]), i(sc[0]), i(sc[1]), i(r.get("gold"))))
lines.append("\t);\n")
lines.append("\t/** Phần thưởng xếp hạng khi kỳ HĐ kết thúc. */")
lines.append("\tpublic static $RANK_REWARDS = array(")
for r in rows("bounty_reward.xml", "bounty_reward"):
    lines.append("\t\tarray('top' => %d, 'bottom' => %d, 'items' => %s)," % (i(r["rank_top"]), i(r["rank_bottom"]), items(r.get("reward"))))
lines.append("\t);\n}\n")
open(out + "/Bounty.cfg.php", "w", encoding="utf-8", newline="\n").write("\n".join(lines))
print("ok")
