# Thế Giới Tầm Bảo / Quay thưởng vui vẻ (turntable), 2026-12-07

## Nguyên nhân
Client có nút và đang mở: `turntable.xml`, dòng cuối id 75, `activityType=1`, 20160301100000 → 20990308100000, cần cấp 70.
Server thì thiếu hẳn module `turntable`. Tên chỉ có trong whitelist `conf/Framework.cfg.php`, còn `def/Classes.def.php` trỏ tới file không tồn tại.

## Giao thức (đọc từ NewHappyBigWheelProxy / HappyBigWheelProxy)
- Nút chính (`SpecialButtonMediator.happyBigWheelHandler`) chọn module theo dòng đang hiệu lực: `activityType=1` mở **NewHappyBigWheelModule**, còn lại mở **HappyBigWheelModule**. Mỗi lúc chỉ một cửa sổ mở được.
- `type`: bản cũ gửi 1 / 2 (vòng cao cấp / thường), bản mới gửi 3 / 4 (`currentIndex + 2`). Vòng 3 có ô hũ Beri, id thưởng 1, luôn ở ô số 11 (client vẽ ô Beri ở đó).
- `getInfo()` trả về:
  - `free_refreash_times`, `free_roll_times`, `gold_refreash_times`, `gold_roll_times`: lượt còn lại hôm nay;
  - `va_rewardlist{1..4:[12 id]}`;
  - `last_prior_rewardid`, `last_minor_rewardid`;
  - `high_roll_times`, `low_roll_times`, `spirit_opened` (luôn 0, vì chưa có tính năng thuyền Tinh Linh).
  - Nếu HĐ đóng hoặc chưa đủ cấp thì trả `false`.
- `refresh(type)` trả `{gold, rewardList:[12 id]}`.
- `roll(type, num)`: `num` 1..100. Trả về `{gold, item:[{item_template_id,item_num}], rewardList:{id trúng: số lần | Beri nếu id=1}, baginfo, info:{free_roll_times, spirit_opened, high_roll_times, low_roll_times}}`.
- `getBellyPond()` trả `{value_1: Beri trong hũ, va_rewardList:{turntable:[{uname, bellyNum}]}}`.

## Luật (tự suy ra từ XML, vì không có mã gốc)
- Lượt mỗi ngày, làm lại lúc 4 giờ sáng (`ActivityMgr::dayIndex`):
  - miễn phí theo `FreeTime` 3|3 (làm mới|quay);
  - bằng vàng theo `vip.xml turntableTimes` (làm mới|quay).
- Lượt miễn phí dùng trước. Giá vàng: `RefreshCost` 10|10, `RollCost` 20|10 (cao cấp|thường).
- Vòng cao cấp:
  - gồm 1 hoặc 2 món quý (`PriorWheelPrize`) và món thường (`NormalGoods`), chọn theo `RefreshProperty`;
  - món quý trúng với xác suất `GetitemProperty / PriorWheelProperty` (100000), ô Beri `bellyRatio/1000` (0,7%), phần còn lại chia cho món thường theo `GetitemProperty`;
  - mô phỏng 100.000 lượt: món quý ≈ 0,14%, Beri ≈ 0,69%.
- Vòng thường: chọn một bộ `Material_k` (`MinorWheelPrize`), lấy `MinorWheelNum[k]` ô, rồi trúng theo `GetitemProperty`.
- Hũ Beri (chỉ bản mới):
  - khởi đầu `bountyInit` 1.000.000;
  - mỗi lượt quay **bằng vàng** cộng `bountyBase` 3000 (cao cấp) hoặc `bountyRaioBase` 750 (thường), tối đa `bountyMax`;
  - người trúng ô Beri lấy cả hũ, rồi hũ về mức khởi đầu.
- `keytime` của `turntable_reward.xml` chưa dùng.
- Túi đầy (`giveItems` trả false) thì gửi vật phẩm qua thư (`ActivityRewardUtil::mailItems`).

