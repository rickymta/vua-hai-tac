# -*- coding: utf-8 -*-
"""Viet hoa cac vat pham (ngoai trai ac quy) con chu Han trong itemconfig.xml cua xmls.txt.

Dung:  py -3 translate_items.py <xmls.txt vao> <xmls.txt ra> [--report r.tsv]

Chi sua entry itemconfig.xml; moi entry khac cua zip duoc chep nguyen byte.
Chi doi gia tri cac thuoc tinh name/info/mist_dem1..3/skillName con chu Han
(tru ky hieu 卍 trong bo "Vo ngon"). Bo qua itemClass 8 (trai ac quy, xem
docs/devil-fruit-vi/translate_fruits.py). Chay lai nhieu lan van ra cung ket qua.
"""
import re
import struct
import sys
import zipfile
import zlib

HAN = re.compile('[㐀-䶿一-卌华-鿿豈-﫿]')  # bo qua 卍 (U+534D)
KEYS = ('name', 'info', 'mist_dem1', 'mist_dem2', 'mist_dem3', 'skillName')

# ---- ten thuoc tinh (theo cach viet tat dang dung trong game) ----
ATTR = {
    '物理攻击': 'VC', '必杀攻击': 'TC', '魔法攻击': 'MC',
    '物理防御': 'VP', '必杀防御': 'TCP', '魔法防御': 'MP',
    '物攻': 'VC', '必攻': 'TC', '魔攻': 'MC', '物防': 'VP', '必防': 'TCP', '魔防': 'MP',
    '生命': 'S.mệnh', '力量': 'SM', '敏捷': 'NN', '智力': 'Trí lực',
}
ATTR_RE = '|'.join(sorted(ATTR, key=len, reverse=True))
ELEM = {'雷': 'Lôi', '水': 'Thủy', '风': 'Phong', '火': 'Hỏa'}


def attrs(s):
    """物攻+10，必攻+10 -> VC+10, TC+10"""
    s = re.sub(r'(%s)\s*\+\s*' % ATTR_RE, lambda m: ATTR[m.group(1)] + '+', s)
    return s.replace('，', ', ')


