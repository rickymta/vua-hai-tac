# Sửa 4 hoạt động: Vòng quay danh vọng, Quay số may mắn, Vòng quay may mắn, Đào vàng (2026-12-07)

## Tên trong game → module

Đã đối chiếu bằng chuỗi `Globalization` của client:

| Tên trong game | Module client | RPC server |
|---|---|---|
| Vòng quay Danh vọng | `RollPrestige.swf` | `rollprestige.*` |
| Quay số may mắn (`RouletteWheel.1`) | `RouletteWheelModule.swf` | `luckypointer.*` |
| Vòng quay may mắn (`LuckyLottery.0`) | `LuckyLotteryModule.swf` | `pachinko.*` |
| HĐ Đào vàng (`DigTreasure.18`) | `DigTreasureModule.swf` | `digactivity.*` |

Lưu ý: gợi ý ban đầu ghép nhầm hai tên. "Quay số may mắn" là luckypointer, còn "Vòng quay may mắn" là pachinko.

## Nguyên nhân và cách sửa

### 1. Vòng quay danh vọng (`rollprestige`)

**Nguyên nhân phía server.** Log `rpc.log.wf` ghi lúc 19:37:46 với uid 25600:
`fail to subGold, the num -2000 is not positive` → `uncaught exception:sys for method:rollprestige.batch`.

Trong `RollPrestigeLogic::batch`, khi số lượt quay nhỏ hơn số lượt miễn phí, mã tính `500 * ($num - $freecount)`. Kết quả là số âm, `subGold` ném lỗi `sys` và client không nhận được phản hồi. Cũng vì vậy, quay hàng loạt luôn hỏng khi người chơi còn lượt miễn phí.

**Nguyên nhân phía client.** `RollPrestigeBatchMediator.correctionValue` khai báo `var _loc8_:int = gold_num + 500*free`. Khi vàng vượt 2.147.483.647 thì phép cộng tràn số, cửa sổ hiện "-3989880 lần" và gửi số lượt âm. Đã tái hiện được với tài khoản test (2,3 tỷ vàng). uid 25600 hiện có khoảng 2,03 tỷ vàng, tức là gần chạm ngưỡng.

**Đã sửa:**
- `rpcfw/module/rollprestige/RollPrestigeLogic.class.php`:
  - Tính lượt miễn phí bằng `min(num, freecount)` và lượt trả vàng bằng phần còn lại.
  - Kiểm tra tham số (`num > 0`, `type` hợp lệ) và kiểm tra đủ lượt.
  - `subGold` chạy trước, `addPrestige` chạy sau. Nếu thiếu vàng thì ném `fake`.
  - `start` chặn trường hợp hết lượt. `recievePrestige` chặn `areaid` không hợp lệ (bản cũ vẫn trừ vàng nhưng cộng 0 danh vọng).
- Client: `ruffle/module-patches/RollPrestige/rollprestige/mediator/RollPrestigeBatchMediator.as`:
  - Đổi `_loc8_` sang `Number`.
  - Thêm biến `cnt`. Mã decompile dùng lại `param1:MouseEvent` làm biến `int`; FFDec biên dịch lại thì Ruffle báo `#1034 Type Coercion failed`.
  - Build bằng `sh ruffle/build_modules.sh RollPrestige` ra `ruffle/patched/modules/RollPrestige.swf` (md5 `99088407…`). Đã chép lên vht-web và vht-logic.

### 2. Quay số may mắn (`luckypointer`)

**Nguyên nhân.** `LuckyPointer.class.php` chỉ là bản stub. Nó không trừ vàng và không phát thưởng, chỉ trả cứng `needGold: 100` cùng phần thưởng id 20009 và 20001. Hai id này không có trong `LuckyPointer_reward.xml`, nên `DataProxy.lucky()` của client gặp lỗi null ở `_loc9_.type`. Trước đó client đã tự trừ 100 vàng trên màn hình, đó là chỗ "vàng bị trừ" mà người dùng thấy. Log ghi 19:37:23 `luckypointer.roll err:ok` (stub).

