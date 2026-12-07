# Portal mới (trang chủ, đăng nhập, nạp thẻ, vào game cùng tab)

Ngày: 2026-12-06. Người dùng đã duyệt phương án và yêu cầu "triển khai toàn bộ".

## Mục đích
- Trang bên ngoài game phải trông như trang chủ của một game web, đúng chất Vua Hải Tặc, chứ không phải một lưới nút.
- Những việc người chơi làm thường xuyên phải nhanh, ít bước: đăng ký, đăng nhập, nạp tiền, chuyển vàng vào game, vào chơi.
- Vào game trong chính tab đang mở, không mở tab mới.

Không làm: cửa hàng (người dùng không nhắc lại), chọn máy chủ (chỉ có một máy chủ), giao diện mobile riêng (game là Flash/Ruffle trên máy tính).

## Hiện trạng
- `index.php` là bảng tin. Đăng nhập/đăng ký mở cửa sổ con (layer + iframe) tới `app/sys/*.php`, xử lý ở `core/Cx_Ajax.php`.
- `member.php` là lưới nút. "Bắt đầu trò chơi" mở cửa sổ chọn máy chủ (`app/Game/index.php`); link máy chủ có `target="_black"`, nên `app/Game/game.php` (iframe tới `/T9NuoYa/T9NuoYa_ruffle.html?sid=<account.id>`) mở ở tab mới.
- "Webshop", "Sân chơi", "Dịch vụ" là nút chết.
- "Đổi và Nạp tiền" (`app/dh`) đổi số dư portal `account.dj` thành vàng (1 : 10.000) qua `http://<web>:10001/hzw_recharge.php?uid=<pid>&gold=<n>`; API này gọi `btscript … AddOrder.php` (đơn nạp chuẩn của game, nhận được cả khi đang online).
- Số dư `dj` chỉ do admin đặt tay; đăng ký mới được tặng `$fuli` = 1.000.000.000.
- Mã cũ: mật khẩu và mã bảo mật lưu dạng chữ thường, mọi câu SQL ghép chuỗi (SQL injection), có cả `l.php`/`phpinfo.php` (lộ cấu hình) và `t9-rxsg-web.sql` (dump DB) công khai.

## Phương án đã chọn
Tiền nạp đến từ **mã thẻ nạp** (phương án B): admin tạo thẻ có mệnh giá trên trang quản trị, người chơi nhập mã để cộng số dư. Hai phương án còn lại: nạp tự do (A, không còn cảm giác nạp) và admin cộng tay như cũ (C, người chơi phải chờ admin).

## Thiết kế
### Đơn vị
- Số dư portal gọi là **Xu** (cột `account.dj`, giữ nguyên dữ liệu cũ).
- Chuyển vào game: 1 xu = 10.000 vàng (tỷ lệ cũ `$bili`).
- Thưởng đăng ký: cấu hình được, mặc định 0 (quyết định của Claude: tiền giờ đến từ thẻ; số dư cũ giữ nguyên).

### Trang
- **`/` (index.php)**: nền là ảnh tàu hải tặc của game, hai nhân vật lớn, tiêu đề "VUA HẢI TẶC", một nút "CHƠI NGAY" thật to.
  - Chưa đăng nhập: "CHƠI NGAY" mở hộp đăng nhập/đăng ký ngay trên trang (tab Đăng nhập / Đăng ký / Quên mật khẩu). Đăng nhập hoặc đăng ký xong thì vào thẳng `/play.php`.
  - Đã đăng nhập: "CHƠI NGAY" vào thẳng `/play.php`. Bảng tài khoản bên cạnh: tên, số dư xu, nhân vật (tên, cấp), nút Nạp thẻ, Chuyển vào game, Lịch sử, Đổi mật khẩu, Thoát.
  - Bên dưới: tin cập nhật (nội dung bảng tin cũ).
- **`/play.php`**: thanh mảnh trên cùng (tên game, số dư, Nạp xu, Toàn màn hình, Trang chủ, Thoát) và iframe game chiếm phần còn lại. Nút Nạp mở bảng nổi ngay trên game, game vẫn chạy bên dưới. Trang chủ/Thoát hỏi xác nhận trước khi rời game.
- **Bảng Nạp** (dùng chung hai trang): tab Nạp thẻ (ô mã `XXXX-XXXX-XXXX-XXXX`), tab Chuyển vào game (nhân vật, số xu, nút nhanh, số vàng tương ứng), tab Lịch sử (20 giao dịch gần nhất).
- URL cũ: `/member.php` → `/`; `/app/Game/game.php`, `/app/Game/index.php` → `/play.php`.