# ---- ten vat pham: theo dung chuoi tieng Trung ----
NAME = {
    # trang bi Thien Su cai tien
    '天使指环改良版': 'Nhẫn Thiên Sứ cải tiến',
    '天使神炽刃': 'Thần Sí Nhận Thiên Sứ',
    '天使法杖改良版': 'Pháp trượng Thiên Sứ cải tiến',
    '天使羽织改良版': 'PP Thiên Sứ cải tiến',
    '天使行者改良版': 'Mũ hành giả Thiên Sứ cải tiến',
    '天使斗篷改良版': 'Áo choàng Thiên Sứ cải tiến',
    '天使项链改良版': 'Dây chuyền Thiên Sứ cải tiến',
    '黑连衣裙改良版': 'Váy liền đen cải tiến',
    '红叶械姬': 'Hồng điệp giới',
    # bao thach
    '混沌心钻': 'K.cương tâm Hỗn độn',
    '睿智心钻': 'K.cương tâm Duệ trí',
    '圣歌心钻': 'K.cương tâm Thánh ca',
    '破域之钻': 'K.cương Phá vực',
    '天渡之钻': 'K.cương Thiên độ',
    '龙威之钻': 'K.cương Long uy',
    '圣盾之钻': 'K.cương Thánh thuẫn',
    '天罚之钻': 'K.cương Thiên phạt',
    '虚空之钻': 'K.cương Hư không',
    '暮光之钻': 'K.cương Mộ quang',
    '破钻': 'K.cương Phá',
    '高级经验晶钻': 'K.cương k.nghiệm cao cấp',
    '属性宝钻': 'K.cương thuộc tính',
    '宝石经验': 'K.nghiệm B.thạch',
    # vat pham dung
    '尤斯塔斯基德': 'Eustass Kid',
    '霸气值': 'Điểm Haki',
    '狂暴莫利亚': 'Moria Cuồng Bạo',
    '99999999武装色': 'Sắc màu Vũ Trang 99999999',
    '99999999见闻色': 'Sắc màu Quan Sát 99999999',
    '99999999霸王色': 'Haki bá vương 99999999',
    '99999999修罗色': 'Sắc màu Tu La 99999999',
    '10000000果实经验': '10000000 K.nghiệm trái',
    '魔化白胡子': 'Râu Trắng Ma Hóa',
    '桃笑春风': 'Đào Tiếu Xuân Phong',
    '【猴年春节】时装': 'Thời trang [Tết Năm Khỉ]',
    '海王指引': 'Chỉ dẫn Hải Vương',
    '10000声望': '10000 Danh vọng',
    '2500招募值': '2500 Điểm chiêu mộ',
    '1500招募值': '1500 Điểm chiêu mộ',
    '麒麟兽': 'Kỳ Lân Thú',
    # tui chon
    '坐骑碎片选择包（小）': 'Túi chọn mảnh thú cưỡi (nhỏ)',
    '坐骑碎片选择包（中）': 'Túi chọn mảnh thú cưỡi (vừa)',
    '坐骑碎片选择包（大）': 'Túi chọn mảnh thú cưỡi (lớn)',
    '时装选择包': 'Túi chọn thời trang',
    '超值果实选择包': 'Túi chọn trái siêu giá trị',
    '高级宠物选择包': 'Túi chọn Pet cao cấp',
    '豪华矿石选择包A': 'Túi chọn quặng hào hoa A',
    '豪华矿石选择包B': 'Túi chọn quặng hào hoa B',
    '超值坐骑包B': 'Túi thú cưỡi siêu giá trị B',
    '猴年时装选择包A': 'Túi chọn thời trang năm Khỉ A',
    '猴年超值果实选择包': 'Túi chọn trái siêu giá trị năm Khỉ',
    '猴年超值选择包（小）': 'Túi chọn siêu giá trị năm Khỉ (nhỏ)',
    '猴年超值选择包（中）': 'Túi chọn siêu giá trị năm Khỉ (vừa)',
    '猴年超值选择包（大）': 'Túi chọn siêu giá trị năm Khỉ (lớn)',
    '猴年超值选择包A': 'Túi chọn siêu giá trị năm Khỉ A',
    '130级橙色宝物选择包': 'Túi chọn bảo vật cam cấp 130',
    '新春超值选择包': 'Túi chọn siêu giá trị Tân Xuân',
    '新春矿石选择包': 'Túi chọn quặng Tân Xuân',
    '雷利合成道具选择包': 'Túi chọn đạo cụ hợp thành Rayleigh',
    '超值精灵选择包': 'Túi chọn tinh linh siêu giá trị',
    '选择坐骑包': 'Túi chọn thú cưỡi',
    # danh hieu
    '绝对防御': 'Phòng Ngự Tuyệt Đối',
    '鬼人': 'Quỷ Nhân',
    '排行榜猎手': 'Thợ Săn Bảng Xếp Hạng',
    '粉色比号': 'Ký Hiệu Hồng',
    '寻宝达人': 'Bậc Thầy Tầm Bảo',
    '格斗冠军': 'Quán Quân Cách Đấu',
    '魔犬': 'Ma Khuyển',
    '勇敢海上战士': 'Chiến Binh Biển Dũng Cảm',
    '驯兽师': 'Thuần Thú Sư',
    '欢乐圣诞': 'Giáng Sinh Vui Vẻ',
    '圣诞大乐会': 'Đại Nhạc Hội Giáng Sinh',
    '路飞船长': 'Thuyền Trưởng Luffy',
    '圣诞祈愿': 'Ước Nguyện Giáng Sinh',
    '红帽子老人': 'Ông Già Mũ Đỏ',
    '赤鬼': 'Xích Quỷ',
    '传教士': 'Nhà Truyền Giáo',
    '世界最强防御': 'Phòng Ngự Mạnh Nhất Thế Giới',
    '猛兽使': 'Sứ Giả Mãnh Thú',
    '欢喜双蛋': 'Song Lễ Hoan Hỉ',
    '旦旦快乐': 'Năm Mới Vui Vẻ',
    '1月1日君乐': 'Vui Vẻ Ngày 1/1',
    '世界主宰': 'Chúa Tể Thế Giới',
    '同花顺': 'Thùng Phá Sảnh',
    '鬼竹': 'Quỷ Trúc',
    '奇迹之人': 'Người Kỳ Tích',
    '甜美情人': 'Người Tình Ngọt Ngào',
    '金猴献瑞': 'Kim hầu hiến thụy',
    '青鬼': 'Thanh quỷ',
    '春意': 'Xuân ý',
    '金猴献桃': 'Kim hầu hiến đào',
    # ky nang cau nguyen to
    '坚韧': 'Kiên Cường',
    '复苏': 'Hồi Phục',
}

