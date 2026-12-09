# Rừng Tinh Linh (module `elvessystem`, công tắc 63)

## Nguyên nhân gốc
- Server `rpcfw/module/elvessystem` chỉ là stub: `getUserElvesInfo` và `getCollectionInfo` trả mảng rỗng, không có
  các hàm khác. Client (`SpiritModule.swf`, `SpiritRoomModule.swf`, nút `spiritBtn` dưới thanh công cụ) đã có đủ.
- btstore `SWITCH` gán công tắc 63 cho nhiệm vụ 630001, không có trong `TASKS`, nên nút không bao giờ hiện.
- Trứng tinh linh (ITEMS 1100001–1100009, type 21 `DemonItem`) có `use_demon_template_id` nhưng `DemonItem` không có
  `useInfo()`, `Bag::useItem` không xử lý trường đó, nên dùng trứng ném exception.
- Module `elves` (bảng `t_elves`, `elves.get`…) là hệ khác ở bến cảng, không đụng tới.

## Sửa (bản gốc ở `_backups/elvessystem-20261210/`)
| File | Thay đổi |
|---|---|
| `module/elvessystem/ElvesSystem.class.php`, `IElvesSystem.class.php` | Đủ 15 lệnh client gọi (danh sách trong `conf/Framework.cfg.php` đã có sẵn) |
| `module/elvessystem/ElvesSystemLogic.class.php` | Logic; dữ liệu một dòng/người chơi trong `t_elves_system` (`t_elves_system.sql`) |
| `module/elvessystem/ElvesSystemDao.class.php` | Dao |
| `module/elvessystem/ElvesSystemConfData.php` | Sinh từ `genius*.xml`, `level_up_exp.xml`, `vip.xml` của client bằng `gen_elves_conf.py` |
| `def/Classes.def.php` | Thêm `elvessystemlogic`, `elvessystemdao`, `elvessystemconfdata` |
| `module/hero/OtherHeroObj.class.php` | `getSciAndPet()` cộng thuộc tính tinh linh (dùng cho `getInfo_` → trận/lực chiến, và `getMaxHp`) |
| `module/hero/Hero.class.php` | `va_hero.elveInfo.elveid` trong `getRecruitHeroes`/`getHeroByHid`; `moveAllArmingAndJewelry` đổi cả tinh linh |
| `module/item/DemonItem.class.php` | `useInfo`/`useReqInfo`; bỏ yêu cầu cấp 111 (đã khoá bằng công tắc 63) |
| `module/bag/Bag.class.php` | `use_demon_template_id` → `ElvesSystemLogic::addElveByItem`, trả `genius_modify.va_elvesinfo` |
| btstore `SWITCH` | Công tắc 63: 630001 → nhiệm vụ chính 33001 (cấp 70), khi xong (status 4), cùng chỗ công tắc 55. `fix_switch_elves.php` |

ITEMS không cần bổ sung: 1100001–1100009 khớp 9 tinh linh trong `genius.xml` (1100010, 1100011 ở client trỏ tới
tinh linh 10, 11 không có trong `genius.xml` nên bỏ qua). Ma phấn 129307–129309 và Ma trượng 129312 đã có.

## Lệnh và dữ liệu
`getUserElvesInfo` (và hầu hết lệnh khác) trả: `uid, status, forest_slots, cave_slots, warehouse_slots, equip_elveid,
normal_feed_date, normal_feed_times, gold_feed_date, gold_feed_times, va_elvesinfo.elvesInfo{id: {elveTid, level, exp,
cave_status, forest_status, owner, starttime, rewardtime, rewardItem, talent_lv, transfer_times, be_transfer_times}}}`.
`*_feed_times` là số lượt **còn lại** hôm nay (giới hạn theo VIP: `genius_exp_time`, `genius_gold_time` trong vip.xml).

| Lệnh | Tham số | Trả về |
|---|---|---|
| getUserElvesInfo | – | thông tin đầy đủ (lần đầu tạo dòng và tặng tinh linh Ding) |
| getCollectionInfo | – | `{ids: {tid: 1}}` (giữ cả tinh linh đã thả) |
| getCurElvesInfo | elveid | một tinh linh |
| equip | elveid, hid (bỏ trống = nhân vật chính) | thông tin đầy đủ; tướng cũ của tinh linh/tinh linh cũ của tướng bị gỡ |
| unequip | elveid | thông tin đầy đủ |
| useNormalToAddExp / useGoldToAddExp | elveid, times | thông tin đầy đủ; tốn duyệt lịch / vàng theo genius.xml |
| useItemToAddExp | elveid, itemTid, num | `{bagInfo, userElvesInfo}` |
| heritageExp | src, des, cost (1 = Ma trượng 129312, 0 = 2500 vàng) | `{bagInfo, userElvesInfo}`; src về cấp 1 |
| openForestSlots / openCaveSlots | – | thông tin đầy đủ; giá `open_need_gold[ô hiện có]` (tối đa 5), `cave_open_need_gold` (30 ô) |
| putElvesToForest / putElvesToCave | elveid | thông tin đầy đủ; vào hang thì gỡ khỏi tướng, dừng tìm kiếm |
| elvesRelease | elveid | `{baginfo}`; nhận `release_Value` (Ma phấn trung cấp) |
| sendRewardToUser | – | `{baginfo, userElvesInfo}`; thưởng mọi tinh linh trong rừng đã tới `rewardtime` |

