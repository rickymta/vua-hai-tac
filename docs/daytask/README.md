# Nhiệm vụ hàng ngày: 5 ô nhiệm vụ trống sau khi bấm "Làm mới" (sửa ngày 2026-12-09)

## Triệu chứng

Cửa sổ "Nhiệm vụ hàng ngày" của uid 25600 (Duyên) có 5 ô "NV có thể nhận" trống, không có icon. Các thông tin khác vẫn hiện bình thường: "N.vụ còn lại 8/10", "Làm mới miễn phí 0", "Bí kíp NV 99999/1", thanh tích điểm 18. Phần chi tiết vẫn hiện nhiệm vụ cũ, nhưng không nhận được nhiệm vụ mới.

## Nguyên nhân

`rpc.log` lúc 2026-12-09 22:43 (UTC+8) của uid 25600 cho thấy thứ tự gọi:
`freeRefreshTask` → `upgrade` ×2 → `accept`/`goldComplete` ×2 → `itemRefreshTask` ×2. Hai lần gọi cuối có `response size:128(byte)`.

- **Client** (`DayTaskProxy.refreshTask()`) dùng lượt miễn phí trước. Khi đã hết lượt miễn phí mà túi có vật phẩm **120036 "Bí kíp NV"**, client gọi `daytask.itemRefreshTask`. Khi phản hồi là `ret == "ok"`, `returnItemRefrshTask()` cập nhật các ô túi trong `baginfo`, rồi `refreshT()` xoá `taskList` và dựng lại danh sách từ `res.canAccept`.
- **Server** (`Daytask::itemRefreshTask()`) trong bản gốc BabelTime chỉ là stub, trả `{ret:'ok', res:[]}`. Client nhận `ok` nên xoá danh sách và không có gì để vẽ, kết quả là 5 ô trống. Server không thay đổi gì và cũng không trừ Bí kíp.

Trước đây lỗi này không lộ ra vì người chơi hiếm khi có Bí kíp. Nay uid 25600 có 99999 Bí kíp nên lần làm mới thứ hai trong ngày luôn đi vào nhánh này.

Các hướng khác đã kiểm và loại trừ:
- `DAYTASK`, `DAYTASK_LIB` (cấp 1–7) và `DAYTASK_INT_REWARD` đầy đủ. Dữ liệu `t_daytask_info` của uid 25600 hợp lệ (`canAccept = [403,408,201,209,310]`, cấp 3, 18 điểm).
- `daytask.xml` trong `xmls.txt` có đủ 36 id.
- Icon `assets/bitmaps/daytask/0..10.png` là PNG hợp lệ, nginx trả 200.

## Cách sửa (chỉ ở server)

- `conf/Daytask.cfg.php`: thêm `DaytaskConf::REFRESH_ITEM_TID = 120036`.
- `DaytaskLogic::itemRefreshTask()`: làm giống `goldRefreshTask()`, nhưng thay việc trừ 5 vàng bằng `Bag::deleteItemByTemplateID(120036, 1)`. Nếu không đủ vật phẩm thì ném `fake`. Hàm lấy 5 nhiệm vụ mới bằng `refreshTask(level)`, lưu `t_daytask_info`, và xoá nhiệm vụ đã nhận trong session (giống làm mới bằng vàng).
- `Daytask::itemRefreshTask()`: trả `{ret:'ok', res:{canAccept:[{taskId,pos,count:0}×5]}, baginfo:<Bag::update()>}`, đúng dạng mà `returnItemRefrshTask()` của client cần.

Không đổi btstore, `xmls.txt` hay Main.swf, nên không cần nạp lại php-fpm (OPcache `revalidate_freq=0`). Bản gốc các file nằm ở `_backups/daytask-itemrefresh-20261209/`. Diff (đã bỏ CR; `Daytask.class.php` và `Daytask.cfg.php` thật dùng CRLF) nằm ở [rpcfw-itemrefresh.diff](rpcfw-itemrefresh.diff).

## Dữ liệu uid 25600

Dữ liệu không hỏng, vì stub không ghi gì. Chỉ cần đóng rồi mở lại cửa sổ (client gọi lại `daytask.getInfo`) hoặc F5 là thấy lại 5 nhiệm vụ.

## Kiểm chứng

- tportal2 (uid 25602) nhận 3 Bí kíp qua thư (`MailSender::send`). Trong game: Làm mới miễn phí → Làm mới bằng Bí kíp. 5 nhiệm vụ mới có icon, "Bí kíp NV" giảm từ 3 xuống 2, log ghi `itemRefreshTask err:ok`, phản hồi 16455 byte.
- Nhận nhiệm vụ "Thách đấu trên đấu trường" rồi hoàn thành nhanh (10 vàng): hiện "Mục tiêu hoàn thành", N.vụ còn lại 9/10, +1250 C.tích. `t_daytask_info` của 25602 có `complete_num=1, integral=13`.
- CLI: `canAccept` của uid 25600 và 25602 đều có 5 id nằm trong `DAYTASK`.
