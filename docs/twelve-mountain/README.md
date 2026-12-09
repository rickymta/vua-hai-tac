# Khiêu chiến cuối cùng / Điên đảo thập nhị phong (module `twelvemountain`, công tắc 62)

## Nguyên nhân gốc
- Server `rpcfw/module/twelvemountain` chỉ là stub: `getTwelveMountainInfo()` rỗng, không có hàm nào khác.
- btstore `SWITCH` gán công tắc 62 cho nhiệm vụ 620001 (thừa một số 0, không có trong TASKS), nên icon
  `btn_TwelveMountainBtn` (chú thích `hireHero.65`) không bao giờ hiện.
- Quái của 12 ải (TEAM 60701…60712, CREATURES 1607011…1607125) có `arrSkill = [1,142,112,0,50]`; battle server
  từ chối cả trận (`Hero.cpp: skill:1 act weight can't be zero`, PHP nhận `read_response_failed`). Quái thường có
  `arrSkill` rỗng. Máu quái thì có sẵn (240000, cấp 110), không cần bù như Huyết chiến.

## Client (đọc từ mã)
- Icon mở `PEAKEDNESS_BOX_MODULE`: cửa sổ có nút "Khiêu chiến" (khoá dưới `levelLimit` = 110 của
  `mountain_challenge.xml`) vào cảnh PEAKEDNESS, và nút "Thử luyện đồng đội" (PartnerOrdeal, cấp 115, không thuộc việc này).
- `PeakednessModule.swf`: cửa sổ chính (12 ải, rương sao, lần khiêu chiến/reset), Trận hình (bố trí quái + trận hình
  riêng), Cửa hàng (`exchangeshop.*` loại `mountainshop`), nút Thuê lính mở `HireHeroModule.swf`.
- Màn kết quả trận: `BattleModule.swf` `TwelveMountainResultPanel` (kiểu trận 26), đọc `reward.checkpoint_id`,
  `reward.difficult`, `reward.uid`, `reward.dropid.common`, `reward.team1[i].hp/rage`; nút Nhận / Nhận X2.
- Luật theo chuỗi help `peakedness.3` và các chuỗi `peakedness.*`.

## Server (bản gốc ở `_backups/twelvemountain-20261210/`)
- `TwelveMountain` (RPC), `TwelveMountainLogic`, `TwelveMountainDao`, `ITwelveMountain`; đăng ký lớp trong
  `def/Classes.def.php`; `SwitchDef::TWELVE_MOUNTAIN = 62`.
- Bảng `t_twelvemountain` (`t_twelvemountain.sql`). Cấu hình `TwelveMountainConfData.php` sinh bằng
  `gen_twelvemountain_conf.py` từ `mountain_challenge/team/battle_condition/shop.xml` (đối số: xmls.txt, file ra).
- Hàm: `getTwelveMountainInfo`, `getCheckpointInfo`, `getFormationInfo`, `setFormation`, `doBattle`,
  `getCommonBattleReward`, `getGoldBattleReward`, `getStarReward`, `buyChallengeTimes`, `reset`;
  `exchangeshop.exchangShopInfo/exItem('mountainshop', …)`.
- Luật:
  - 12 ải đi lần lượt, độ khó 1..4 (Dễ/Thường/Khó/Địa ngục); thắng được sao = độ khó; điều kiện thắng theo
    `mountain_battle_condition` (`attackRound` 5 lượt, `defendRound` kiên thủ 5 lượt, `team2` giết quái chỉ định).
  - Thắng phải nhận thưởng (thường = `rewardReview` của xml, X2 tốn `goldlRewordCost` vàng) mới đánh ải sau.
  - 3 lần khiêu chiến mỗi lượt, chỉ trừ khi thua; mua thêm bằng vàng `ChallengeNumCost` (10/20/30/40/50) khi còn < 3.
  - Reset: về ải 1, 3 lần khiêu chiến, sao 0. +1 lần reset mỗi 04:00 thứ 2, tối đa 3; tài khoản mới có 1.
    Không reset được khi còn thưởng ải hoặc rương sao chưa nhận.
  - Rương sao 4/15/30/45 sao. Bảng rơi gốc (800058…800061) đã mất nên phần thưởng tự đặt (`STAR_BOX` trong
    script sinh cấu hình).
  - Vật phẩm 76104 "50 giá trị khiêu chiến" trong thưởng được cộng thẳng 50 điểm/cái vào `score` (server không có
    hàm dùng vật phẩm này); `score` là tiền của cửa hàng `mountainshop` (giới hạn lần đổi `limitTime`, cấp `neeLevel`).
  - Trận hình riêng 9 ô (≤ 5 tướng, phải có nhân vật chính, mặc định lấy trận hình đang dùng); người chơi được đổi chỗ
    quái (client gửi kèm, server chỉ nhận nếu đúng các quái của đội).
  - Tướng vào trận đầy máu, không mất máu sau trận.