## File
Đường dẫn tính từ `source/home/pirate/rpcfw/`. Mọi file có trong cả repo lẫn vht-logic, đã `chown 500:500` và `php -l`.
- Mới:
  - `module/turntable/ITurntable.class.php`, `Turntable.class.php`, `TurntableLogic.class.php`, `TurntableDao.class.php`;
  - `conf/Turntable.cfg.php`, sinh bằng `docs/activities-events/gen_turntable.py <xmls.txt> <conf dir>`. Nguồn là dòng cuối `turntable.xml`, các mục `turntable_reward.xml` mà dòng đó tham chiếu, và `vip.xml`.
- `def/Classes.def.php`: thêm `turntablelogic`, `turntabledao`, `turntableconf` ngay sau dòng `'turntable'`. Chèn riêng vào bản repo và bản container. Bản gốc ở `_backups/b3-turntable/`.
- Client `xmls.txt`:
  - chỉ đổi `itemconfig.xml`: dịch 75200 (tên + mô tả), 75207 (mô tả), 79129 (tên + mô tả). Đây là 3 món quý còn chữ Trung;
  - md5 mới `8263fa81e4c79e5398d027baed358e4c` ở repo, vht-web và vht-logic. Bản trước nằm ở `_backups/b3-turntable/xmls.txt.before`.
- Script thử: `docs/activities-events/turntable_test.php` (state / setlevel / info / pond / refresh / roll / sim).

## Bảng (DB pirate20002, đã thêm vào schema.sql)
- `t_turntable`: lượt đã dùng hôm nay, vòng 1..4, id trúng gần nhất. Dữ liệu tách theo kỳ `aid`.
- `t_turntable_pond`: hũ Beri và người trúng, theo kỳ `aid`.

## Lịch / nơi đặt phần thưởng
- Server: `ActivityMgr::window('turntable', TurntableConf::START, TurntableConf::END)`, mặc định `20160301100000` → `20990308100000`. Cấp cần `TurntableConf::NEED_LEVEL` = 70.
- Phần thưởng nằm ở `conf/Turntable.cfg.php`. Server và client phải cùng bảng, nên sửa XML client rồi chạy lại `gen_turntable.py`.
- Cho phần quản lý hoạt động (`ActivityRegistry`):
  - file `turntable.xml`, thẻ `turntable`, định dạng `ymdhis`;
  - thuộc tính `starttime` / `endtime`; gate `showtime`, client chỉ dùng dòng khi `ngày mở server <= showtime`, nên `gate_end`;
  - chỉ sửa **dòng cuối** (id 75). Client bản mới duyệt từ cuối lên, nhưng bản cũ duyệt từ đầu xuống (`updateRewardList`), nên nếu đặt `rows => all` thì bản cũ sẽ hiện hàng của dòng 1. Muốn dùng `all` thì phải đẩy các dòng khác về quá khứ;
  - `activityType=1` thì mở cửa sổ mới, để trống thì mở cửa sổ cũ;
  - `needlevel` được đọc từ dòng **đầu** (`children()[0]`).

## Đã thử
- CLI trên uid 25601, offline, do tôi nâng từ cấp 56 lên 70:
  - cấp 56 thì `getInfo` trả `false`;
  - `getInfo` / `getBellyPond` đúng dạng;
  - 3 lần quay đầu miễn phí, không trừ vàng; quay 3×5 trừ 100 (5×20), quay 4×3 trừ 30;
  - 3 lần làm mới đầu miễn phí, sau đó mỗi lần trừ 10;
  - type 1 / 2 (bản cũ) chạy được; hũ Beri 1.000.000 → 1.017.250 (5×3000 + 3×750), đúng công thức;
  - tham số sai (type 5, num 0 / 101) bị từ chối;
  - cả 169 món thưởng đều có trong btstore `ITEMS`.
  - Lưu ý: cùng lúc đó một session khác chạy `lottery.*` trên uid 25601, nên vàng giảm xen kẽ. Số tiền trên được đối chiếu bằng `gold_before` / `gold` trong cùng một tiến trình.