# bo Tinh Linh (星灵) — trang bi [Sang The]
STAR = {
    '星灵狙杀枪': 'Súng bắn tỉa Tinh Linh',
    '星灵指戒': 'Nhẫn Tinh Linh',
    '星灵指挥杖': 'Gậy chỉ huy Tinh Linh',
    '星灵金甲': 'Kim giáp Tinh Linh',
    '星灵刻冠': 'Khắc quan Tinh Linh',
    '星灵幕布': 'Phi phong Tinh Linh',
    '星灵之链': 'Dây chuyền Tinh Linh',
}
STAR_RE = '|'.join(sorted(STAR, key=len, reverse=True))


def star(s):
    return re.sub(STAR_RE, lambda m: STAR[m.group(0)], s)


# ---- mo ta: theo dung chuoi tieng Trung ----
INFO = {
    '[天使]每当空岛陷入危机时刻，就会有一名勇士戴着这枚戒指出现。':
        '[Thiên Sứ] Mỗi khi Skypiea rơi vào nguy hiểm đều có một người dũng sĩ đeo chiếc nhẫn này xuất hiện.',
    '[天使]天使之锤很好诠释了正义含义，那就是力量和胜利。':
        '[Thiên Sứ] Búa Thiên Sứ thể hiện trọn ý nghĩa của chính nghĩa: sức mạnh và chiến thắng.',
    '[天使]空岛居民使用法杖，被青海人视作珍宝。':
        '[Thiên Sứ] Pháp trượng được người trên Skypiea sử dụng, bị người của Thanh Hải cho là vật báu.',
    '[天使]据得到它人说，这件衣服是从天空掉下来，无论是材料还是制作工艺都是个迷。':
        '[Thiên Sứ] Theo người đã từng có được nó nói, bộ quần áo này từ trên trời rơi xuống, chất liệu lẫn cách chế tác đều là bí ẩn.',
    '[天使]据说这是空岛上居民用来往返于白海与青海之间便携交通工具，被青海人视作珍宝。':
        '[Thiên Sứ] Nghe nói đây là công cụ giao thông mà cư dân Skypiea dùng để đi lại giữa Bạch Hải và Thanh Hải, bị người Thanh Hải cho là vật quý.',
    '[天使]据称得到他人说，这件斗篷是从天空掉下来，而那个地方，有人称之为空岛。':
        '[Thiên Sứ] Theo người đã từng có được nó nói, chiếc áo choàng này từ trên trời rơi xuống, còn nơi đó, có người nói là Skypiea.',
    '[天使]这条天使项链工艺来自于巨人族，代表着对力量无上崇拜。':
        '[Thiên Sứ] Công nghệ làm sợi dây chuyền này đến từ tộc người khổng lồ, đại diện cho sự sùng bái đối với sức mạnh vô thượng.',
    '黑连衣裙改良版，妮可罗宾魅惑两件套之一。集齐黑连衣裙和黑长靴，你就可以得到一个黑妮可罗宾。':
        'Váy liền đen cải tiến, một trong 2 bộ mê hoặc của Robin. Gom đủ Váy liền đen và Ủng dài đen sẽ có được 1 Robin đen.',
    '【机械革命】系列，圣诞特别呈献。荆棘之森，钢铁之心血姬魔女，魔魅歌声回响禁忌之地。（设计者：昆仑nlool5）':
        '[Cách Mạng Cơ Giới] Quà Giáng Sinh đặc biệt. Rừng gai, trái tim thép, ma nữ huyết cơ, tiếng hát mê hoặc vang vọng chốn cấm địa. (Thiết kế: Côn Lôn nlool5)',
    '使用后获得99999999宝石经验，可以将一个8星宝石从1级升级到50级以上。':
        'Dùng được 99999999 k.nghiệm B.thạch, có thể nâng 1 B.thạch 8 sao từ cấp 1 lên trên cấp 50.',
    '可为其他宝石提供巨大能量，融合后获得99999999经验':
        'Có thể cấp sức mạnh cực lớn cho các B.thạch khác, sau khi dung hợp nhận được 99999999 k.nghiệm',
    '每升一级增加雷水火1000属性':
        'Tăng 1 cấp sẽ tăng 1000 thuộc tính Lôi, Thủy, Hỏa',
    '出身南海海贼，两年前“超新星”中赏金最高。果实能力者，能吸引铁制物品，也能进行反射。是一名个性十分残暴海贼。':
        'Hải tặc xuất thân từ Nam Hải, có tiền truy nã cao nhất trong nhóm “Siêu Tân Tinh” 2 năm trước. Người có năng lực trái ác quỷ, hút được đồ bằng sắt và đẩy ngược lại. Là hải tặc vô cùng tàn bạo.',
    '使用后获得9999999霸气值。': 'Dùng được 9999999 điểm Haki.',
    '吸收了1000个影子获得巨大力量莫利亚，几乎已经丧失了本身意志，处于自取灭亡状态。(血量低于一定值时会进入狂暴状态)':
        'Moria hấp thụ 1000 cái bóng để có sức mạnh khổng lồ, gần như mất hết ý chí, đang trong trạng thái tự hủy diệt. (Khi máu thấp hơn một mức nhất định sẽ vào trạng thái cuồng bạo)',
    '使用后获得99999999武装色霸气值。': 'Dùng được 99999999 điểm màu sắc vũ trang.',
    '使用后获得99999999见闻色霸气值。': 'Dùng được 99999999 điểm màu sắc quan sát.',
    '使用后获得99999999霸王色霸气值。': 'Dùng được 99999999 Haki bá vương.',
    '使用后获得99999999修罗色': 'Dùng được 99999999 điểm màu sắc Tu La.',
    '满满果实经验。使用后获得10000000果实经验，可用于果实升级。':
        'Đầy ắp k.nghiệm trái. Dùng được 10000000 k.nghiệm trái, dùng để nâng cấp trái ác quỷ.',
    '世界最強，最接近海賊王男人，曾和哥爾·D·羅傑戰鬥過，亦是最接近OnePiece男人。在海軍眼裡被視之為“海之王者”。視手下為兒子，手下稱之為老爹，有個小嗜好就是喜歡喝各地名酒。':
        'Người đàn ông mạnh nhất thế giới, tiến gần nhất đến Vua Hải Tặc, từng chiến đấu với Gold D. Roger, cũng là người gần One Piece nhất. Thủy Đội gọi ông là “Vua của biển cả”. Coi thuộc hạ như con, thuộc hạ gọi ông là bố. Có thú vui uống rượu ngon khắp nơi.',
    '桃笑春风，意满宅园。临春绿意，福泽绵绵。':
        'Đào cười gió xuân, vườn nhà đầy ý. Xuân về xanh tươi, phúc lộc dồi dào.',
    '使用后获得【猴年春节】系列时装（桃笑春风）':
        'Dùng được thời trang [Tết Năm Khỉ] (Đào Tiếu Xuân Phong)',
    '[创世]装备之一，青龙': '1 phần trong trang bị [Sáng Thế], Thanh Long',
    '集齐80个海王指引可以合成伙伴白星（120级可招募）':
        'Thu thập đủ 80 Chỉ dẫn Hải Vương có thể hợp thành Đ.đội Shirahoshi (cấp 120 có thể chiêu mộ)',
    '使用后获得10000声望': 'Dùng được 10000 Danh vọng',
    '使用后获得2500伙伴招募值。可用于在恶魔商店兑换伙伴或其他材料。':
        'Dùng được 2500 điểm chiêu mộ Đ.đội. Có thể dùng đổi Đ.đội hoặc Nguyên liệu trong Shop Ác Ma.',
    '使用后获得1500伙伴招募值。可用于在恶魔商店兑换伙伴或其他材料。':
        'Dùng được 1500 điểm chiêu mộ Đ.đội. Có thể dùng đổi Đ.đội hoặc Nguyên liệu trong Shop Ác Ma.',
    '使用后可从【万圣节】最终幻想系列时装（【万圣节】塞拉,【万圣节】克劳德,【万圣节】泰达,【万圣节】雷霆,【万圣节】斯考尔,【万圣节】尤娜） 、暗夜礼服(哥特时代,玄色风暴,荣光华服,乌衣秀色,雾色之歌,丝缎流光)、新年礼服(魔幻时空,重羽貂裘,光耀华服,锦绣玫香,火焰荣装,明舒春色)、七武海时装(仁侠鲸鲨,锐之鹰眼,暗蝠之翼,红心罗纹,沙丘毒鳄,芳甜九蛇)、夏日清凉时装(时光印记,海风Liệt nhật,蓝调乐章,激热舞步,盛夏狂潮,虹霓新雨)中选择获得1件':
        'Dùng để chọn 1 trong: thời trang [Halloween] Final Fantasy ([Halloween] Serah,[Halloween] Cloud,[Halloween] Tidus,[Halloween] Lightning,[Halloween] Squall,[Halloween] Yuna), lễ phục bóng đêm (Thời kì Gothic,Phong bạo đỏ,Vinh Quang Phục,Ô Y Sắc,Vụ Sắc Ca,Satin Lưu Quang), lễ phục năm mới (Ma Ảo Không,Trọng Vũ Cừu,Quang Ảo Phục,Cẩm Mai Hương,Hỏa Diệm Trang,Minh Thư Sắc), thời trang thất vũ hải (Nhân Hiệp Sa,Duệ Ưng Nhãn,Ám Bức Dực,Hồng Tâm Văn,Sa Độc Ngạc,Phương Điềm Sà), thời trang mát mẻ (Thời Quang Ấn,Hải Phong Liệt Nhật,Lam Nhạc Chương,Kích Nhiệt Bộ,Thịnh Cuồng Triều,Hồng Tân Vũ)',
    '超值果实选择包，使用后可以从自由果实、模拟果实、雄鹰果实、复仇果实中选择获得一种':
        'Túi chọn trái siêu giá trị, dùng có thể chọn 1 trong: Trái Tự Do, Trái Mô Phỏng, Trái Chim Ưng, Trái Phục Thù',
    '高级宠物选择包，使用后可以定向从梅加洛、桃桃中选择一件。':
        'Túi chọn Pet cao cấp, dùng có thể chọn 1 trong: Megalo, Momo.',
    '豪华矿石选择包A，使用后可定向选择100铁矿、100银矿或100金矿。':
        'Túi chọn quặng hào hoa A, dùng có thể chọn 100 Quặng sắt, 100 Quặng bạc hoặc 100 Quặng vàng.',
    '豪华矿石选择包B，使用后可定向选择160铁矿、160银矿或160金矿。':
        'Túi chọn quặng hào hoa B, dùng có thể chọn 160 Quặng sắt, 160 Quặng bạc hoặc 160 Quặng vàng.',
    '豪华矿石选择包，使用后可定向选择215铁矿、215银矿或215金矿。':
        'Túi chọn quặng hào hoa, dùng có thể chọn 215 Quặng sắt, 215 Quặng bạc hoặc 215 Quặng vàng.',
    '超值坐骑包B，使用后可以定向从卡鲁鸭、闪电鸭、机械鸭、钢铁鸭、智慧鸭、武装海马中选择一件':
        'Túi thú cưỡi siêu giá trị B, dùng có thể chọn 1 trong: Vịt Karoo, Vịt Tia Chớp, Vịt máy, Vịt sắt, Vịt trí tuệ, Hải mã vũ trang',
    '使用后可以【银炽圣诞】系列时装（新星霜炽,冰雷铜音,空雪光子,白狩鸣曲,圣白银星,红叶械姬）、翼の羁绊礼服(樱之花雨,炼之狂潮,空之闪灵,霞之音色,骸之序章,光之奇迹)、校服时装（不良组-童梦番长,不良组-刀皇番长,不良组-青鸟番长,不良组-剑姬番长,不良组-铳枪番长,不良组-白羽番长）中选择获得1件':
        'Dùng để chọn 1 trong: thời trang [Giáng Sinh Bạc] (Ngôi sao mới,Băng lôi đồng âm,Không tuyết quang tử,Bạch thú minh khúc,Thánh bạch ngân tinh,Hồng điệp giới), lễ phục Ràng Buộc Đôi Cánh (Anh Chi Hoa Vũ,Luyện Chi Cuồng Triều,Không Chi Thiểm Linh,Hà Chi Âm Sắc,Hài Chi Tự Chương,Quang Chi Kỳ Tích), thời trang đồng phục (Bất Lương-Đồng Mộng,Bất Lương-Đao Hoàng,Bất Lương-Thanh Điểu,Bất Lương-Kiếm Cơ,Bất Lương-Súng Thương,Bất Lương-Bạch Vũ)',
    '猴年超值果实选择包，使用后可以从自由果实、模拟果实、雄鹰果实、复仇果实、三叶虫果实中选择获得一种':
        'Túi chọn trái siêu giá trị năm Khỉ, dùng có thể chọn 1 trong: Trái Tự Do, Trái Mô Phỏng, Trái Chim Ưng, Trái Phục Thù, Trái Bọ Ba Thùy',
    '猴年超值选择包A，使用后可以定向从乔巴钻探机、莱斯丽、罗纳露、完美暗金石*5中选择一件':
        'Túi chọn siêu giá trị năm Khỉ A, dùng có thể chọn 1 trong: Máy khoan Chopper, Liselle, Draco, Đá Ám Kim hoàn mĩ*5',
    '130级橙色宝物选择包，使用后可以选择130级橙色宝物1件。':
        'Túi chọn bảo vật cam cấp 130, dùng có thể chọn 1 bảo vật cam cấp 130.',
    '新春超值选择包，使用后可定向从转职卡、高级精灵魔粉*10中选择一件。':
        'Túi chọn siêu giá trị Tân Xuân, dùng có thể chọn 1 trong: Thẻ Chuyển Chức, Ma phấn tinh linh cao cấp*10.',
    '雷利合成道具选择包，使用后可定向选择冥王信物*5、霸气宗师手册*5、伙伴招募值*1000。':
        'Túi chọn đạo cụ hợp thành Rayleigh, dùng có thể chọn: Tín vật Rayleigh*5, Sổ tay tôn sư Haki*5, Điểm chiêu mộ Đ.đội*1000.',
    '超值精灵选择包，使用后可定向从爱斯莉丝、高级精灵魔粉*10中选择一件。':
        'Túi chọn tinh linh siêu giá trị, dùng có thể chọn 1 trong: Vedona, Ma phấn tinh linh cao cấp*10.',
    '选择坐骑包，使用后可以定向从梅里摩托艇、飞鱼、精灵海豚、智慧鸭、红兽中选择一件':
        'Túi chọn thú cưỡi, dùng có thể chọn 1 trong: Tàu máy Merry, Cá chuồn, Cá heo Tinh Linh, Vịt trí tuệ, Ngọc Kỳ Lân',
    # trang phuc dong doi (itemClass 21)
    '行动后，对敌方血量最少目标造成伤害，伤害量和自身魔攻有关。':
        'Sau khi hành động, gây s.thương lên mục tiêu địch ít máu nhất, s.thương phụ thuộc MC bản thân.',
    '行动后，给己方血量最少伙伴回复一定生命，回复值与自身魔攻有关。':
        'Sau khi hành động, hồi máu cho đồng đội ít máu nhất, lượng hồi phụ thuộc MC bản thân.',
    '与雷利同时出战，路飞生命+20%，必杀攻击+20%，且额外增加狂暴效果':
        'Xuất trận cùng Rayleigh: Luffy S.mệnh+20%, TC+20%, thêm hiệu ứng cuồng bạo',
    '怒气攻击有概率直接秒杀目标': 'Đánh nộ có tỉ lệ hạ gục mục tiêu ngay lập tức',
    '普通攻击免伤 + 5%': 'Miễn s.thương đánh thường+5%',
}