- Sức mạnh quái: hệ số = `eachCopyRate[ải] × starLevelRate[độ khó]` (0.25 … 139.4). Máu và công × hệ số,
  thủ × √hệ số. Mô phỏng CLI (trận thật trên battle server):
  - uid 20804 (cấp 121, 5 tướng, 1,25 triệu máu): ải 1–5 thắng mọi độ khó, ải 6 Khó/Địa ngục thua, ải 12 thua cả Dễ.
  - uid 20400 (GM, cấp 200): thua ở ải 8 Địa ngục.
  - uid 25600 (cấp 88, 5 triệu máu) qua được cả ải 12 Địa ngục.
- Thuê lính công hội (`rentHero`, `getGuildHeroInfo`, `getUserUploadInfo`, …) **chưa làm** (cần thành viên công hội
  khác): trả false/mã lỗi để client không làm gì. `getFormationInfo.battleinfo` luôn rỗng.

## Công tắc 62
`fix_switch_twelvemountain.php`: chuyển công tắc 62 từ 620001 sang nhiệm vụ chính 62001 "Siêu tân tinh" (cấp 110,
khớp `levelLimit`), giữ trạng thái 4 (xong) như bản gốc. SWITCH md5 dd410e40… → aa051686…, bản trước ở
`_backups/twelvemountain-20261210/SWITCH.before`. Sau đó Rừng Tinh Linh đổi công tắc 63 (→ 33001) và Tiến công hải quân đổi công tắc 52
(→ 101004); SWITCH cuối md5 79c27911…; nạp lại php-fpm (USR2) một lần cho cả ba. Người chơi đã xong 62001 được `fixSwitch()` mở khi đăng nhập lại.

## Kiểm thử
- CLI (uid 20400, GM cấp 200, offline): getInfo → đánh ải 1–7 (SSS/SS) → nhận thưởng từng ải (ba lô đổi đúng,
  điểm 8100) → rương sao 1, 2 → ải 8 Địa ngục thua (lần khiêu chiến 3 → 2, ải hiện cờ thua) → đánh lại thua →
  reset (lần reset 1 → 0, về ải 1) → cửa hàng đổi 2× 73011 (8100 → 7500), đổi vượt điểm trả `noPoint`.
  Các trường hợp sai: đánh vượt ải, nhận thưởng hai lần, rương chưa đủ sao, trận hình có hid lạ hoặc thiếu nhân vật
  chính đều bị từ chối.

## Tệp client thiếu
`PeakednessModule.swf` tải riêng `assets/xmls/monster_teml_copyNeedNot.xml` (ngoài gói xmls.txt); thiếu tệp
này (404) thì bấm icon không mở gì. Đã trích tệp từ xmls.txt (md5 d3f42671…, giống nhau ở bản trong container và bản
trên máy) vào `assets/T9NuoYa/assets/xmls/` và `/home/pirate/www/T9NuoYa/assets/xmls/` của vht-web.

## Thử trên trình duyệt (tportal1, uid 25601)
- Chuẩn bị qua CLI khi tài khoản offline: tướng chính cấp 70 → 110 (`addExp`), mở công tắc 62
  (`SwitchLogic::setValue`), chiêu mộ 4 tướng (htid 38157, 38209, 38180, 38205) và nâng lên cấp 110.
  Action đặt cấp của vhtadmin đang bị khoá có chủ ý nên không dùng.
- Lưu ý: chạy CLI với uid của người chơi đang online làm phiên của họ bị ngắt.
- Kết quả: icon "Khiêu chiến cuối cùng" hiện; hub → VÀO → cảnh 12 ải (0 sao, reset 1/3, khiêu chiến 3/3); đặt trận
  hình 4 tướng (`setFormation` ok); ải 1 Địa ngục thắng S/SSS, được 4 sao; Nhận thưởng → 500 điểm + vật phẩm, ải 2
  mở; cửa hàng mở, hiện 500 điểm. `rpc.log.wf` không có lỗi twelvemountain.
- Kéo tướng trong Ruffle: công cụ kéo nhanh không ăn, phải phát `pointerdown`/nhiều `pointermove`/`pointerup`.

## Lỗi còn lại: rương sao trên Ruffle
`PeakednessMainMediator.setButtonState` duyệt `starReward` bằng `for each` và gán trạng thái theo thứ tự duyệt.
Server gửi đúng (AMF3 object động, khoá "1".."4" theo thứ tự), nhưng Ruffle duyệt theo thứ tự băm, nên rương 4 sao
có quà lại sáng ở vị trí rương 15 sao; bấm rương 4 sao thì nút Lĩnh bị khoá và client không gửi `getStarReward`.
Đảo thứ tự khoá ở server không đổi kết quả. Cách sửa: vá module (`for each` → vòng lặp theo chỉ số 1..4) bằng
`ruffle/build_module_with_main.sh`. Server `getStarReward` đã kiểm bằng CLI.
