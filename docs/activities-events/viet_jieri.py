"""Việt hoá jierihuodong.xml (Hoạt động ngày lễ): mô tả 'discribe' (tiếng Trung, mã hoá URL, client
đọc bằng decodeURIComponent) và dòng thời gian 'timeinfo' (đang ghi 1/4/2018 - 25/9/2099, khác với
startTime/endTime thật 24/9/2022 04:00 - 10/12/2099 04:00).

Usage: python viet_jieri.py <jierihuodong.xml in> <out>
"""
import re
import sys
import urllib.parse

src, dst = sys.argv[1], sys.argv[2]
s = open(src, encoding="utf-8").read()
desc = "\n".join([
    "1、Ra khơi nhận Beri +20%",
    "2、Chiến đấu PB nhận C.tích +20%",
    "3、Huấn luyện, tăng tốc Đ.đội nhận K.nghiệm +20%",
    "4、Nhà bếp sản xuất nhận Beri +20%",
])
enc = urllib.parse.quote(desc, safe="")
s, n1 = re.subn(r'discribe="[^"]*"', 'discribe="%s"' % enc, s)
s, n2 = re.subn(r'timeinfo="[^"]*"', 'timeinfo="24/9/2022 04：00--10/12/2099 04：00"', s)
assert n1 == 1 and n2 == 1, (n1, n2)
open(dst, "w", encoding="utf-8", newline="").write(s)
print("ok")