# tui chon manh thu cuoi
SIZE = {'小': 'nhỏ', '中': 'vừa', '大': 'lớn'}
MOUNT_PART = {'乔巴吊车碎片': 'Mảnh Xe Cẩu Chopper', '霍艾碎片': 'Mảnh Hoe', '芬里尔狼碎片': 'Mảnh Fenrisulfr',
              '果实精华': 'Tinh hoa ác quỷ', '点公会阅历': ' điểm lịch duyệt hội', '元素能量': ' N.lượng N.tố'}

# cach nhan danh hieu
VIA = {
    '通过参加活动获得': 'thông qua HĐ nhận được',
    '获得宠物“桃红蜂”后获得': 'nhận được sau khi có Pet “Ong Đào Hồng”',
    '通过“精灵寻宝”获得': 'nhận được qua “Tinh Linh Tầm Bảo”',
    '百度贴吧“热海吧”专属活动获得': 'nhận được qua HĐ riêng của diễn đàn “Nhiệt Hải”',
    '通过参与活动并取得第一可获得': 'giành hạng nhất trong HĐ để nhận được',
    '通过参加百度贴吧“热海吧”专属活动获得。献上一份心意，献上一份快乐~':
        'nhận được qua HĐ riêng của diễn đàn “Nhiệt Hải”. Gửi một tấm lòng, gửi một niềm vui~',
}