- Trình duyệt tích hợp (Ruffle, tportal1, 2026-12-08, sau 4 giờ sáng nên lượt miễn phí đã làm lại). Mở game bằng `/T9NuoYa/T9NuoYa_ruffle.html?sid=202621267`, không đụng phiên portal đang đăng nhập.
  - **Thế Giới Tầm Bảo** (NewHappyBigWheelModule, nút "Tầm Bảo"):
    - cửa sổ mở, đủ 12 ô; hũ Beri hiện 102 vạn, khớp server 1.017.250;
    - quay 1 lần dùng lượt miễn phí (log: `type:3 free:1 cost:0`), ra vật phẩm;
    - quay nhiều lần (10): client báo "8 lần vàng, cần 160 vàng", server cũng ghi `free:2 gold:8 cost:160`; nhận 7 loại vật phẩm, hũ 102 → 105 vạn;
    - làm mới miễn phí (`type:3 cost:0`), các ô đổi hết;
    - vòng thường: hỏi "tiêu 10 vàng", ra quặng (`type:4 gold:1 cost:10`);
    - Chú thích, Xem vật phẩm Tầm Bảo, chú giải vật phẩm (gồm "Kim hầu tử" vừa dịch) đều là tiếng Việt.
  - **Quay thưởng vui vẻ** (HappyBigWheelModule):
    - thử bằng trang tạm `/T9NuoYa/_vhttest_turntable.html` (bản sao trang game, đổi đường dẫn fetch sang một bản `xmls.txt` có dòng 75 `activityType=""`). Chỉ tab thử dùng; đã xoá cả hai file sau khi thử;
    - nút đổi thành "Quay thưởng", cửa sổ mở, đủ ô và danh sách món;
    - quay 1 lần: hỏi "tiêu 20 vàng", ra vật phẩm (`type:1 gold:1 cost:20`); làm mới miễn phí (`type:1 cost:0`).
  - Mọi lệnh `turntable.*` đều `err:ok`; `rpc.log.wf` không có cảnh báo. Console chỉ có lỗi CORS tới zuiyouxi.com, có từ trước.
  - Lỗi nhỏ của client (không sửa): `HappyBigWheelWindow` lấy giá từ dòng **đầu** `turntable.xml` (RollCost 20|15), trong khi server tính theo dòng 75 (20|10). Vì vậy ở cửa sổ cũ, vòng thường hiện 15 vàng nhưng chỉ trừ 10.
  - Lúc thử thứ hai, xmls.txt đã được session khác ghi tiếp (md5 `0dd60654…`); bản dịch 3 vật phẩm vẫn còn.

## Sửa: tooltip rương Beri hiện "Làm mới quá nhanh, hãy thử lại sau" (2026-12-09)
- **Nguyên nhân (client, không phải server):** trong gói ngôn ngữ của Main.swf, bản tiếng Trung có `HappyBigWheelModule.36` = "刷新过快，请稍后再试" (làm mới quá nhanh) và `.37` = "奖池奖金" (tiền thưởng hũ). Bản dịch tiếng Việt lại đảo ngược: `.36` = "Tiền thưởng cộng dồn", `.37` = "Làm mới quá nhanh, hãy thử lại sau".
  - Module `NewHappyBigWheelModule` dùng `.37` ở hai chỗ: tiêu đề tooltip rương Beri (`BellySlotTips`) và thông báo nổi khi bấm "Làm mới" hai lần trong vòng 5 giây (`NewHappyBigWheelWindow`).
  - Server không chặn gì: rpc.log ghi `turntable.refresh err:ok`.
- **Cách sửa:** vá module, không sửa Main.swf. `ruffle/module-patches/NewHappyBigWheelModule/.../BellySlotTips.as` đổi tiêu đề sang `.36` ("Tiền thưởng cộng dồn"). Thông báo nổi vẫn dùng `.37`, vốn đã đúng nghĩa.
  - Build bằng `sh ruffle/build_module_with_main.sh NewHappyBigWheelModule`, ra `ruffle/patched/modules/NewHappyBigWheelModule.swf`. Dockerfile đã chép thư mục này.
  - Đã chép vào vht-web và vht-logic, md5 1b903123…
- Module Tầm Bảo bản cũ (`HappyBigWheelModule`) không dùng `.36`/`.37`.
