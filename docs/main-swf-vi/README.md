# Việt hoá chuỗi tiếng Trung còn sót trong Main.swf

Ngày 2026-12-09. Main.swf sau đợt này: **`86322e092c500a67b1673e175a52254a`**, đã đưa lên vht-web, vht-logic
(`/home/pirate/www/T9NuoYa/rf/Main.swf`, pirate:pirate, 755) và `ruffle/patched/rf/Main.swf`.

## Kết quả quét

| Nguồn | Còn tiếng Trung | Xử lý |
|---|---|---|
| Gói ngôn ngữ `zh_CN$Globalization_properties.as` | 325 / 8.110 khoá | Dịch hết |
| Chuỗi viết thẳng trong mã, người chơi thấy được | 31 chuỗi trong 15 lớp | Dịch hết |
| Báo lỗi lập trình, `trace`, `throw`, `clientDebug`, nút thử nghiệm ẩn | khoảng 240 | Để nguyên |
| Tên phông `宋体` | khoảng 80 chỗ | Để nguyên: đổi tên phông sẽ hỏng hiển thị |
| Chữ giữ chỗ bị ghi đè khi chạy (ResearchToolTips, ArenaNoticeHistoryItemUI) | 2 | Để nguyên |
| `zh_CN$CreateRoles_properties.as` | 0 | |

Giải nén Main.swf vẫn thấy chữ Hán cũ: FFDec `-replace` biên dịch lại lớp nhưng giữ bảng hằng của ABC gốc.
Các chuỗi đó không còn được mã nào dùng.

## Gói ngôn ngữ (325 khoá)

- Bản dịch: [props_vi.py](props_vi.py). Áp bằng [apply_props.py](apply_props.py):
  `py -3 docs/main-swf-vi/apply_props.py <vào.as> <ra.as>`. Script thoát mã 1 nếu còn chữ Hán, thiếu khoá,
  hoặc lệch `{n}`, thẻ HTML, `\n` so với bản gốc. Chạy lại trên bản đã dịch không đổi gì.
- Nhóm lớn nhất: Đỉnh Cao Vương Giả (peakednessModule, peakFightRank, peakKingFight, PeakFightActivity, mail3401–3412),
  Thử thách đồng đội (pertnerOrdeal), Cường hoá phụ kiện (Strengthen.172–184), Thế giới cường giả / Thuyền ma,
  Tổ đội phó bản, Trùng sinh bảo vật, Bảo vệ C.hội chiến.
- Sửa 4 chuỗi dịch dở nửa Việt nửa Trung: bag.58, ManlyModule.28, townteamfight.21, seaSoul.10.
- Thuật ngữ chọn: 巅峰王者 = Đỉnh Cao Vương Giả, 人气度 = Nhân khí, 友好度 = Hảo cảm, 助威 = Cổ vũ, 海选 = vòng loại,
  晋级赛 = vòng trong, 赛区 = khu, 跨服 = liên server, 控牌点 = điểm bài, SAD融剂 = Dung dịch SAD, 佩饰 = Phụ kiện,
  幽灵船 = Thuyền ma, 公会保卫战 = Bảo vệ C.hội chiến (theo các chuỗi đã có).
- md5 file vá: `3e575161…` → `43f3ef578425c2e7eb962be1e6cb5100`.

## Chuỗi trong mã (15 lớp)

[code_vi.py](code_vi.py) chép lớp từ `source/client/Main/scripts` sang `ruffle/patches` và thay chuỗi; thoát mã 1 nếu
một chuỗi không khớp đúng số lần. Trước đợt này không lớp nào trong 15 lớp có trong `ruffle/patches`.

- `mmo.ui.control.slot.EquipmentSlot`: tooltip ô trang bị trống (Vũ khí, Nhẫn, Ma khí, Áo, Mũ, Áo choàng, Dây chuyền, Bông tai).
- Thông báo: ItemComposeCommand, UseItemProxy (hợp thành), DayTaskProxy, EquipItemCommand, HeroNatureSkillProxy,
  SoulTransferProxy, LearnAndEquipSkillInnerMediator, HeroNatureSkillToolTip, TaskActivityInfo.
- Chữ giữ chỗ không bị ghi đè: FriutToolTip, ConfigFeastWindow, HeroPreciouseControlUI, WorldBossHeadPane, WorldBossRewardPane.

## Build và kiểm chứng

- Build thử ra file tạm từ bản sao patches (53 lớp) trước khi đụng `ruffle/patches`: không lỗi biên dịch.
- Build thật lúc 22:44 (giờ VN) từ `ruffle/patches` hiện tại, gồm cả các bản vá của session khác (Environment, HeroDataUtil
  sửa lúc 22:39, túi/kho, tặng đồ). Giải nén thấy đủ "Giảm ST", "Nộ đầu", "Đỉnh Cao Vương Giả", "Dung dịch SAD",
  "Áo choàng", "Không đủ Hồn", "Trùng sinh bảo vật thành công", "Lưu đội hình thành công".
- Trong game (tportal1): vào game, mở túi đồ, hộp thư bình thường; tooltip trái dung hợp vẫn hiện "[Loại]: Giảm ST,Nộ đầu".
  Đã thoát game.
- Chưa xem trong game: các màn hình Đỉnh Cao Vương Giả, Thử thách đồng đội, Phụ kiện, tooltip ô trang bị trống
  (không mở được bảng trang bị nhân vật từ màn hình chính lúc kiểm).

## Sao lưu

`_backups/main-swf-vi-20261209/`:
- `zh_CN$Globalization_properties.3e575161.as`: file vá trước khi dịch.
- `Main.swf.ccc69ddc`, `Main.swf.d8ef922a`: hai bản Main.swf các session khác đưa lên trong lúc mình làm.
  Bản d8ef922a có gói ngôn ngữ đã dịch nhưng thiếu 15 lớp, nên đã thay bằng 86322e09.