def rules(v):
    # danh hieu
    m = re.fullmatch(r'使用后可获得&quot;(.+?)&quot;称号，(.+?)。?（装备属性：(.+?)。未装备属性：(.+?)）', v)
    if m:
        t, via, eq, uneq = m.groups()
        return 'Dùng xong sẽ được danh hiệu “%s”, %s.(T.tính T.bị: %s.T.tính chưa t.bị: %s)' % (
            NAME.get(t, t), VIA[via], attrs(eq), attrs(uneq))
    # bao thach: 每升一级增加X N
    if v.startswith('每升一级增加'):
        return '\\n'.join('Tăng 1 cấp sẽ tăng %s %s' % (ATTR[a], n)
                          for a, n in re.findall(r'每升一级增加(%s)([\d.]+%%?)' % ATTR_RE, v)) \
            if re.fullmatch(r'(每升一级增加(%s)[\d.]+%%?(\\n)?)+' % ATTR_RE, v) else None
    # manh bo Tinh Linh
    m = re.fullmatch(r'集齐(\d+)个(.+?)碎片可以合成Lv(\d+)(.+)', v)
    if m:
        n, a, lv, b = m.groups()
        return 'Thu thập đủ %s mảnh %s có thể hợp thành Lv%s %s' % (n, star(a), lv, star(b))
    m = re.fullmatch(r'(星灵.+?)碎片', v)
    if m:
        return 'Mảnh ' + star(m.group(1))
    if re.fullmatch(r'星灵.+', v):
        return star(v)
    # tui chon manh thu cuoi / sieu gia tri nam Khi
    m = re.fullmatch(r'(坐骑碎片|猴年超值)选择包（(.)），使用后可以从(.+?)(?:&#xA;)?中选择获得一种', v)
    if m:
        kind, sz, lst = m.groups()
        head = 'Túi chọn mảnh thú cưỡi' if kind == '坐骑碎片' else 'Túi chọn siêu giá trị năm Khỉ'
        items = []
        for it in lst.split('、'):
            mm = re.fullmatch(r'(\d*)(%s)\*(\d+)' % '|'.join(MOUNT_PART), it)
            items.append(mm.group(1) + MOUNT_PART[mm.group(2)] + '*' + mm.group(3))
        return '%s (%s), dùng có thể chọn 1 trong: %s' % (head, SIZE[sz], ', '.join(items))
    # thu cuoi: ...&amp;#13;物理攻击+N，...
    m = re.fullmatch(r'(.*&amp;#13;)([^&]*)', v)
    if m and not HAN.search(m.group(1)) and m.group(2).startswith('物理攻击'):
        return m.group(1) + attrs(m.group(2))
    # thu cung: ...天赋：+0.6%物攻，...
    m = re.fullmatch(r'(.*?)(\s*)天赋：(.*)', v, re.S)
    if m and not HAN.search(m.group(1)):
        s = m.group(3)
        s = re.sub(r'\+([\d.]+%%?)(%s)' % ATTR_RE, lambda x: '+%s %s' % (x.group(1), ATTR[x.group(2)]), s)
        s = re.sub(r'\+(\d+)(.)攻击', lambda x: '+%s %s công' % (x.group(1), ELEM[x.group(2)]), s)
        s = re.sub(r'\+([\d.]+)所有天赋', r'+\1 mọi thiên phú', s)
        s = re.sub(r'进化后可领悟(\d+)个技能', r'tiến hóa có thể lĩnh ngộ \1 KN', s)
        s = re.sub(r'最多拥有(\d+)个技能', r'nhiều nhất có \1 KN', s)
        s = re.sub(r'技能等级上限：(\d+)级', r'giới hạn cấp KN: lv.\1', s)
        s = s.replace('，', ', ')
        s = re.sub(r',(?=\S)', ', ', s)
        return m.group(1) + m.group(2) + 'Thiên phú: ' + s
    # chi so thuan: 物攻+2%，必攻+2% / 物理攻击 + 5% / 力量 +5%
    if re.fullmatch(r'((%s)\s*\+\s*[\d.]+%%?[，]?)+' % ATTR_RE, v):
        return attrs(v)
    return None


