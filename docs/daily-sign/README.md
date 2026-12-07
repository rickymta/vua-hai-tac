# Quà đăng nhập: không điểm danh bổ sung được (sửa ngày 2026-12-07)

## Triệu chứng

Bấm nút bổ sung, xác nhận trả vàng, nhưng lịch tháng không có thêm ngày nào được đánh dấu. Server vẫn ghi log `reward.dailyFillSign err:ok` và trừ 50 vàng mỗi lần.

## Nguyên nhân

1. **Client**: `signDay.xml` (trong `assets/T9NuoYa/assets/xmls/xmls.txt`) có 21 sự kiện. Sự kiện nào cũng có `SignStopTime="20990721220000"`, nên client luôn chọn sự kiện id 21 (từ 2017-10-01 đến 2099). `DatePicker.noSign()` (DailySignModule) chỉ liệt kê được ngày của năm bắt đầu và năm kết thúc, bỏ qua các năm ở giữa. Vì vậy, danh sách "ngày chưa ký và nhỏ hơn hôm nay" chỉ còn ngày 01/10 đến 31/12/2017. Nút bổ sung gửi `20171001`, `20171002`, và cứ thế tiếp tục.
2. **Server**: `RewardDailySignLogic::dailyFillSign()` không kiểm tra gì cả, nên ngày 2017 nào cũng được nhận, trừ vàng và trả `'ok'`. btstore `REWARD_SIGNDAY` chỉ có 5 sự kiện năm 2022, nên vào năm 2026 server không có sự kiện nào đang chạy. Khi đó việc chuyển sự kiện và nhận thưởng mốc đều hoạt động sai.

Bằng chứng: `t_reward_dailysign` của uid 25600 có `sign = [20261206, 20261207, 20171001, 20171002, 20171003]` và `used_fill_sign_times = 3`. Bản ghi được lưu ở `_backups/daily-sign-20261207/t_reward_dailysign_25600_before.json`.

## Cách sửa

- **Lịch sự kiện theo tháng** (`gen_signday.py`):
  - Giữ 21 sự kiện cũ, nhưng sửa giờ kết thúc để các sự kiện không chồng lên nhau. Sự kiện 21 kết thúc lúc 2026-12-01 03:59:59.
  - Thêm sự kiện id 22 đến 898, mỗi sự kiện là một tháng dương lịch, từ 12/2026 đến 12/2099. Mỗi sự kiện bắt đầu ngày 1 lúc 04:00, khớp mốc đổi ngày 4 giờ sáng của server.
  - Mỗi tháng có 31 lần bổ sung, mỗi lần 50 vàng.
  - Các mốc thưởng tích luỹ là 5/10/15/20/25 ngày (mốc cũ 35 và 45 không thể đạt trong một tháng). Mã phần thưởng xen kẽ giữa 796–800 và 791–795.
  - Script ghi `xmls.txt` (chỉ thay mục `signDay.xml`) và `signDay.csv`. Từ CSV, `rpcfw/module/reward/script/readSignDay.php` sinh ra btstore `REWARD_SIGNDAY`, nên client và server dùng cùng một lịch.
- **`RewardDailySignLogic.class.php`**:
  - `getCurEvent()` dùng chung để tìm sự kiện đang chạy.
  - `get()` chuyển sang sự kiện mới khi lần điểm danh cuối (thường hoặc bổ sung) thuộc sự kiện trước. Code cũ chỉ chuyển khi cả hai mốc thời gian đều khác 0.
  - `dailyFillSign()` trả `'err'` trong các trường hợp sau: ngày không hợp lệ, ngày nằm ngoài khoảng [ngày đầu sự kiện, hôm nay), ngày đã ký, hết lượt, hoặc thiếu vàng. Khi đó server không trừ vàng.
  - `dailySignReward()` (sửa thêm cùng ngày) trả `'err'` và không phát thưởng trong các trường hợp sau: `event` khác 1/2, mốc không có trong `signmenuprize` của sự kiện, mốc đã nhận (`reward`/`oldreward`), hoặc số ngày đã ký (`sign`/`oldsign`) nhỏ hơn mốc. Server ghi "đã nhận" trước rồi mới phát thưởng. Code cũ không kiểm tra gì, nên gọi API lặp lại là nhận được nhiều lần.
