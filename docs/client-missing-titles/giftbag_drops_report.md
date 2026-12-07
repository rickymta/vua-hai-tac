# Túi quà 600xx: bảng rơi đã thêm (2026-12-07)

Script: `add_giftbag_drops.php` (thêm 116 bảng vào btstore `DROPITEM`, chạy lại được, bỏ qua bảng đã có).
Tách mã dùng chung: `split_shared_bag_drops.php` (sửa `ITEMS`). Người dùng đồng ý, đã chạy ngày 2026-12-07. php-fpm đã nạp lại 1 lần sau cả hai bước.
Sao lưu trước khi sửa: `_backups/giftbag-drops-20261207/` (DROPITEM, ITEMS gốc).
Đã thử bằng CLI: `Drop::dropItem` cho từng bảng, mỗi bảng 300 lần. Cả 116 bảng đều ra vật phẩm có trong ITEMS.
Mọi vật phẩm trong bảng đều có trong cả ITEMS máy chủ lẫn client `itemconfig.xml` (script kiểm tra trước khi ghi).

## Cách phân biệt báu vật (type 17)
- Mã `22 E Q S NN`. `equipType` E = 1/3/5 là thủy/phong/quang (túi **A**), 2/4/6 là hỏa/lôi/ám (túi **B**).
  Suy ra từ túi chọn có sẵn 79111 (A) và 79112 (B).
- `item_quality`: 5 = đỏ, 6 = tím, 7 = cam (giống bảo thạch và vũ khí). `hero_level` là cấp.
- Chữ số S là bộ:
  - 0 = báu vật thường (không thuộc bộ)
  - 1 = Dial 130 / Akainu 140 / Shirahoshi 150
  - 2 = Râu Đen / Jinbe / Heavenly
  - 3 = Tóc Đỏ (Shank) / Tiger / Caesar
  - 4 = Jozu

## Đã làm, ra đúng loại theo mô tả
| Nhóm | Bảng rơi | Nội dung |
|---|---|---|
| Báu vật theo màu/cấp/hệ | 290101–290128, 290144/145 | 1 trong 3 báu vật thường (S=0) cùng màu, cấp, hệ A/B; 290121/122 là bộ Dial 130 |
| Báu vật theo bộ | 290129–290136, 290142/143, 290150–290154, 760026, 790009–790021, 800064 | 1 món của bộ đó (A/B: 3 món; túi "random" không ghi hệ: cả 6 món) |
| Trái miễn dịch | 290013/14/15 | 82525–28 / 82616–19 / 82715–18 (miễn hóa đá, quyến rũ, đóng băng, choáng) |
| M.dịch A / B | 290023 / 290024 | A: Lốc Xoáy, Hoa Tinh, Nhộng tằm. B: Phượng Hoàng, Titan, Băng chướng, Viên sáp, Hồng Thổ, Chấn Âm, Hoạt Tuyền |
| Bản vẽ trái 6/7 sao | 290020 / 290021 | các "Bản vẽ ..." đúng phẩm chất (bỏ bản test 120076 và bản trùng 120080) |
| Trái SN 3 tuổi | 290025 | Cá mập xanh lớn, Griffin, Tuyết quái, Lá chắn, Ôn dịch, Hố đen |
| Bảo thạch 4 sao | 400020 | Pha lê 40025–40031 |
| Pet phụ 3–6 sao | 780001–780004 | trứng Pet phụ (petEggType 0) đúng phẩm chất, bỏ "Pet dự bị" |
| Trang sức Pet cưỡi | 290137/138/139/141/146/149 | Lưu Ly, Tượng, Thánh Bôi, Tinh Văn, Chuông Thú. "2 bộ không trùng" = rơi 2 món khác nhau |
| Khoáng/nguyên liệu | 800001–800004 | quặng/NL theo mô tả (cấp thấp giống bảng 260006/260004 có sẵn) |
| Thời trang / thú cưỡi | 800005 / 800006 | 1 món thời trang q6 (97 món) / 1 thú cưỡi q6 (30 con) |
| Túi hoạt động tháng 5–12 | 280001–280008 | đá tẩy luyện báu vật 1–7 sao, thủy tinh chuyển phong ấn, báu vật đỏ/tím cấp 80/90/100; tháng 6 thêm danh hiệu khu vui chơi |
| Event Hoàng Kim 2/3 sao | 790003 / 790004 | theo danh sách trong mô tả (xem phần hạn chế) |
| Quà lễ tết | 760005 | 50 vàng / 200 đá nguyên tố / 100 đá năng lượng / Mũi tên TY, đều nhau |
| Bánh chưng / năm Dê | 760018 / 760023 | theo danh sách trong mô tả |
| Cho vàng | 260010/11/12, 290026, 790006, 790008 | xem dưới |

