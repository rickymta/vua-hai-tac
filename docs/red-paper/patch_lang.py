#!/usr/bin/env python3
"""Việt hoá các khoá còn chữ Trung của cửa sổ Lì xì ngày lễ (RedPaperModule) trong gói ngôn ngữ Main.swf.

Đọc lớp zh_CN$Globalization_properties (xuất bằng FFDec từ assets/T9NuoYa/Main.swf), thay giá trị
các khoá dưới đây, ghi ra ruffle/patches/zh_CN$Globalization_properties.as để build_main.sh biên dịch lại.

    python docs/red-paper/patch_lang.py <lớp_xuất_từ_ffdec.as> ruffle/patches/zh_CN$Globalization_properties.as
"""
import re
import sys

VI = {
    "redPaper.1": "Lì xì ngày lễ",
    "redPaper.2": "Đã nhận <font size=\\'18\\'>{0}</font> vàng",
    "redPaper.3": "VIP{0} có thể bỏ qua trận đấu!",
    "redPaper.4": "Không có bạn bè nào đang online!",
    "redPaper.5": "Thời gian HĐ: ",
    "redPaper.6": "※Chọn số bao lì xì và tổng số vàng",
    "redPaper.7": "LX may mắn",
    "redPaper.8": "LX thường",
    "redPaper.9": "Bấm nút để đổi sang lì xì thường",
    "redPaper.10": "Lời chúc:",
    "redPaper.11": "Kênh Thế giới",
    "redPaper.12": "Kênh Công hội",
    "redPaper.13": "Tự chọn",
    "redPaper.14": "LX của tôi",
    "redPaper.15": "Chọn người nhận:",
    "redPaper.16": "Tiến độ nạp:",
    "redPaper.17": "Hãy phát lì xì trong thời gian sự kiện!",
    "redPaper.18": "Chưa có hạn mức, hãy nạp thẻ trước!",
    "redPaper.19": "Hãy nhập số lượng lớn hơn 0!",
    "redPaper.20": "Hạn mức không đủ, hãy nhập lại!",
    "redPaper.21": "Hãy gia nhập Công hội trước, hoặc chọn kênh khác để gửi!",
    "redPaper.22": "Số vàng phải lớn hơn số bao lì xì!",
    "redPaper.23": "Hạn mức: ",
    "redPaper.24": "Phát tài phát lộc, vạn sự như ý",
    "redPaper.25": "Bấm nút để đổi sang lì xì may mắn",
    "redPaper.26": "※Chọn số bao lì xì và số vàng mỗi bao",
    "redPaper.27": "Bấm nút để đổi sang lì xì thường",
    "redPaper.28": "※Chọn số bao lì xì và tổng số vàng",
    "redPaper.29": "Đã nhận",
    "redPaper.30": "Đã phát",
    "redPaper.31": "Gửi lại",
    "redPaper.32": "Hãy nhận lì xì trong thời gian sự kiện!",
    "redPaper.33": "Chưa có lì xì nào!",
    "redPaper.34": "※Bấm Gửi lại để phát lại các bao lì xì chưa ai nhận, không tốn thêm vàng",
    "redPaper.35": "Tổng vàng đã nhận:",
    "redPaper.36": "Tổng vàng đã phát:",
    "redPaper.37": "Lì xì này đã được nhận hết!",
    "redPaper.38": "Phát lì xì thành công!",
    "redPaper.39": "Đã chọn đủ số bạn tối đa, hãy phát lì xì trước!",
    "redPaper.40": "Gửi",
    "redPaper.41": "Rất tiếc, bạn đến muộn, lì xì đã bị các hải tặc khác nhận hết!",
    "redPaper.42": "Bạn đã nhận lì xì này rồi!",
    "redPaper.43": "Đã nhận vàng",
    "redPaper.44": "<u>Hướng dẫn</u>",
    "redchat.1": "Đại gia phát lì xì, mau vào nhận nào! 【Nhận ngay】",
    "redchat.2": "Đã nhận {0}/{1} bao, tổng {2}/{3} vàng.",
    # Tooltip nút Xì dách (pukeModuleBtn) trên thanh hoạt động.
    "peakednessModule.70": "Xì dách",
}


def main(src, dst):
    sys.stdout.reconfigure(encoding="utf-8")
    text = open(src, encoding="utf-8").read()
    done = set()

    def repl(m):
        key = m.group(2)
        if key in VI:
            done.add(key)
            return '%s"%s":"%s"%s' % (m.group(1), key, VI[key], m.group(4))
        return m.group(0)

    out = re.sub(r'^(\s*)"([^"]+)":"((?:[^"\\]|\\.)*)"(,?)$', repl, text, flags=re.M)
    missing = sorted(set(VI) - done)
    if missing:
        raise SystemExit("không tìm thấy khoá: %s" % missing)
    with open(dst, "w", encoding="utf-8", newline="\r\n") as f:
        f.write(out)
    print("đã thay %d khoá -> %s" % (len(done), dst))


if __name__ == "__main__":
    main(sys.argv[1], sys.argv[2])
