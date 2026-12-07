"""Add to the client's itemconfig.xml (inside assets/T9NuoYa/assets/xmls/xmls.txt) item templates the server gives
but the client lacks, copied from the original Chinese itemconfig with the name and info translated.

Why: the client draws an item it has no template for as an empty bag slot. The top-up rewards (charity, steps
107/108) give the Sabo and Rayleigh jewelry sets (2217109-2267209) and the Monkey-year fashion box 70767; the
player saw "Chỉnh lý túi đồ" leave 13 holes in a full bag. Their icons are already in assets/.

Usage: python add_missing_items.py <CN itemconfig.xml> <xmls.txt in> <xmls.txt out>
Only the itemconfig.xml entry of the zip is rewritten; every other entry is copied byte for byte.
"""
import re
import struct
import sys
import zipfile
import zlib
from xml.sax.saxutils import escape

cn_path, src, dst = sys.argv[1], sys.argv[2], sys.argv[3]
ENTRY = "itemconfig.xml"

VI = {
    70767: ("Thời trang [Tết năm Khỉ]",
            "Sử dụng được bộ thời trang [Tết năm Khỉ]: Kim cúc huyễn dương, Mặc lan tùng phương, Hàn mai ngạo tuyết, "
            "Hoa hồng mẫu đơn, Nhược tức như thiệt, Đào mãn xuân ý."),
    2217109: ("Giày của Sabo",
              "Giày da mềm cổ bó, thoáng khí giữ ấm, chống lửa chịu lạnh. Sabo đã mang đôi giày này đi qua sa mạc lẫn "
              "đồng băng. Vì quá vừa chân nên Sabo luôn chăm chút bảo dưỡng, mong còn mang được thêm 10 năm nữa."),
    2217209: ("Dép của Rayleigh",
              "Một món trong bộ Minh Vương, còn gọi là bộ đồ lang thang của ông già phong độ. Công việc phủ lớp bọc đáy "
              "tàu buộc Rayleigh thường xuyên lặn xuống nước, đi dép xỏ ngón cho tiện, lâu dần thành trang phục quen "
              "thuộc của ông."),
    2227109: ("Găng tay của Sabo",
              "Găng tay vuốt rồng, làm từ da của một loài rồng vô danh trên Đảo Trời, chỉ nặng một gram, đeo vào vẫn "
              "cảm nhận đồ vật như tay trần. Hỏi vì sao đeo, Sabo đáp: “Quý ông thì phải có”."),
    2227209: ("Áo sơ mi của Rayleigh",
              "Một món trong bộ Minh Vương. Chất vải rất đặc biệt, mặc hằng ngày không cần giặt; càng mặc lâu áo càng "
              "mang phong cách riêng."),
    2237109: ("Áo khoác của Sabo",
              "Áo khoác quý tộc cải tiến, Sabo đặt may thủ công riêng, thể hiện trọn vẻ quý phái và dáng hiên ngang "
              "khi chiến đấu."),
    2237209: ("Áo choàng đốm của Rayleigh",
              "Một món trong bộ Minh Vương. Áo choàng hai lớp: lớp trong lông mềm, lớp ngoài da bóng bền, chống nước, "
              "giữ ấm. Khi thua bạc phải trốn nợ, nó là chăn, giường, áo mưa và mái nhà của Rayleigh."),
    2247109: ("Khăn cổ của Sabo",
              "Khăn cổ trắng tinh dệt từ tơ ngọc trai thượng hạng. Để giữ màu trắng, mỗi ngày Sabo giặt ba lần; nghe "
              "nói anh đeo nó để tự nhắc mình “giữ lễ nghi”."),
    2247209: ("Quần của Rayleigh",
              "Một món trong bộ Minh Vương. Hoa văn do chính Rayleigh tự nhuộm, là chiếc quần ông thích nhất; vải rất "
              "mỏng, cực kỳ thoáng, mặc thoải mái như không mặc."),
    2257109: ("Vũ khí của Sabo",
              "Ống nước Đại tướng quân số 2. Số 1 từng là vũ khí của Ace, số 3 là của Luffy. Khi ra khơi Sabo mang "
              "theo cây số 2, một sợi dây gắn kết tình anh em của họ."),
    2257209: ("Kiếm Minh Vương của Rayleigh",
              "Bội kiếm của Rayleigh. Sau cái chết của Vua Hải Tặc Roger, Rayleigh từ bỏ mọi thứ của thời hải tặc, chỉ "
              "giữ lại thanh kiếm này. Nó không phải danh kiếm, nhưng giá trị còn quý hơn mọi danh kiếm trong thiên hạ."),
    2267109: ("Mũ của Sabo",
              "Chiếc mũ Sabo thích nhất, luôn đội khi dự tiệc hay làm nhiệm vụ quan trọng. Cặp kính trên mũ là chút "
              "điệu đà của Sabo."),
    2267209: ("Kính của Rayleigh",
              "Kính của Rayleigh. Thị lực ông rất tốt, đeo kính là vì đôi mắt rất nhạy cảm với ánh sáng."),
}

cn = open(cn_path, encoding="utf-8").read()

raw = open(src, "rb").read()
zf = zipfile.ZipFile(src)
infos = zf.infolist()
assert all(not (i.flag_bits & 8) for i in infos), "data descriptor present"
assert raw.count(b"PK\x05\x06") == 1


def attr(tag, key, val):
    tag, n = re.subn(r'\b%s="[^"]*"' % key, lambda m: '%s="%s"' % (key, escape(val, {'"': "&quot;"})), tag, count=1)
    assert n == 1, key
    return tag


def edit(xml_bytes):
    xml = xml_bytes.decode("utf-8")
    have = {int(x) for x in re.findall(r'<item [^>]*?\bid="(\d+)"', xml)}
    lines = []
    for iid, (name, info) in sorted(VI.items()):
        if iid in have:
            continue
        m = re.search(r'<item [^>]*?\bid="%d"[^>]*/>' % iid, cn)
        assert m, iid
        tag = attr(attr(m.group(0), "name", name), "info", info)
        lines.append("    " + tag)
    nl = "\r\n" if "\r\n" in xml else "\n"
    # Inside <items>: the client only registers <item> children of <items>; an entry after </items> is ignored,
    # and "物品X不存在或者未注册" then aborts BagsData parsing, which hides the bottom HUD bar.
    assert xml.count("</items>") == 1
    end = xml.index("</items>")
    end = xml.rindex(nl, 0, end) + len(nl)
    xml = xml[:end] + "".join(l + nl for l in lines) + xml[end:]
    print(ENTRY + ": added", len(lines), "items")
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