**Đã sửa.** Viết lại server theo `LuckyPointer.xml`, `LuckyPointer_reward.xml` và `vip.xml@luckypointerGoldtime`:
- Mỗi ngày 2 lượt miễn phí, reset lúc 4h.
- Thứ tự trả: lượt miễn phí → phiếu 2500005 → 200 vàng/lượt. Giới hạn 9999 lượt vàng/ngày, tối đa 100 lượt mỗi lần.
- Bảng thưởng theo cấp (`level="0|110|135"`). Ô nhân bội (type 2) đặt hệ số cho lượt sau.
- `specialitem/specialcost`: giải id 1 chỉ mở khi đã tiêu đủ 30.000 vàng, id 10 khi đủ 50.000. `getonly` 1, 10, 20: mỗi người chỉ nhận 1 lần.
- Trạng thái lưu ở bảng mới `t_lucky_pointer`, đã tạo trong `pirate20002`; DDL ở `module/luckypointer/doc/t_lucky_pointer.sql`.
- Cấu hình nằm ngay trong lớp để không phải sửa `def/Classes.def.php` (file dùng chung).
- `getRollLog` trả về mảng rỗng.

### 3. Vòng quay may mắn (`pachinko`)

**Nguyên nhân.** `Pachinko.class.php` cũng là stub: không trừ vàng, không phát thưởng, `ids` rỗng. `_reShowHand` của client trừ vàng hiển thị theo số vàng nó tự tính, rồi gặp lỗi trong `try/catch` nên không hiện gì. Log ghi 19:38:21 và 19:38:43 `pachinko.showHand err:ok` (stub).

**Đã sửa.** Viết lại server theo `ernie.xml`, `ernie_reward.xml` và `vip.xml@ernie`:
- Yêu cầu cấp 50. Mỗi ngày cộng thêm 1 lượt miễn phí, VIP1 trở lên được 4 lượt, có cộng dồn. Tối đa 8000 lượt vàng/ngày, 200 vàng/lượt.
- Hai vòng: vòng ngoài và vòng trong. Ô "vào vòng trong" (1050016) chuyển lượt sau sang vòng trong. Ô 99999 là thời trang, đổi theo htid của nhân vật.
- Thưởng là Beri và vật phẩm.
- XML không có trọng số nên server tự đặt theo phẩm chất: q4 = 100, q5 = 60, q6 = 25, q7 = 8, ô vào vòng trong = 60. Có thể chỉnh trong `Pachinko::$QUALITY_WEIGHT`.
- Dùng bảng `t_pachinko` có sẵn.

### 4. Đào vàng (`digactivity`)

**Nguyên nhân.** btstore `DIG_ACTIVE` lệch với client `dig_active.xml`:

| | Server cũ | Client |
|---|---|---|
| Cấp tối thiểu | 60 | 50 |
| Vàng mỗi lượt | **50.000** | 70 |
| Lượt miễn phí/ngày | 3 | 10 |

uid 25600 ở cấp 50 nên client cho đào, nhưng server từ chối. Log ghi 19:39:01 `uid:25600 cant dig: level:50 < minLevel:60` → `digactivity.dig err:fake`.

**Đã sửa.** Trong `data/btstore/DIG_ACTIVE`, đổi `minLevel` thành 50, `goldCost` thành 70, `freeNum` thành 10 cho khớp với số client hiển thị và hỏi xác nhận. Đã nạp lại php-fpm đúng 1 lần (`kill -USR2 10` lúc 11:53:51 UTC).

## Kiểm thử (uid 25601, tài khoản tportal1)

Đã nâng tài khoản test lên cấp 55 qua `GameWrite::callAdmin(…'setLevel'…)`, trước đó nó ở cấp 1.