- Cấp tinh linh ≤ cấp nhân vật chính (phần KN dư bỏ, giống client). Bảng KN: `level_up_exp` 401/402.
- Tìm kiếm: vào rừng lúc `starttime`, bắt đầu tìm sau `reset_time` (1 giờ), có thưởng sau thêm `searching_interval`
  (1 giờ). Thưởng tung trước (số món theo `searching_reward_num`, món theo trọng số `genius_searching_reward`, bỏ món
  server không có). Nhận xong thì lượt mới bắt đầu tìm ngay (thưởng sau 1 giờ).
- Thuộc tính (id như `MapSciHero`, cùng cách client tính): bộ sưu tập `get_const_property` cộng cho **mọi tướng**;
  tinh linh đang mang cộng cho tướng đó: `base_property` + `grow_property`×(cấp−1), `genius_extra_property` theo các
  mốc `extra_pro_need_level` đã đạt, và thiên phú `genius_skill.property`. Chỉ tính khi công tắc 63 mở.
- Hàm đọc trả mảng rỗng khi công tắc 63 khoá (client gọi `getUserElvesInfo` ngay khi công tắc 16 mở).

## Chưa làm / khác bản gốc
- `searching_property` (500) trong genius.xml không rõ nghĩa, chưa dùng.
- Không có cơ chế "nuôi"/ấp trứng ngoài dùng vật phẩm trứng; trứng có ở quà nạp (`charity.fetchCharity`) và vhtadmin.
- Tinh linh của tướng bị sa thải vẫn giữ `owner` cũ (không cộng gì vì tướng không còn trong đội); gỡ bằng
  trang bị cho tướng khác hoặc cho vào hang.

## Kiểm thử
CLI (uid 25601, công tắc mở trong phiên CLI): khởi tạo (tặng Ding), equip nhân vật chính → máu tối đa 2902 → 3941, lực
chiến 5052 → 5156, phong công +300; bồi dưỡng thường ×3, vàng ×2; dùng trứng 1100002 khi rừng đầy → từ chối, không mất
trứng; mở ô rừng → dùng được; mở ô hang; Ma phấn trung cấp ×2; truyền KN 350 điểm (Ma trượng); hang ↔ rừng; equip
tinh linh khác (tinh linh cũ được gỡ); thả → nhận 8 Ma phấn; nhận thưởng tìm kiếm; `hero.getRecruitHeroes` có
`elveInfo.elveid`. Không có lỗi elvessystem trong `rpc.log.wf`.

Trình duyệt (tportal1 = uid 25601, `T9NuoYa_ruffle.html?sid=<id tài khoản>`): công tắc 63 của 25601 được mở tay bằng
`SwitchLogic::setValue` (tài khoản đã qua 33001 trước khi đổi SWITCH; người chơi khác được `fixSwitch()` mở khi đăng
nhập). Nút "Tinh Linh" hiện, Rừng Tinh Linh mở, thông tin tinh linh (cấp, KN, lượt bồi dưỡng còn lại 7/98, rương thưởng)
hiển thị đúng; `elvessystem.getUserElvesInfo` ok trong `rpc.log`. **Chưa bấm thử** bồi dưỡng/trang bị trong trình duyệt:
khung trình duyệt tích hợp bị ẩn nên game mất kết nối ("Kết nối với Server chưa thiết lập") hoặc đứng ở màn tải.

SWITCH sau khi sửa (container và `source/`): md5 `79c279111b5a1dd90b81ba926bff72f0` (gồm cả sửa công tắc 52/62 của
session khác); bản trước ở `_backups/elvessystem-20261210/SWITCH.before`. php-fpm đã nạp lại một lần với bản này.

Cẩm nang hải tặc (`valuablebook.xml` trong xmls.txt) đã được session khác sắp theo SWITCH: mốc 63 ghi Lv.70, nhiệm vụ
33001. Nếu đổi công tắc 63 lần nữa thì sửa ORDER/EDITS trong `docs/valuable-book/fix_valuablebook.py` rồi chạy lại trên
bản xmls.txt mới nhất.