- **`Reward.class.php`**: `dailyFillSign()` trả về kết quả của logic, không còn luôn trả `'ok'`. `dailySignReward()` trả `'err'` khi logic từ chối; client chỉ xử lý phần thưởng khi phản hồi khác `"err"`.
- **Dữ liệu uid 25600**: bỏ 3 ngày 2017, đặt lại `used_fill_sign_times = 0`, và hoàn 150 vàng qua `GameWrite::modifyUser` (lcserver).

Bản gốc các file nằm ở `_backups/daily-sign-20261207/`. `source/` và `assets/` không nằm trong git (theo `.gitignore`), nên thay đổi mã PHP được lưu ở [rpcfw-reward.diff](rpcfw-reward.diff). Trong diff đã bỏ ký tự CR; file thật `RewardDailySignLogic.class.php` dùng CRLF.

## Đã triển khai và kiểm tra

- `xmls.txt` (md5 `24a0ea4d…`) đã chép vào `assets/T9NuoYa/…` trong source, vht-web và vht-logic. nginx trả header `Cache-Control: no-cache`, nên chỉ cần F5.
- btstore và 2 file PHP đã chép vào vht-logic và `source/`. php-fpm đã nạp lại 1 lần (`kill -USR2 10`).
- Đã thử bằng CLI với uid 25601 khi tài khoản này offline:
  - Các ngày `20171001`, hôm nay, ngày mai, `20261130` và `abc` đều trả `err` và không bị trừ vàng.
  - `20261203` trả `ok`, trừ 50 vàng, và vàng đã ghi vào DB. Bổ sung lại cùng ngày thì trả `err`.
  - Giả lập lần điểm danh cuối vào tháng 11: dữ liệu chuyển sang `oldsign`.
  - Nhận thưởng mốc `(1,5)` và `(2,10)` đều trả về phần thưởng (trước khi thêm kiểm tra).
  - Sau khi thêm kiểm tra, các lời gọi sau đều trả `err`: chưa đủ ngày `(2,5)`, mốc đã nhận `(1,5)`, mốc không tồn tại `(2,7)`, `event` sai `(3,5)`, mốc 0. Khi đã ký đủ 5 ngày: `(2,5)` trả `ok`, gọi lại lần hai trả `err`, `(2,10)` trả `err`. Bản ghi của 25601 đã được trả về như trước lần thử.

## Múi giờ client và server: không lệch

Bản ghi chú trước từng nói client lệch 1 giờ so với server. Nhận định đó sai. Kết quả kiểm tra:

- Server: php.ini đặt `date.timezone = "Asia/Shanghai"` (UTC+8). btstore được sinh theo múi giờ này.
- Client: `TimeManagerClass` (Main.swf) dời thời gian đi `TimeManager.offset - timezoneOffset của trình duyệt` phút, nên các trường `getYear/getMonth/getDate/getHour` và `getTime()` hiển thị giờ đồng hồ UTC+8. `offset` mặc định là `-480` (UTC+8), vì `play.php` và `T9NuoYa.html` không truyền tham số `offset`.
- `ModelUtilities.timeStringToNumber("YYYYMMDDhhmmss")` tạo `Date` theo giờ địa phương. Trong DailySignWin, giá trị này luôn được so với `TimeManager.getTime()`, cũng là giờ đã dời. Hai vế cùng là giờ đồng hồ UTC+8, nên mốc 04:00 ngày 1 ở client khớp với server dù trình duyệt đặt múi giờ nào.

Nếu sau này truyền `offset` khác `-480` cho client thì mới phải sửa đồng bộ `date.timezone` của server.

## Tạo lại

```
python docs/daily-sign/gen_signday.py _backups/daily-sign-20261207/xmls.txt.orig assets/T9NuoYa/assets/xmls/xmls.txt docs/daily-sign/signDay.csv
# trong vht-logic: php rpcfw/module/reward/script/readSignDay.php <thư mục có signDay.csv> <thư mục ra>
```