## Túi cho vàng (cách ít xâm lấn nhất: không sửa ITEMS)
Bảng rơi chỉ trả được vật phẩm, nên túi rơi ra vật phẩm vàng có sẵn (type 9, `use_gold`). Người chơi dùng tiếp vật phẩm đó.
- Bánh trung thu, đồng xu, hộp bánh: dùng các vật phẩm 10/20/50/100/200 vàng (70705/70701/70702/70703/70704), khả năng ra số nhỏ cao hơn.
- Lì xì vàng: N × "2000 vàng" (70014). Tiểu ra 15/20/25 cái, trung 85/100/125, đại 175/200/250.
  70014 chỉ chồng được 20 cái một ô, nên lì xì đại chiếm tới 13 ô túi.

## Mã bảng rơi dùng chung: đã tách
Gốc tiếng Trung: 60161/60162/60163 là túi vàng (森林中的垃圾金) dùng chung bảng bánh trung thu.
Bản Việt đổi 6 vật phẩm sang túi khác và cho mỗi cái một dropID riêng trong client (5000xx), nhưng ITEMS máy chủ vẫn giữ mã chung:
- 60161 Túi b.thạch 7 sao: 260010 → 500010
- 60175 Túi Báu vật lv.110: 260010 → 500024
- 60162 Túi b.thạch 8 sao: 260011 → 500011
- 60176 Túi Báu vật lv.120: 260011 → 500025 (không có Caesar 120, nên dùng báu vật cam 120 thường)
- 60163 Event Hoàng Kim 1 sao: 260012 → 500012
- 60177 Túi Báu vật Dial lv.130: 260012 → 500026

Đã chạy `split_shared_bag_drops.php`. ITEMS mới có md5 9305df5bf3a06d25c89130ad88104bac và đã chép về `source/`. Kiểm tra bằng CLI: cả 6 túi ra đúng loại đồ.
60144/60145 "Trống" (ô giữ chỗ) cũng dùng 260010, nên cũng ra vàng.

## Làm theo mức hợp lý (mô tả mơ hồ)
- Pháo hoa thường/cao cấp/hào hoa (770013–770018): 1 món beri, đá nguyên tố, đá năng lượng, vàng hoặc hải hồn, tăng theo cấp pháo hoa.
- Túi Wanted (290140), Chocolate tình nhân (800008), Hoa hồng xanh (790023), Hoa hồng đỏ (800065): gói quà lễ chung gồm beri, đá nguyên tố, đá năng lượng, hải hồn, vàng, danh vọng, tử hồn, thủy tinh chuyển phong ấn, trái KN cực đại.
- Hoa hồng lãng mạn (800009): như trên, thêm 2% ra danh hiệu "Thất tịch ngọt ngào" (75134).
- Bánh chưng ngày tết (790020): cùng lời mô tả với Bánh chưng năm Dê, nên dùng cùng bảng.
- Túi vũ khí random (2) và Túi b.thạch random (3) là đồ test: 1 vũ khí thường phẩm chất 1–4, hoặc 1 bảo thạch 2–5 sao.

## Hạn chế
- Event Hoàng Kim: bỏ các món chỉ có ở client, máy chủ không có. Gồm Túi bộ nguyên liệu Haki, Túi bảo vật Lv140/150/160, Túi trang bị cam 120, Túi trang bị Ám Kim 125/130 (50071–50095).
  "Túi 2000 Vàng" được thay bằng vật phẩm "2000 vàng" 70014.
- Trái KN cực đại (81123) không chồng được. Event Hoàng Kim cho ×10/14/20 cái, chiếm bấy nhiêu ô túi.
- Khi túi đồ đầy, `bag.useItem` thoát trước khi ghi, nên không mất gì: người chơi dọn túi rồi mở lại.
- Thẻ đồng đội (Shirahoshi/Aokiji/Rayleigh) dùng sẽ báo lỗi nếu đã có đồng đội đó (logic sẵn có của game).

## Lọc trái có skill máy chủ trận đấu không biết (2026-12-07)
Script: `filter_unknown_skill_fruits.php`.
- **Lý do:** vht-battle chỉ biết các skill trong `/home/pirate/battle/data/skill.csv`. Trong ITEMS có 175 trái mang skill không có ở đó. Lắp một trái như vậy thì mọi trận của người chơi hỏng. Ví dụ uid 25600 lắp 82716 thì battle.log.wf báo "SkillParser.cpp skill:20008864 not found".
- **Đã làm:**
  - Bỏ các trái lỗi khỏi 42 bảng DROPITEM, tổng 756 mục.
  - Bảng nào còn ít hơn số món cần rơi thì nạp lại bằng các trái thường hợp lệ cùng số sao (82N01–82N99), gồm 290013, 290014, 290015, 290023.
- **Hệ quả:** các túi trái miễn dịch, M.dịch A/B và trái SN không còn đúng mô tả, vì gần như mọi trái miễn dịch đều mang skill lạ.
  - Túi 5 sao (290013) chỉ còn trái 82513. M.dịch B (290024) chỉ còn Trái băng chướng (82721).
  - Túi 7 sao chỉ còn 9 trái.
- **Kiểm tra:** sao lưu trước khi sửa ở `_backups/fruit-skill-filter-20261207/`. DROPITEM mới có md5 490a8b8852e3ec2a9ab0b014a68184d5, đã chép về `source/`. Đã nạp lại php-fpm. Thử CLI 53 bảng có trái, mỗi bảng 300 lần: không trái nào mang skill lạ.
