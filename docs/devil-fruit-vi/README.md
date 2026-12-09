# Việt hoá dữ liệu trái ác quỷ ở client (2026-12-09)

Người dùng báo 2 trái còn chữ Trung trong tooltip túi đồ: `震震果实` (id 400026) và `漩涡·黑洞果实` (id 83215).
Quét toàn bộ hệ thống trái ác quỷ theo khoảng Unicode Hán (U+3400–9FFF, U+F900–FAFF), không chỉ hai trái này.

## Đã sửa

`assets/T9NuoYa/assets/xmls/xmls.txt` (zip; chỉ viết lại 3 mục, các mục khác giữ nguyên từng byte):

| Mục | Phạm vi | Số dòng đổi |
|---|---|---|
| `itemconfig.xml` | `<item itemClass="8">` (trái ác quỷ): name, info, info_1..info_10, mist_dem1..5 (dòng giác tỉnh) | 80 trái, 1031 giá trị |
| `daimonapple_fuse.xml` | tên công thức ghép `X·Y配方` → `X•Y` (cùng kiểu các công thức đã dịch) | 47 |
| `buffer.xml` | `name`/`des` của hiệu ứng trận đấu còn chữ Trung (守护, 沮丧, 剧毒…, nhiều cái do trái gây ra) | 284 |

md5 trước: `0dd606544beb01b189fcec5067989fb7`, sau: `403d5121cf92be504bb7452bb43af538`
(repo + vht-web + vht-logic, `/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`, chủ `pirate:pirate`).
Bản gốc: `_backups/devil-fruit-vi-20261209/xmls.txt.orig`.

Main.swf (gói ngôn ngữ): 5 khoá sửa trong `ruffle/patches/zh_CN$Globalization_properties.as`, đã build vào Main.swf `444331fe` (xem Kiểm chứng);
Bản gốc file vá ở `_backups/devil-fruit-vi-20261209/`.

| Khoá | Trung | Việt |
|---|---|---|
| fashionRoomSuc.2 | 果实经验 | Kinh nghiệm trái |
| devilFruitFusionRecipe.1 | 没有该恶魔果实 | Không có trái ác quỷ này |
| devilFruitFusionRecipe.2 | 点击此处搜索 | Bấm vào đây để tìm |
| devilFruitFusionRecipe.3 | 搜索果实 | Tìm trái |
| devilFruitFusionRecipe.4 | 搜索 | Tìm |

Không cần sửa: `daimonapple.xml`, `daimonapple_lv/rebirth/reward/split.xml` (không có chữ Hán);
`skill.xml` của trái chỉ còn chữ Hán ở `modelName`/`mpostionType` (ghi chú nội bộ, không hiển thị).
Phía server: tên trái không gửi trong thông báo (server chỉ gửi id mẫu), chữ Hán trong PHP chỉ là chú thích.
Không đổi btstore, không nạp lại php-fpm.

## Cách làm

`translate_fruits.py <xmls.txt vào> <xmls.txt ra> [--report report.tsv]`

- Mô tả dịch theo **mệnh đề**: mỗi mệnh đề Trung là một regex bắt các con số, đặt lại nguyên vẹn vào câu Việt,
  nên % / lượt / cấp của từng cấp trái (info_1..info_10) giữ đúng. Script dừng nếu còn chữ Hán hoặc mất số.
- Thuật ngữ theo các trái đã dịch: đánh thường / đánh nộ, nộ khí, TC (tất công), MCông, VCông, TC phòng, MPhòng,
  miễn dịch hóa đá / choáng / mê hoặc / tê liệt / đóng băng; trái dung hợp mở đầu "Trái phức hợp từ chất dung hợp,
  giữ hiệu quả của 2 trái gốc." Câu được viết gọn hơn các trái ghép dịch trước đây vì tooltip trái ghép dài
  (bản đầu, md5 88b9d958…, dài hơn bản Trung ~2 dòng và chạm đáy khung game).
- Chạy lại được (idempotent): luôn chạy trên bản `xmls.txt` mới nhất trong container vì nhiều session cùng sửa file.
- Ghi zip: chép lại từng mục, chỉ nén lại mục đã đổi (cách của `docs/client-missing-titles/add_missing_items.py`).

## Tên đã dịch