CLI (`Rpcfw::boot`, gọi lớp module trực tiếp, đối chiếu DB sau đó):
- **rollprestige:** `batch(10000,3)` dùng 3 lượt miễn phí, 0 vàng. `batch(20000,2)` trừ 1.800 vàng (2×900). `start` và `recievePrestige` đều chạy. Danh vọng +1.740, vàng −1.800, khớp DB.
- **luckypointer:** 1 lượt miễn phí, sau đó `roll(5)` gồm 1 miễn phí + 4 vàng, trừ đúng 800. `roll(40)` trừ 8.000. Vật phẩm vào túi.
- **pachinko:** `play` + `showHand(10)` gồm 4 miễn phí + 7 vàng, trừ đúng 1.400. Beri +600.000 khớp các ô trúng. Vào vòng trong rồi trở ra đúng luật.
- **digactivity:** 1 + 12 lượt gồm 10 miễn phí + 3 vàng, trừ đúng 210. Vật phẩm vào túi.

Trình duyệt tích hợp (Ruffle, tài khoản tportal1):
- Đào vàng: đào được, hiện vật phẩm.
- Vòng quay may mắn: quay đơn và quay 10 lượt; hiện bảng thưởng "vòng ngoài 9, vòng trong 1".
- Quay số may mắn: quay, hiện "Giải Ba*1".
- Vòng quay danh vọng (module đã vá, thử qua `_vhttest` trước khi triển khai): quay hàng loạt với số lượt ít hơn lượt miễn phí chạy được; Start + nhận "150 danh vọng" chạy được.

## Vàng của uid 25600 bị trừ oan

Kết luận: **trên server không có vàng nào bị trừ oan.** Không cần hoàn vàng; xin người dùng xác nhận.

Căn cứ:
- Log chỉ còn từ 19:36:06 (UTC+8), lúc container được build lại; log cũ mất theo container cũ. Các lần gọi của uid 25600:
  - `rollprestige.batch` (`err:sys`): ném lỗi trước `update()`, không ghi gì.
  - `digactivity.dig` (`err:fake`): bị chặn ở bước kiểm tra cấp, trước bước trừ vàng.
  - `luckypointer.roll` và `pachinko.showHand` ×2 (`err:ok`): bản stub không hề gọi `subGold`.
- Trạng thái DB, áp dụng cả cho khoảng thời gian log đã mất:
  - `t_roll_prestige` của 25600 vẫn 10/100, chưa từng quay thành công.
  - `t_dig_activity` có `last_dig_time = 0`, chưa từng đào.
  - `t_pachinko` và `t_lucky_pointer` không có dòng nào của 25600. Mã cũ cũng không có đường nào trừ vàng.
- Phần "vàng bị trừ" người dùng thấy chỉ là số hiển thị phía client:
  - Quay số may mắn: −100 mỗi lần.
  - Vòng quay may mắn: −(200 × số lượt trả vàng) mỗi lần quay hàng loạt.
  - Số đúng sẽ hiện lại sau khi tải lại game (F5).

## Sao lưu và file đã đổi

Bản gốc nằm trong `_backups/activities-fix-20261207/` (giữ cấu trúc `module/…`, `data/btstore/DIG_ACTIVE`).

File mới hoặc đã đổi, đã ghi cả vào `source/home/pirate/rpcfw/` lẫn `vht-logic:/home/pirate/rpcfw/`; các file PHP giữ CRLF:
- `module/rollprestige/RollPrestigeLogic.class.php`
- `module/luckypointer/LuckyPointer.class.php`, `ILuckyPointer.class.php`, `doc/t_lucky_pointer.sql` (mới)
- `module/pachinko/Pachinko.class.php`, `IPachinko.class.php`
- `data/btstore/DIG_ACTIVE`
- `ruffle/module-patches/RollPrestige/…` (mới) và `ruffle/patched/modules/RollPrestige.swf`, đã chép lên vht-web và vht-logic.

