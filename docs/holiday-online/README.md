# Vui vẻ Online: cửa sổ trống (2026-12-09)

Nút "Vui vẻ Online" (`btn_summer_holiday_online`) mở `SummerHolidayOnlineModule.swf`. Cửa sổ có tiêu đề "Vui vẻ Online", bảng "T.gian t.lũy Online" / "được p.thưởng" và nút "Nhận toàn bộ". Hoạt động trong admin có khóa `holidays`.

## Nguyên nhân

- Client lấy mốc và quà từ `summer_online_prize.xml` (id 1). XML này mở mỗi ngày từ 2017 tới 2099, gồm các mốc 600/1200/1800/2400/3600 giây, quà 806–810 và giá "Nhận toàn bộ" 10000…2000 vàng. Vì vậy nút luôn hiện.
- Khi mở cửa sổ, client gọi RPC `reward.getHolidaysInfo`. `RewardHolidaysLogic::getValidGiftId()` của server đọc btstore `REWARD_SUMMER`. Hai mục trong đó đều hết hạn ngày 25/09/2024 và chỉ chạy vào thứ 6 (id 1) hoặc thứ 7/CN (id 2). Lịch mặc định của `holidays` trong `ActivityRegistry` cũng hết hạn ngày 25/09/2024. Kết quả là server trả chuỗi `'no'` (log: `reward.getHolidaysInfo`, response 118 byte). `DataProxy.initDataReady` không chạy, nên cửa sổ không có dòng nào.
- Bản gốc còn ba lỗi khác:
  - `holidaysReward` không kiểm tra thời gian online, nên mốc nào cũng nhận được ngay.
  - `allHolidaysReward` tính giá theo số mốc *đã nhận*. Client lại tính theo số mốc *đã đạt* (`rewardAll[nowGrade+1]`, đạt đủ 5 mốc thì miễn phí).
  - Không làm mới theo ngày, dù cửa sổ ghi "thời gian t.lũy online trong ngày". Hook đăng nhập bị comment, còn hook đăng xuất không có.

## Đã sửa (chỉ file .php, không đổi btstore, không nạp lại php-fpm)

- `rpcfw/module/reward/rewardHolidays/RewardHolidaysLogic.class.php` (viết lại, CRLF):
  - Cấu hình `self::$CFG` theo XML client: mốc giây, quà (`REWARD_ONLINE_LIB`), `allGold`, thứ 1–7, mặc định 28/10/2017–28/11/2099. Lịch thật vẫn do `ActivityMgr::window('holidays', …)` quyết định.
  - Một dòng `t_reward_summerholidays` cho mỗi người (id 1). Dữ liệu làm mới lúc 4h mỗi ngày, gồm giờ online và các mốc đã nhận. `end_time` giờ lưu lúc đăng xuất gần nhất để biết dữ liệu thuộc ngày nào. Nếu người chơi đang online khi qua 4h, giờ online được tính lại từ 4h.
  - Nhận một mốc: phải đủ giờ (cho phép lệch 5 giây so với đồng hồ client), mốc phải hợp lệ và chưa nhận.
  - Nhận toàn bộ: trả `allGold[số mốc đã đạt]` vàng (đủ 5 mốc thì miễn phí), rồi nhận mọi mốc còn lại.
- `rpcfw/module/user/User.class.php`: bật lại `RewardHolidaysLogic::login()`, bọc trong try/catch để lỗi ở đây không chặn đăng nhập.
- `rpcfw/module/user/UserLogic.class.php`: thêm `RewardHolidaysLogic::logoff()` sau `RewardGiftLogic::logoff()`, cũng bọc try/catch.
- `rpcfw/conf/ActivityRegistry.cfg.php`: đổi mặc định của `holidays` thành 20171028000001–20991128235959, cập nhật mô tả.

Đã sửa cả trong vht-logic và trong `source/home/pirate/rpcfw/...`. Bản gốc nằm ở `_backups/holiday-online-20261209/`. btstore `REWARD_SUMMER` giữ nguyên nhưng không còn được dùng.

## Kiểm chứng

- CLI (uid 25601, 14/14 PASS):
  - Ngày mới thì dữ liệu sạch.
  - Thiếu giờ thì không nhận được. Đủ 650 giây thì nhận được mốc 0, nhận lại hoặc nhận mốc 1 thì bị từ chối.
  - Nhận toàn bộ trừ 8000 vàng (đạt 1 mốc) rồi phát 4 mốc còn lại.
  - Đăng xuất cộng dồn giờ. Đăng nhập lại cùng ngày giữ nguyên giờ và các mốc đã nhận.
  - Qua 4h thì dữ liệu làm mới.
- Trong game (tportal1):
  - Cửa sổ hiện 5 mốc (10/20/30/40/60 phút) kèm quà và đồng hồ đếm ngược.
  - Bấm "Nhận" mốc 10 phút được quà.
  - "Nhận toàn bộ" hỏi 6000 vàng (đạt 2 mốc), bấm "Có" thì hiện "Quà hôm nay đã nhận hết!".
  - Đăng xuất thì `accumulate_time` tăng từ 1250 lên 1352.
- `admin/tests/php/activitymgr_test.php` 6/6 PASS, `admin/tests/http/activities_test.sh` 39/39 PASS.

## Lưu ý

- Người chơi đang online từ trước bản sửa chưa có phiên mở lúc đăng nhập. Giờ online của họ được tính từ lần đầu mở cửa sổ, hoặc từ lần đăng nhập kế tiếp.
- Muốn đổi mốc hoặc quà thì sửa cả `RewardHolidaysLogic::$CFG` và `summer_online_prize.xml`, vì client vẽ theo XML.