### API `/portal/api.php?a=…` (JSON, POST cần token CSRF lấy từ `me`)
`me`, `login`, `register`, `logout`, `password` (đổi mật khẩu bằng mật khẩu cũ), `recover` (đặt lại bằng mã bảo mật), `redeem` (nạp thẻ), `transfer` (chuyển vào game), `history`.
- PDO + câu lệnh chuẩn bị sẵn cho mọi truy vấn.
- Mật khẩu và mã bảo mật mới lưu bằng `password_hash`. Tài khoản cũ (chữ thường) được băm lại ở lần đăng nhập đúng đầu tiên. Cột `password`, `Scode` nới lên `VARCHAR(255)`.
- Nạp thẻ: nhận thẻ bằng một câu `UPDATE … WHERE code=? AND used_at IS NULL AND disabled=0` (chỉ một người nhận được), rồi cộng `dj`. Sai mã 10 lần trong 10 phút thì tạm khoá nạp thẻ của phiên đó.
- Chuyển vào game: kiểm tra có nhân vật (`pirate20002.t_user` theo `pid` = `account.id`), trừ `dj` có điều kiện đủ tiền, gọi `hzw_recharge.php`, không thấy `ok` thì hoàn lại. Mỗi lần tối đa 2.000.000.000 vàng và không vượt giới hạn cột `gold_num` (4.294.967.295).
- Mọi thay đổi số dư ghi vào `portal_ledger`.

### Bảng mới (DB `t9-rxhzw-web`, tạo bằng `CREATE TABLE IF NOT EXISTS`, DDL giống hệt ở portal và trang quản trị)
```sql
CREATE TABLE IF NOT EXISTS portal_card (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  code CHAR(16) NOT NULL,
  value INT UNSIGNED NOT NULL,
  batch VARCHAR(32) NULL,
  note VARCHAR(255) NULL,
  created_at INT UNSIGNED NOT NULL,
  created_by VARCHAR(32) NOT NULL,
  disabled TINYINT(1) NOT NULL DEFAULT 0,
  used_at INT UNSIGNED NULL,
  used_by INT UNSIGNED NULL,
  used_name VARCHAR(64) NULL,
  UNIQUE KEY uk_code (code),
  KEY idx_batch (batch),
  KEY idx_used_by (used_by)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS portal_ledger (
  id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  account_id INT UNSIGNED NOT NULL,
  created_at INT UNSIGNED NOT NULL,
  kind VARCHAR(16) NOT NULL,
  amount BIGINT NOT NULL,
  balance_after BIGINT NULL,
  ref VARCHAR(64) NULL,
  note VARCHAR(255) NULL,
  KEY idx_account (account_id, id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
```
- `code`: 16 ký tự trong `ABCDEFGHJKLMNPQRSTUVWXYZ23456789` (bỏ ký tự dễ nhầm), lưu không gạch, hiển thị `XXXX-XXXX-XXXX-XXXX`.
- `kind` của sổ: `card`, `transfer`, `refund`, `bonus`, `admin`.

### Trang quản trị (phiên admin làm)
Mục "Thẻ nạp": tạo lô (mệnh giá xu, số lượng tối đa 500, ghi chú), danh sách lọc theo lô/trạng thái, khoá thẻ chưa dùng, xuất CSV, ghi nhật ký admin.

### Triển khai
- Mã nằm ở `portal/www/` (theo dõi bằng git), Dockerfile chép đè lên `/home/pirate/www/`.
- `patch-for-docker.sh` (bước chung) xoá khỏi image các file cũ: `core/Cx_Ajax.php`, `app/sys/`, `app/dh/`, `app/Game/index.php`, `*.bak`, `l.php`, `phpinfo.php`, `top.php`, `f12.js`, `t9-rxsg-web.sql`, `WebRes/mail/`.
- Cấu hình DB: `/etc/vht-split.env` (`DB`, `WEB`) nếu có, nếu không thì đọc `$db_host/$db_username/$db_password` trong `core/config.php` (bản một container và VM).

- `app/Game/game.php` và `app/Game/index.php` được giữ lại dưới dạng chuyển hướng sang `/play.php` (link cũ, dấu trang cũ vẫn chạy). `app/dh/ajax.php` bị xoá nên `patch-for-docker.sh single` và `patch-for-split.sh` không còn sửa file đó; portal tự lấy địa chỉ `web:10001`.

### Ghi nhận khi triển khai (2026-12-06)
- Nút nạp bên trong game (`CommonCommand.chargeGoldHandler`) gọi hàm JS trong flashvar `js_fun` trước khi thử `pay_url`. `T9NuoYa_ruffle.html` đặt `js_fun: "vhtOpenWallet"`: trong `/play.php` hàm này mở bảng "Nạp xu" của trang cha đè lên game; mở trang game riêng thì hỏi rồi về `/` cùng tab. Không có nút nạp nào mở tab mới.
- `logout` trả về kết quả như `me` (kèm token CSRF mới) để đăng nhập lại ngay trên trang mà không phải tải lại.
- Đăng ký xong luôn vào thẳng `/play.php` (việc tiếp theo của tài khoản mới là tạo nhân vật). Đăng nhập từ thanh trên thì ở lại trang chủ; đăng nhập từ "CHƠI NGAY" thì vào game.
- Khoá nhập sai mã thẻ (10 lần / 10 phút) tính theo phiên trình duyệt, nên chỉ chặn người dùng bình thường đoán bừa, không chặn được người cố ý xoá cookie. Mã 16 ký tự trên bảng 32 chữ (2^80 khả năng) nên đoán mò không khả thi.

## Để người làm tự quyết
Bố cục chi tiết, màu sắc, chữ (không dùng font hay CDN bên ngoài), hiệu ứng.

## Còn lại ngoài phạm vi
- Game nhận `sid` = `account.id` qua URL mà không kiểm tra phiên: ai biết id có thể vào nhân vật người khác. Đây là cơ chế của client gốc.
- `/phpMyAdmin` vẫn mở trên cổng 80.
