"""Sinh conf/ScratchCard.cfg.php và conf/Lottery.cfg.php từ XML client (xmls.txt).

Usage: python gen_scratch.py <xmls.txt> <thư mục conf của rpcfw>

- ScratchCard ("H.tặc cào trúng thưởng"): Scratch.xml (mỗi dòng một đợt), Scratch_reward.xml.
- Lottery ("Cào trúng thưởng"): guaguale.xml (mỗi dòng một đợt), guaguale_shop.xml (đổi điểm phúc lợi).
Xem docs/activities-events/b3-scratch.md.
"""
import sys
import zipfile
import xml.etree.ElementTree as ET

src, out = sys.argv[1], sys.argv[2]
z = zipfile.ZipFile(src)


def rows(name):
    return list(ET.fromstring(z.read(name).decode("utf-8")))


def php(v, ind=1):
    t = "\t"
    if isinstance(v, bool):
        return "true" if v else "false"
    if isinstance(v, int):
        return str(v)
    if isinstance(v, str):
        return "'" + v.replace("\\", "\\\\").replace("'", "\\'") + "'"
    if isinstance(v, list):
        if all(not isinstance(x, (list, dict)) for x in v):
            return "array(" + ", ".join(php(x) for x in v) + ")"
        return "array(\n" + "".join(t * (ind + 1) + php(x, ind + 1) + ",\n" for x in v) + t * ind + ")"
    if isinstance(v, dict):
        if all(not isinstance(x, (list, dict)) for x in v.values()) or all(
                isinstance(x, list) and all(not isinstance(y, (list, dict)) for y in x) for x in v.values()):
            if len(v) <= 6:
                return "array(" + ", ".join(php(k) + " => " + php(x) for k, x in v.items()) + ")"
        return "array(\n" + "".join(t * (ind + 1) + php(k) + " => " + php(x, ind + 1) + ",\n"
                                    for k, x in v.items()) + t * ind + ")"
    raise TypeError(v)


def triples(s):
    """'id|num|weight,...' -> [[id, num, weight], ...]"""
    return [[int(x) for x in p.split("|")] for p in s.split(",") if p.strip()]


def write(path, head, cls, body):
    with open(path, "w", encoding="utf-8", newline="\n") as f:
        f.write("<?php\n/**\n * " + head + "\n * SINH TỰ ĐỘNG bởi docs/activities-events/gen_scratch.py từ XML client (xmls.txt). "
                "Đừng sửa tay.\n */\n\nclass " + cls + "\n{\n" + body + "}\n/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */\n")


# ---------------- ScratchCard ----------------
rounds = []
for r in rows("Scratch.xml"):
    a = r.attrib
    rounds.append({
        "id": int(a["id"]), "open": a["opentime"], "end": a["endtime"],
        "refresh": [x for x in a["refresh_time"].split("|") if x],
        "item": int(a["item_id"]),
        "cost": [[int(x) for x in g.split("|")] for g in a["item_num"].split(",")],
        "types": [[int(x) for x in g.split("|")] for g in a["reward"].split(",")],
        "max": int(a["ScratchMaxCard"]), "gold": int(a["costGold"]), "level": int(a["levelLimit"]),
    })
rewards = {}
for r in rows("Scratch_reward.xml"):
    a = r.attrib
    it, num = [int(x) for x in a["rewardid"].split("|")]
    rewards[int(a["id"])] = {"type": int(a["type"]), "item": it, "num": num,
                             "refresh": int(a["refresh_weight"]), "drop": int(a["drop_weight"])}
body = ("\t/**\n\t * Các đợt (Scratch.xml). open/end: mốc của dòng XML; refresh: giờ làm mới bảng thưởng (His);\n"
        "\t * item: thẻ cào; cost[nhóm]: số thẻ cho lần cào thứ 1..5 của nhóm; types[nhóm][ô]: loại thưởng (type);\n"
        "\t * max: số lần cào tối đa mỗi ngày; gold: số vàng thay 1 thẻ; level: cấp tối thiểu.\n\t */\n"
        "\tpublic static $ROUNDS = " + php(rounds) + ";\n\n"
        "\t/** id => type, item, num, refresh (trọng số khi làm mới), drop (trọng số khi cào) (Scratch_reward.xml). */\n"
        "\tpublic static $REWARDS = " + php(rewards) + ";\n")
write(out + "/ScratchCard.cfg.php", "H.tặc cào trúng thưởng (scratchcard).", "ScratchCardConf", body)

# ---------------- Lottery ----------------
lrounds = []
for r in rows("guaguale.xml"):
    a = r.attrib
    mn, mx = [int(x) for x in a["num_min_max"].split("|")]
    lrounds.append({
        "id": int(a["id"]), "open": a["opentime"], "end": a["endtime"],
        "card_cost": int(a["card_cost"]), "gold_point": int(a["gold_point"]),
        "free_card": int(a["free_card"]), "max_card": int(a["max_card"]),
        "min": mn, "max": mx, "level": int(a["levelLimit"]),
        "prize": triples(a["prize"]), "show": triples(a["item_show"]),
    })
shop = {}
for r in rows("guaguale_shop.xml"):
    a = r.attrib
    shop[int(a["id"])] = {"item": int(a["itemTempId"]), "num": int(a["getNum"]), "point": int(a["consumeHonour"]),
                          "level": int(a["neeLevel"]), "limit": int(a["limitTime"])}
body = ("\t/**\n\t * Các đợt (guaguale.xml). card_cost: vàng mỗi lần đổi thẻ; gold_point: điểm phúc lợi mỗi vàng;\n"
        "\t * free_card: lượt đổi thẻ miễn phí mỗi ngày; max_card: lượt đổi bằng vàng tối đa mỗi ngày;\n"
        "\t * min/max: khoảng số; prize: [vật phẩm, số, trọng số] (vật phẩm 0 = không trúng);\n"
        "\t * show: [vật phẩm, số, trọng số] hiện ở ô thưởng khi không trúng.\n\t */\n"
        "\tpublic static $ROUNDS = " + php(lrounds) + ";\n\n"
        "\t/** Đổi điểm phúc lợi (guaguale_shop.xml): id => item, num, point (điểm mỗi lần), level, limit (0 = không giới hạn). */\n"
        "\tpublic static $SHOP = " + php(shop) + ";\n")
write(out + "/Lottery.cfg.php", "Cào trúng thưởng (lottery).", "LotteryConf", body)
print("ok", len(rounds), len(rewards), len(lrounds), len(shop))
