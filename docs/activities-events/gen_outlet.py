"""Thương nhân hải tặc (outlet / DiscountPromotionsModule): sinh lịch + hàng cho client và server.

Bản client chỉ còn 1 mặt hàng (id 1101) trong discount_goods.xml, trong khi discount_activity.xml trỏ
tới 294 mặt hàng 61101..67706 (7 ngày x 7 mức cấp x 6 món) => cửa sổ trống. Hàng được lấy lại từ
bản gốc CN (_admincp_v4/config/toolCompareXmls/XMLS-CN/discount_goods.xml), buyTime = 86400.

Client tự chọn bộ hàng theo thời gian trong discount_activity.xml (nút đang mở có id lớn nhất) và
cho mỗi món hạn startTime + buyTime. Vì vậy sinh mỗi ngày 1 nút (10:00 -> 10:00 hôm sau), bộ hàng
xoay vòng theo 7 nút gốc; areaId = tuần chứa ngày đó (để hiện "Thời gian mở HĐ").
Máy chủ dùng cùng quy tắc (conf/Outlet.cfg.php).

Usage: python gen_outlet.py <CN discount_goods.xml> <client discount_activity.xml (gốc)> <start YYYYmmddHH> <days>
                            <out discount_activity.xml> <out discount_goods.xml> <out Outlet.cfg.php>
"""
import datetime as dt
import re
import sys
import xml.etree.ElementTree as ET

cn_goods, act_src, start, days, out_act, out_goods, out_php = sys.argv[1:8]
days = int(days)
S = dt.datetime.strptime(start, "%Y%m%d%H")

acts = [e.attrib for e in ET.fromstring(open(act_src, encoding="utf-8").read()).iter("discount_activity")]
acts.sort(key=lambda a: int(a["id"]))
assert len(acts) == 7
levels = acts[0]["level"]
sets = [a["levelGoods"] for a in acts]
for a in acts:
    assert a["level"] == levels

need = set(int(x) for s in sets for x in re.split(r"[|,]", s))
goods = {}
for e in ET.fromstring(open(cn_goods, encoding="utf-8").read()).iter("discount_goods"):
    gid = int(e.attrib["id"])
    if gid in need:
        goods[gid] = dict(e.attrib)
missing = sorted(need - set(goods))
assert not missing, missing

f = lambda d: d.strftime("%Y%m%d%H%M%S")
lines = ["<root>"]
for i in range(1, days + 1):
    st = S + dt.timedelta(days=i - 1)
    wk = (i - 1) // 7 * 7 + 1
    lines.append('  <discount_activity id="%d" startTime="%s" closeTime="%s" serverTime="%s" photo="" describe="" '
                 'goodsId="" areaId="%d,%d" level="%s" levelGoods="%s"/>'
                 % (i, f(st), f(st + dt.timedelta(days=1)), f(S), wk, min(wk + 6, days), levels, sets[(i - 1) % 7]))
lines.append("</root>")
open(out_act, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")

lines = ["<root>"]
for gid in sorted(goods):
    g = goods[gid]
    lines.append('  <discount_goods id="%d" itemId="%s" itemNum="%s" gold="%s" discount="%s" buyLimit="%s" serverLimit="0" buyTime="86400"/>'
                 % (gid, g["itemId"], g["itemNum"], g["gold"], g["discount"], g["buyLimit"]))
lines.append("</root>")
open(out_goods, "w", encoding="utf-8", newline="\n").write("\n".join(lines) + "\n")

php = ["<?php", "/**", " * Thương nhân hải tặc (outlet). SINH TỰ ĐỘNG bởi docs/activities-events/gen_outlet.py, khớp với",
       " * discount_activity.xml / discount_goods.xml của client. Đừng sửa tay.", " */", "class OutletConf", "{",
       "\t/** Ngày 1 bắt đầu lúc START; mỗi ngày (24h) dùng bộ hàng SETS[(ngày-1) % 7]. */",
       "\tconst START = '%s';" % f(S), "\tconst DAYS = %d;" % days, "",
       "\t/** Bộ hàng chọn theo cấp: cấp > LEVELS[i] (lấy i lớn nhất). */",
       "\tpublic static $LEVELS = array(%s);" % ", ".join(levels.split("|")), "",
       "\tpublic static $SETS = array("]
for s in sets:
    php.append("\t\tarray(" + ", ".join("array(" + ", ".join(g.split("|")) + ")" for g in s.split(",")) + "),")
php += ["\t);", "", "\t/** id => itemId, itemNum, gold (giá 1 lần mua), buyLimit theo VIP 0..12 */", "\tpublic static $GOODS = array("]
for gid in sorted(goods):
    g = goods[gid]
    php.append("\t\t%d => array('item' => %s, 'num' => %s, 'gold' => %s, 'limit' => array(%s))," %
               (gid, g["itemId"], g["itemNum"], g["gold"], ", ".join(g["buyLimit"].split("|"))))
php += ["\t);", "}", "/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */", ""]
open(out_php, "w", encoding="utf-8", newline="\n").write("\n".join(php))
print("activities:", days, "goods:", len(goods))