## Việc còn lại / theo dõi

- **Bảng `t_lucky_pointer`** mới chỉ được tạo trên volume DB hiện tại. Nếu khởi tạo DB mới từ đầu thì phải chạy lại `module/luckypointer/doc/t_lucky_pointer.sql`.
- **Vòng quay kinh nghiệm**: đã sửa ngày 2026-12-07, xem mục bên dưới.
- **Bảng `t_exp_roulette`** cũng chỉ có trên volume DB hiện tại; DB mới phải chạy `module/roulette/doc/t_exp_roulette.sql`.
- **`RollPrestigeProxy.tempPrestige:int`** tràn số khi danh vọng vượt 2^31: HUD tài khoản test hiện số âm. uid 25600 có khoảng 104 triệu danh vọng nên chưa bị. Đây thuộc phần "bỏ giới hạn tài nguyên".
- **Vòng quay danh vọng không reset `freecount`/`count` theo ngày**, vì bảng không có cột thời gian; giữ nguyên như bản gốc.
- **Tài khoản test 25601** đang ở cấp 55 (trước đó là cấp 1).

## 5. Vòng quay kinh nghiệm (`roulette`, `ExperiencePlate.swf`), 2026-12-07

Tên trong game: "Vòng quay K.nghiệm" (`experienceplate.15`). Client gọi `roulette.getInitInfo/start/recieveExp/batch`.

### Nguyên nhân

Khác với luckypointer và pachinko, `RouletteLogic` không phải stub mà là bản chép từ Vòng quay danh vọng, nên mang cùng các lỗi:

- **Nút bị ẩn.** `SpecialButtonMediator.checkExperiencePlate` đọc `roulette.xml` bằng `children()[0]`. Dòng đầu có `closeTime="20181001100000"` (dòng thứ hai mới là 2099), nên nút không hiện. Log không có lần gọi `roulette.*` nào trước khi sửa.
- **`batch`** tính `500 * ($num - freecount)`. Khi số lượt nhỏ hơn số lượt miễn phí thì kết quả âm, `subGold` ném `sys` và client treo.
- **Lượt không làm mới.** Mỗi người có cố định 10 lượt miễn phí và 100 lượt vàng, không reset theo ngày, không theo `vip.xml`. Trong `t_roulette` có 53 dòng, nhiều người đã kẹt ở 0/0 vĩnh viễn.
- **Cột `tinyint unsigned`.** `count` có thể xuống âm, gây lỗi DB sau khi `user->update()` đã trừ vàng.
- **Thiếu kiểm tra.** `start` không chặn trường hợp hết lượt hoặc còn ô chưa lĩnh. `recieveExp` khi `areaid = 0` vẫn trừ vàng nhưng cộng 0 kinh nghiệm.
- **Client tràn số.** `ExperiencePlateBatchMediator.correctionValue` có cùng lỗi tràn `int` (`_loc8_ = gold_num + 500*free`) như RollPrestige. Với hơn 2^31 vàng, ô số lượt "May mắn lớn" bị ép về 0.

### Đã sửa