def tr(v):
    if not HAN.search(v):
        return v
    if v in NAME:
        return NAME[v]
    if v in INFO:
        return INFO[v]
    return rules(v)


def nums(s):
    return sorted(re.findall(r'\d+(?:\.\d+)?', s))


TAG = re.compile(r'<item\b(?:[^>"]|"[^"]*")*>')


def edit_itemconfig(xml, report):
    bad = []

    def one(m):
        tag = m.group(0)
        cls = re.search(r'\bitemClass="(\d+)"', tag)
        if cls and cls.group(1) == '8':
            return tag
        iid = (re.search(r'\bid="(\d+)"', tag) or [None, '?'])[1]
        for k in KEYS:
            mm = re.search(r'\b%s="([^"]*)"' % k, tag)
            if not mm or not HAN.search(mm.group(1)):
                continue
            old = mm.group(1)
            new = tr(old)
            if new is None or HAN.search(new) or '"' in new or '<' in new:
                bad.append((iid, k, old))
                continue
            miss = [n for n in set(nums(old)) if n not in nums(new)]
            if miss:
                bad.append((iid, k, 'mat so %s: %s' % (miss, old)))
                continue
            tag = tag[:mm.start(1)] + new + tag[mm.end(1):]
            report.append((iid, k, old, new))
        return tag

    out = TAG.sub(one, xml)
    if bad:
        for b in bad:
            print('CHUA DICH:', *b)
        sys.exit(1)
    return out