Tên ghép dùng chữ của các trái đơn: 狮鹫 Griffin, 雪怪 Tuyết Quái, 黑洞 Hố Đen, 巨蓝鲛 Cá Mập Xanh, 瘟疫 Ôn Dịch,
火箭 Tên Lửa, 凤凰 Phượng Hoàng, 盾牌 Lá Chắn, 漩涡 Lốc Xoáy, 泰坦 Titan, 三叶虫 Bọ Ba Thùy, 花精 Hoa Tinh,
模拟 Mô Phỏng, 自由 Tự Do, 雄鹰 Chim Ưng, 复仇 Phục Thù, 猴猴 Khỉ, 知识 Tri Thức, 停止 Dừng Lại, 猫猫 Neko,
彩虹 Cầu Vồng, 净化 Tịnh Hóa, 长刃 Lưỡi Dao Dài, 飞马 Pegasus, 琥珀 Hổ Phách, 昆虫 Côn Trùng, 獾獾 Chồn Chó,
温泉 Spa, 真空 Chân Không, 蚕茧 Nhộng Tằm.

### Trái (itemconfig.xml)

| id | Trung | Việt |
|---|---|---|
| 400026 | 震震果实 | Trái Gura Gura |
| 83031 | 自由果实 | Trái Tự Do |
| 83032 | 磁铁果实 | Trái Nam Châm |
| 83033 | 迷你果实 | Trái Mini |
| 83034 | 乐器果实 | Trái Nhạc Cụ |
| 83036 | 测试免疫降怒 | Thử nghiệm miễn giảm nộ |
| 83037 | 灵灵果实 | Trái Horo Horo |
| 83038 | 金猴果实 | Trái Khỉ Vàng |
| 83039 | 毒毒果实 | Trái Doku Doku |
| 83040 | 变装果实 | Trái Hóa Trang |
| 83041 | 甜甜果实 | Trái Mero Mero |
| 83042 | 武器果实 | Trái Vũ Khí |
| 83045 | 测试果实11 | Trái thử nghiệm 11 |
| 83046 | 测试果实12 | Trái thử nghiệm 12 |
| 83047 | 测试果实13 | Trái thử nghiệm 13 |
| 83048 | 测试果实14 | Trái thử nghiệm 14 |
| 83049 | 测试果实15 | Trái thử nghiệm 15 |
| 83050 | 测试果实16 | Trái thử nghiệm 16 |
| 83057 | 测试果实12 | Trái thử nghiệm 12 |
| 83058 | 测试果实13 | Trái thử nghiệm 13 |
| 83059 | 测试果实14 | Trái thử nghiệm 14 |
| 83060 | 测试果实15 | Trái thử nghiệm 15 |
| 83061 | 测试果实16 | Trái thử nghiệm 16 |
| 83062 | 测试果实(浩然专用） | Trái thử nghiệm (nội bộ 1) |
| 83073 | 测试果实23 | Trái thử nghiệm 23 |
| 83074 | 司超测试果实专用 | Trái thử nghiệm (nội bộ 2) |
| 83075 | 普攻怒攻增加毒效果果实25 | Trái thử nghiệm độc 25 |
| 83076 | 测试果实26 | Trái thử nghiệm 26 |
| 83077 | 测试果实27 | Trái thử nghiệm 27 |
| 83078 | 测试果实28 | Trái thử nghiệm 28 |
| 83079 | 测试果实29 | Trái thử nghiệm 29 |
| 83080 | 测试果实30 | Trái thử nghiệm 30 |
| 83112 | 猴猴·知识果实 | Trái Khỉ·Tri Thức |
| 83113 | 猴猴·停止果实 | Trái Khỉ·Dừng Lại |
| 83114 | 猫猫·停止果实 | Trái Neko·Dừng Lại |
| 83115 | 知识·彩虹果实 | Trái Tri Thức·Cầu Vồng |
| 83116 | 净化·知识果实 | Trái Tịnh Hóa·Tri Thức |
| 83117 | 净化·长刃果实 | Trái Tịnh Hóa·Lưỡi Dao Dài |
| 83118 | 长刃·飞马果实 | Trái Lưỡi Dao Dài·Pegasus |
| 83119 | 琥珀·昆虫果实 | Trái Hổ Phách·Côn Trùng |
| 83120 | 飞马·知识果实 | Trái Pegasus·Tri Thức |
| 83121 | 彩虹·猫猫果实 | Trái Cầu Vồng·Neko |
| 83122 | 獾獾·昆虫果实 | Trái Chồn Chó·Côn Trùng |
| 83123 | 飞马·停止果实 | Trái Pegasus·Dừng Lại |
| 83124 | 温泉·真空果实 | Trái Spa·Chân Không |
| 83125 | 猴猴·彩虹果实 | Trái Khỉ·Cầu Vồng |
| 83214 | 花精·巨蓝鲛果实 | Trái Hoa Tinh·Cá Mập Xanh |
| 83215 | 漩涡·黑洞果实 | Trái Lốc Xoáy·Hố Đen |
| 83216 | 自由·模拟果实 | Trái Tự Do·Mô Phỏng |
| 83217 | 黑洞·模拟果实 | Trái Hố Đen·Mô Phỏng |
| 83218 | 瘟疫·模拟果实 | Trái Ôn Dịch·Mô Phỏng |
| 83219 | 雄鹰·巨蓝鲛果实 | Trái Chim Ưng·Cá Mập Xanh |
| 83220 | 自由·火箭果实 | Trái Tự Do·Tên Lửa |
| 83221 | 自由·狮鹫果实 | Trái Tự Do·Griffin |
| 83222 | 自由·黑洞果实 | Trái Tự Do·Hố Đen |
| 83223 | 雄鹰·火箭果实 | Trái Chim Ưng·Tên Lửa |
| 83224 | 模拟·漩涡果实 | Trái Mô Phỏng·Lốc Xoáy |
| 83225 | 盾牌·雄鹰果实 | Trái Lá Chắn·Chim Ưng |
| 83226 | 盾牌·泰坦果实 | Trái Lá Chắn·Titan |
| 83227 | 三叶虫·雄鹰果实 | Trái Bọ Ba Thùy·Chim Ưng |
| 83228 | 黑洞·雪怪果实 | Trái Hố Đen·Tuyết Quái |
| 83229 | 巨蓝鲛·自由果实 | Trái Cá Mập Xanh·Tự Do |
| 83230 | 雄鹰·雪怪果实 | Trái Chim Ưng·Tuyết Quái |
| 83231 | 模拟·狮鹫果实 | Trái Mô Phỏng·Griffin |
| 83232 | 复仇·巨蓝鲛果实 | Trái Phục Thù·Cá Mập Xanh |

Ngoài tên, các trái sau chỉ còn sót chữ Trung ở mô tả / dòng giác tỉnh và đã sửa: 81050 Trái Kim cương (chữ 上 lạc),
82721 Trái băng chướng (bản có id trùng, info_6 còn tiếng Trung), 82620–82630, 83043, 83044 (dòng giác tỉnh).

### Công thức ghép (daimonapple_fuse.xml)

- 泰坦·黑洞配方 -> Titan•Hố Đen
- 雪怪·凤凰配方 -> Tuyết Quái•Phượng Hoàng
- 瘟疫·黑洞配方 -> Ôn Dịch•Hố Đen
- 黑洞·三叶虫配方 -> Hố Đen•Bọ Ba Thùy
- 花精·黑洞配方 -> Hoa Tinh•Hố Đen
- 獾獾·知识配方 -> Chồn Chó•Tri Thức
- 巨蓝鲛·泰坦配方 -> Cá Mập Xanh•Titan
- 瘟疫·花精配方 -> Ôn Dịch•Hoa Tinh
- 狮鹫·凤凰配方 -> Griffin•Phượng Hoàng
- 黑洞·蚕茧配方 -> Hố Đen•Nhộng Tằm
- 昆虫·飞马配方 -> Côn Trùng•Pegasus
- 停止·琥珀配方 -> Dừng Lại•Hổ Phách
- 知识·温泉配方 -> Tri Thức•Spa
- 真空·彩虹配方 -> Chân Không•Cầu Vồng
- 猴猴·知识配方 -> Khỉ•Tri Thức
- 猴猴·停止配方 -> Khỉ•Dừng Lại
- 猫猫·停止配方 -> Neko•Dừng Lại
- 知识·彩虹配方 -> Tri Thức•Cầu Vồng
- 花精·巨蓝鲛配方 -> Hoa Tinh•Cá Mập Xanh
- 漩涡·黑洞配方 -> Lốc Xoáy•Hố Đen
- 自由·模拟配方 -> Tự Do•Mô Phỏng
- 黑洞·模拟配方 -> Hố Đen•Mô Phỏng
- 瘟疫·模拟配方 -> Ôn Dịch•Mô Phỏng
- 雄鹰·巨蓝鲛配方 -> Chim Ưng•Cá Mập Xanh
- 自由·火箭配方 -> Tự Do•Tên Lửa
- 自由·狮鹫配方 -> Tự Do•Griffin
- 自由·黑洞配方 -> Tự Do•Hố Đen
- 雄鹰·火箭配方 -> Chim Ưng•Tên Lửa
- 模拟·漩涡配方 -> Mô Phỏng•Lốc Xoáy
- 盾牌·雄鹰配方 -> Lá Chắn•Chim Ưng
- 盾牌·泰坦配方 -> Lá Chắn•Titan
- 净化·知识配方 -> Tịnh Hóa•Tri Thức
- 净化·长刃配方 -> Tịnh Hóa•Lưỡi Dao Dài
- 长刃·飞马配方 -> Lưỡi Dao Dài•Pegasus
- 琥珀·昆虫配方 -> Hổ Phách•Côn Trùng
- 三叶虫·雄鹰配方 -> Bọ Ba Thùy•Chim Ưng
- 黑洞·雪怪配方 -> Hố Đen•Tuyết Quái
- 巨蓝鲛·自由配方 -> Cá Mập Xanh•Tự Do
- 飞马·知识配方 -> Pegasus•Tri Thức
- 彩虹·猫猫配方 -> Cầu Vồng•Neko
- 獾獾·昆虫配方 -> Chồn Chó•Côn Trùng
- 雄鹰·雪怪配方 -> Chim Ưng•Tuyết Quái
- 模拟·狮鹫配方 -> Mô Phỏng•Griffin
- 复仇·巨蓝鲛配方 -> Phục Thù•Cá Mập Xanh
- 飞马·停止配方 -> Pegasus•Dừng Lại
- 温泉·真空配方 -> Spa•Chân Không
- 猴猴·彩虹配方 -> Khỉ•Cầu Vồng

### Hiệu ứng trận đấu (buffer.xml)

| Trường | Trung | Việt |
|---|---|---|
| des | 伤害加深 | S.thương tăng: tăng s.thương phải nhận |
| des | 加20點怒氣 | Thêm 20 điểm nộ |
| des | 封印治疗 | Phong ấn trị liệu: không thể hồi máu |
| name | 伤害加深 | S.thương tăng |
| name | 免疫 | Miễn dịch |
| name | 冰冻 | Đóng băng |
| name | 出血 | Chảy máu |
| name | 剧毒 | Kịch độc |
| name | 反扑 | Phản công |
| name | 吓破胆 | Khiếp vía |
| name | 坚韧 | Kiên cường |
| name | 守护 | Bảo vệ |
| name | 封印治疗 | Phong ấn trị liệu |
| name | 必杀腐蚀 | Ăn mòn TC |
| name | 必殺腐蝕 | Ăn mòn TC |
| name | 恐惧 | Sợ hãi |
| name | 控制 | Khống chế |
| name | 撕裂 | Xé rách |
| name | 沮丧 | Chán nản |
| name | 沮喪 | Chán nản |
| name | 治疗 | Trị liệu |
| name | 治療 | Trị liệu |
| name | 海洋之盾 | Khiên đại dương |
| name | 混乱 | Hỗn loạn |
| name | 灼烧 | Thiêu đốt |
| name | 灼燒 | Thiêu đốt |
| name | 爱心护盾 | Khiên tình yêu |
| name | 物理腐蚀 | Ăn mòn VCông |
| name | 物理腐蝕 | Ăn mòn VCông |
| name | 狂暴 | Cuồng bạo |
| name | 狙擊 | Bắn tỉa |
| name | 眩晕 | Choáng |
| name | 石化 | Hóa đá |
| name | 破甲 | Phá giáp |
| name | 铁壁 | Tường sắt |
| name | 锈刃 | Lưỡi gỉ |
| name | 魅惑 | Mê hoặc |
| name | 魔免 | Miễn phép |
| name | 魔法腐蚀 | Ăn mòn MCông |
| name | 魔法腐蝕 | Ăn mòn MCông |
| name | 麻痺 | Tê liệt |
| name | 鼓舞 | Cổ vũ |

## Kiểm chứng

- Quét lại bằng script: 0 chữ Hán trong itemconfig itemClass 8, daimonapple*.xml; chỉ đúng 80 / 47 / 284 dòng đổi;
  chạy lại trên bản ra không đổi gì; mọi con số của câu Trung có trong câu Việt.
- Trong game (tportal2, uid 25602, localhost): gửi thư hệ thống 5 trái (400026, 83215, 83031, 83229, 83041) bằng
  `MailSender::send`. Rê chuột tệp đính kèm trong thư: tooltip "Trái Gura Gura" và "Trái Lốc Xoáy·Hố Đen" hiện
  tiếng Việt đủ (tên, loại, thuộc tính, mô tả, chăm sóc, giác tỉnh). Đây là bản đầu; bản rút gọn chưa xem lại trong game.
- Xem lại bản rút gọn (xmls.txt 1147769f) trong game, tportal1 (uid 25601), lúc 2026-12-09 khoảng 22:15 (giờ VN). Gửi thư 400026 và 83215, rê chuột tệp đính kèm:
  - Tooltip "Trái Gura Gura" và "Trái Lốc Xoáy·Hố Đen" toàn tiếng Việt.
  - Dòng cuối "Chăm sóc đạt Lv.12 sẽ mở" nằm trong khung game, không bị cắt.
  - Dòng "[Loại]: Hiệu quả miễn dịch,Hiệu quả…" của trái dung hợp dài hơn bề rộng tooltip. Đã sửa, xem mục bên dưới.
- Chưa thử: túi đồ và cửa sổ Cường hoá (chỉ xem tooltip trong thư). Thư chưa nhận.
- 5 chuỗi Main.swf đã có trong bản build lúc 15:13 UTC của session túi 20 trang. Bản này (md5 `444331fe7aba0278e4dd37c725d957d4`) đã lên vht-web và vht-logic. Giải nén SWF thấy đủ các chuỗi "Kinh nghiệm trái", "Không có trái ác quỷ này", "Bấm vào đây để tìm", "Tìm trái".

## Rút gọn dòng [Loại] của trái ác quỷ (Main.swf)

- Nguồn: `IconInfoMC.getShowEffect` tách `effectType` theo `|`, lấy chuỗi từng loại và nối bằng dấu phẩy.
  Năm khoá dưới đây chỉ dùng ở hàm này. Đã sửa trong `ruffle/patches/zh_CN$Globalization_properties.as`, giữ CRLF:

  | Khoá | effectType | Trước | Sau |
  |---|---|---|---|
  | infoMc.76 | 1 | Hiệu quả s.thương | S.thương |
  | infoMc.77 | 2 | Hiệu quả giảm s.thương | Giảm ST |
  | infoMc.78 | 3 | Hiệu quả trả lại | Phản đòn |
  | infoMc.79 | 4 | Hiệu quả khống chế | Khống chế |
  | infoMc.80 | 5 | Nộ ban đầu | Nộ đầu |
  | infoMc.88 | 6 | Hiệu quả miễn dịch | Miễn dịch |

- Chuỗi ghép dài nhất giờ là "Khống chế,Miễn dịch" (19 ký tự). Trước đây có chuỗi tới 35 ký tự, như "Hiệu quả miễn dịch,Hiệu quả trả lại".
- Bản thử đầu chỉ bỏ "Hiệu quả" ("Giảm s.thương,Nộ ban đầu"), nhưng vẫn lố tooltip vài pixel, nên rút gọn thêm "Giảm ST" và "Nộ đầu".
- Main.swf build lại bằng `sh ruffle/build_main.sh` từ toàn bộ `ruffle/patches`, md5 **`0ad7313cf775f4df5168afa205ecfc41`**.
  - Đã đưa lên vht-web và vht-logic (`/home/pirate/www/T9NuoYa/rf/Main.swf`, pirate:pirate, 755) và `ruffle/patched/rf/Main.swf`.
  - Bản trước: `_backups/devil-fruit-vi-20261209/Main.swf.444331fe`.
  - Bản file vá trước khi sửa: `_backups/devil-fruit-vi-20261209/zh_CN$Globalization_properties.before-loai.as`.
- Kiểm trong game (tportal1, thư "Thử loại trái"). Ba trái có chuỗi [Loại] dài nhất đều nằm gọn trong tooltip:
  - 83092 Tuyết Quái·Tên Lửa: "Giảm ST,Nộ đầu"
  - 83225 Lá Chắn·Chim Ưng: "Giảm ST,S.thương"
  - 83093 Tuyết Quái·Lốc Xoáy: "Giảm ST,Miễn dịch"

  Đã thoát game; thư chưa nhận.