Viết lại theo `roulette.xml` và `vip.xml@rouletteTimes`, cấu hình nằm ngay trong lớp:
- **Lượt mỗi ngày theo VIP**, reset lúc 4h (`Util::isSameDay`): VIP0 có 0 lượt miễn phí và 10 lượt vàng; VIP1–4 có 1 và 10; VIP5–8 có 1 và 15; VIP9 trở lên có 1 và 20. Server trả `count` = số lượt vàng còn lại.
- **`start`:** dùng lượt miễn phí trước, sau đó mất 500 vàng (`gold`). Chọn ô `areaid` 1..8 ngẫu nhiên đều, như bản gốc. Từ chối khi hết lượt, đang có ô chưa lĩnh, hoặc thiếu vàng.
- **`recieveExp(type)`:** kinh nghiệm = (cấp nhân vật chính + 130) × 2 × `addTime[areaid]` × type/10000. Thu thêm `timesGold`: ×1 miễn phí, ×2 900, ×3 1.800, ×4 2.400. Từ chối khi không có ô để lĩnh.
- **`batch(type, num)`:** dùng lượt miễn phí trước. Vàng = lượt vàng × 500 + num × `timesGold[type]`, đúng công thức client hiển thị. Không đụng tới ô đang chờ lĩnh.
- **Kiểm tra trước, ghi sau:** kiểm tra tham số, lượt và vàng; `subGold` chạy trước khi cộng kinh nghiệm. Server luôn trả `usefree = false` để client luôn kiểm tra đủ vàng trước khi lĩnh bội số.
- **Trạng thái** lưu ở bảng mới `t_exp_roulette` (`module/roulette/doc/t_exp_roulette.sql`, đã tạo trong `pirate20002`). Bảng cũ `t_roulette` chỉ được đọc một lần, để mang theo ô chưa lĩnh.
- **Client `roulette.xml`:** đổi `closeTime` dòng đầu thành `20991001100000` (bằng `docs/activities-events/xmls_replace.py`, chỉ đổi file này). `xmls.txt` mới có md5 `2b698438…`, đã chép lên repo, vht-web và vht-logic.
- **Client module:** thêm `ruffle/module-patches/ExperiencePlate/experienceplate/mediator/ExperiencePlateBatchMediator.as`, đổi `_loc8_` sang `Number` và thêm biến `cnt` thay cho việc gán lại `param1`, giống RollPrestige. Build bằng `sh ruffle/build_modules.sh ExperiencePlate` ra `ruffle/patched/modules/ExperiencePlate.swf` (md5 `65498664…`), đã chép lên vht-web và vht-logic.

### Kiểm thử (uid 25601, VIP12, cấp 55, lúc đang offline)

CLI (gọi `RouletteLogic` trực tiếp, đối chiếu DB):
- `getInitInfo`: 1 lượt miễn phí, 20 lượt vàng.
- `start` miễn phí rồi `recieveExp(10000)`: được 33.300 kinh nghiệm (ô 5: 370 × 90), 0 vàng.
- `start` bằng vàng rồi `recieveExp(30000)`: trừ 500 + 1.800, được 88.800 (370 × 80 × 3).
- `batch(20000,3)`: trừ 4.200 (3×500 + 3×900).
- Bị từ chối đúng (`fake`, không ghi gì): `start` khi còn ô chưa lĩnh, `recieveExp` khi không có ô, `batch` với num = 0, type sai, hoặc vượt số lượt.
- Đặt `refresh_time` về hôm trước: có lại 1 lượt miễn phí và 20 lượt vàng. Sau đó `batch(10000,2)` gồm 1 miễn phí + 1 vàng, trừ đúng 500.

Trình duyệt tích hợp (Ruffle, tportal1):
- Nút "Vòng quay K.nghiệm" hiện sau khi sửa `roulette.xml`.
- Mở nút thì hiện cửa sổ lĩnh ô đang chờ (33.300). "Lĩnh gấp 2 lần" hỏi 900 vàng và hiện "Bạn đã lĩnh được 66600 k.nghiệm".
- Start bằng vàng (hỏi 500): bánh xe dừng ở 25.900, khớp `areaid:3` trong log. Lĩnh ×1 miễn phí.
- "May mắn lớn" ×3, 5 lượt: client hiện "tiêu 11500 vàng", không còn tràn số với 2,3 tỷ vàng. Server ghi `batch type:30000 num:5 exp:488400 costgold:11500`.
- DB sau đó: vàng giảm đúng 900 + 500 + 11.500, `gold_times` = 7.

Sao lưu bản gốc: `_backups/expplate-fix-20261207/` (`module/roulette/…`, `modules/ExperiencePlate.swf`, `xmls.txt.before`).