EDITS = {'itemconfig.xml': edit_itemconfig}


def main():
    src, dst = sys.argv[1], sys.argv[2]
    rep_path = sys.argv[sys.argv.index('--report') + 1] if '--report' in sys.argv else None
    raw = open(src, 'rb').read()
    zf = zipfile.ZipFile(src)
    infos = zf.infolist()
    assert all(not (i.flag_bits & 8) for i in infos), 'data descriptor present'
    assert raw.count(b'PK\x05\x06') == 1
    report = []
    cd = b''
    out = bytearray()
    changed = []
    for i in infos:
        h = raw[i.header_offset:i.header_offset + 30]
        sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, el = struct.unpack('<IHHHHHIIIHH', h)
        assert sig == 0x04034b50
        nm = raw[i.header_offset + 30:i.header_offset + 30 + nl_]
        extra = raw[i.header_offset + 30 + nl_:i.header_offset + 30 + nl_ + el]
        data = raw[i.header_offset + 30 + nl_ + el:i.header_offset + 30 + nl_ + el + csz]
        if i.filename in EDITS:
            assert meth == 8
            before = zf.read(i)
            xml = EDITS[i.filename](before.decode('utf-8'), report).encode('utf-8')
            if xml != before:
                c = zlib.compressobj(9, zlib.DEFLATED, -15)
                data = c.compress(xml) + c.flush()
                crc = zlib.crc32(xml) & 0xffffffff
                csz, usz = len(data), len(xml)
                changed.append(i.filename)
        newoff = len(out)
        out += struct.pack('<IHHHHHIIIHH', sig, ver, flag, meth, mt, md, crc, csz, usz, nl_, len(extra)) + nm + extra + data
        cd += struct.pack('<IHHHHHHIIIHHHHHII', 0x02014b50, i.create_version | (i.create_system << 8), ver, flag, meth, mt, md,
                          crc, csz, usz, nl_, len(i.extra), len(i.comment), 0, i.internal_attr, i.external_attr,
                          newoff) + nm + i.extra + i.comment
    cdoff = len(out)
    out += cd
    out += struct.pack('<IHHHHIIH', 0x06054b50, 0, 0, len(infos), len(infos), len(cd), cdoff, len(zf.comment)) + zf.comment
    open(dst, 'wb').write(out)
    print('changed entries:', changed or 'none', '| values translated:', len(report))
    if rep_path:
        with open(rep_path, 'w', encoding='utf-8') as f:
            for r in report:
                f.write('\t'.join(r) + '\n')


if __name__ == '__main__':
    main()
