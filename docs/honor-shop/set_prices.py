"""Set tiered prices in the client's honor_shop.xml (Thương thành uy tín). The old server owner priced all 153 entries
at 1 honour point; the user chose prices by tier (2026-12-07).

Usage: python set_prices.py <honor_shop.xml in> <honor_shop.xml out>
Only consumeHonour (and getNum for four bulk packs) of the listed ids change; every other byte stays the same.
Then pack it into xmls.txt with docs/activities-events/xmls_replace.py and rebuild the server btstore with
build_honourshop.php, so client and server keep the same prices.

Tiers:
  consumables, materials        10-300
  regular gear, fashion         1,000-5,000
  Nhat Phuong set, q6 weapons   10,000-30,000
  rare partners, jewelry sets   50,000-100,000
Items that exist in the original Chinese table keep its price (2100011: 3000, 120013: 60, 70209: 10000, fish: 1).
"""
import re
import sys

PRICE = {}


def tier(ids, price):
    for i in ids:
        assert i not in PRICE, i
        PRICE[i] = price


tier([1], 3000)                       # Truyền thuyết Hắc Ám (original CN price)
tier([2], 300)                        # 1000 Thủy tinh trang sức
tier(range(3, 9), 20)                 # Lam Mộc (q2 material)
tier(range(9, 15), 50)                # Răng Thú (q3)
tier([15, 16], 1000)                  # Túi trang sức Lưu Ly (q4)
tier([17, 18], 2000)                  # Túi trang sức Tượng (q5)
tier(range(19, 25), 150)              # Chuông Thú (q5)
tier([25, 26], 5000)                  # Túi trang sức Hoa Văn (q6)
tier(range(27, 33), 150)              # Thủy Ngọc (q5)
tier([33], 3000)                      # Túi chọn đạo cụ
tier([34, 35], 5000)                  # Túi trang sức Dấu Ấn (q6)
tier(range(36, 42), 250)              # Hạt Nhân Long (q6)
tier(range(42, 48), 150)              # Điêu Văn (q5)
tier([48], 5000)                      # Túi trang sức Đào Bản 6 sao
tier(range(49, 55), 300)              # Tinh Văn (q7)
tier([55], 20000)                     # Túi trang sức San Hô 7 sao
tier(range(56, 68), 300)              # Nguyệt Thạch, Huyễn Tinh (q7)
tier([68], 20000)                     # Túi lựa chọn bộ trang sức Ngự Thần Mộc 7 sao
tier(range(69, 75), 10000)            # Nhật Phượng (q7)
tier(range(75, 82), 20000)            # q6 gear 20101-20107, incl. 77 Ma trượng tinh linh lột xác
tier([82], 300)                       # Sao tím chế đồ 100
tier([83], 60)                        # Thủy tinh thời trang (original CN price per piece)
tier([84], 10000)                     # Mỳ nước vàng (original CN price)
tier([85], 3000)                      # 1 tỉ Beri
tier(range(86, 101), 3000)            # fashion q6
tier([101, 103], 5000)                # Thời trang thánh y cung hoàng đạo (q7)
tier([102, 104, 105, 106, 107], 3000) # fashion q6
tier([108], 5000)                     # 400035 Tết năm Khỉ fashion (q7)
tier([109], 300)                      # 5000 đá nguyên tố
tier([110], 300)                      # 宝石经验 (gem exp)
tier([111, 112], 200)                 # 高级经验晶钻, 属性宝钻
tier([113, 114], 300)                 # 霸气值, 10000000 fruit exp
tier([115], 300)                      # Túi K.cương cổ đại
tier([116, 117], 1)                   # Cá mập, Cá vòi voi (original CN price)
tier([118, 119], 300)                 # Túi quà random tím cao cấp, 100 Nhân tố ác quỷ
tier([120, 121, 122, 123], 50000)     # devil fruits q7
tier([124, 125], 80000)               # Trái băng chướng (q8), 震震果实
tier(range(126, 144), 50000)          # Caesar / Heavenly Yaksha / Shiki jewelry sets, per piece
tier(range(144, 151), 80000)          # 星灵 gear +500 (q8)
tier(range(151, 154), 100000)         # partners Kid, Moria, Whitebeard (q8)

# Bulk packs: one exchange gave 99999 / 999 / 99 of them for 1 point. Sell one at a time (canBatch stays 1).
GETNUM = {83: 1, 109: 1, 118: 1, 119: 1}

assert sorted(PRICE) == list(range(1, 154)), sorted(set(range(1, 154)) - set(PRICE))

src, dst = sys.argv[1], sys.argv[2]
xml = open(src, "rb").read().decode("utf-8")
seen = set()


def fix(m):
    tag = m.group(0)
    i = int(re.search(r'\bid="(\d+)"', tag).group(1))
    seen.add(i)
    tag, n = re.subn(r'\bconsumeHonour="\d+"', 'consumeHonour="%d"' % PRICE[i], tag)
    assert n == 1, i
    if i in GETNUM:
        tag, n = re.subn(r'\bgetNum="\d+"', 'getNum="%d"' % GETNUM[i], tag)
        assert n == 1, i
    return tag


xml = re.sub(r'<honor_shop [^>]*/>', fix, xml)
assert seen == set(PRICE), "client ids changed"
open(dst, "wb").write(xml.encode("utf-8"))
print("priced", len(seen), "entries")
