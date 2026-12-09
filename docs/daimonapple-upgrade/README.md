# Nâng cấp trái ác quỷ (Cường hóa → Nâng cấp trái) không chạy

Ngày 2026-12-09. Người dùng báo: chọn Trái Griffin (+0 → +1), bấm nâng cấp, hộp "Nhắc nhở"
hiện *"Toàn bộ trái h.tại có thể dung hợp đến [Trái Griffin] và sẽ được 160750 exp!"*, bấm **Có**
thì không có gì xảy ra.

## Đường đi của lệnh

- Client: `StrengthenModule.swf` → `EquipPanel.fuseClick()` → `PopUpCenter.confirmWin(Strengthen.124, fuseAll)`
  → `CS_FRUIT_MERGEALL` → `StrengthenProxy.mergeFruitAll()` → gửi `forge.daimonAppleFuseAll(item_id)`.
  Client **không** chặn gì: lệnh có lên lcserver.
- Server: `rpcfw/module/forge/Forge.class.php::daimonAppleFuseAll()` (và `daimonAppleFuse()` cho dung hợp từng trái).

## Bằng chứng

`rpc.log` không có dòng nào cho lệnh này, vì PHP chết trước khi ghi log. Log của lcserver
(`/home/pirate/lcserver/log/game20002.log.wf`) có:

```
TOKEN_CONSUME, method:forge.daimonAppleFuseAll ...
[FATAL] AMFByteArray.cpp:46 read 1 bytes failed, eof found
[FATAL] FastCGICommand.cpp:234 invalid response:inter
```

php-fpm trả về rỗng. Lỗi PHP không được ghi vì `php_admin_value[error_log] = /home/pirate/admin/log/php-error.log`
trỏ vào thư mục chưa tồn tại trong container (đã tạo tạm `/home/pirate/admin/log`, nhưng
**image chưa có thư mục này**).

Tái hiện bằng CLI trên tài khoản thử 25602:

```
PHP Fatal error:  Unsupported operand types in .../module/forge/Forge.class.php on line 2328
```

## Nguyên nhân gốc

Khi tổng exp vượt exp tối đa của trái (cấp 10), phần thừa được cộng vào kho exp trái
(`t_apple_factory.apple_experience`):

```php
$cur_exp = AppleFactoryDao::get($uid, array('apple_experience'));   // trả về MẢNG (dòng DB)
AppleFactoryDao::update($uid, array('apple_experience'=>$cur_exp+$overExp)); // mảng + số => Fatal
```

Trong PHP 5, `array + int` là lỗi fatal, không bắt được. Vì thế cứ chạm nhánh tràn exp
là lệnh chết. Nếu người chơi chưa có dòng `t_apple_factory` thì `get()` trả `array()`,
`update()` không cập nhật dòng nào và exp thừa sẽ mất.

Vì sao người dùng (uid 25600) chạm nhánh này dù client chỉ báo 160750 exp: chạy mô phỏng chỉ đọc
(`fuseall_dryrun.php`) cho thấy server tính **30.010.750 exp**, vượt mức tối đa của Griffin
(24.091.850) 5.918.900. Phần lớn đến từ 3 trái **81123 "Trái Kinh nghiệm cực đại"**: btstore server cho
**10.000.000 exp** mỗi trái, còn XML client (`exp_eat`) ghi **50.000**. Vì vậy con số trong hộp xác nhận
của client lệch với kết quả thật (xem "Còn tồn đọng").

## Sửa (`source/home/pirate/rpcfw/module/forge/Forge.class.php`, bản vá: `Forge.class.php.patch`)

1. `daimonAppleFuse()` và `daimonAppleFuseAll()`: lấy kho exp bằng `AppleFactoryLogic::getInfo($uid)`
   (tự tạo dòng mặc định nếu chưa có), cộng đúng trường `apple_experience`.
2. `daimonAppleFuseAll()`: bỏ qua trái có exp dung hợp `<= 0`, cho khớp điều kiện
   `mergeAddExp() != 0` của client. Trước đây server xoá luôn các trái 4–5 sao không cho exp
   (Hito Hito, Supa Supa…) mà client không tính vào và không báo cho người chơi.

Bản gốc: `_backups/daimonapple-fuse-20261209/Forge.class.php.orig`. Chỉ sửa .php nên không cần nạp lại php-fpm
(OPcache revalidate_freq=0). Đã chép vào `vht-logic`, `php -l` OK.

Lưu ý: cùng lúc, session Bảo thạch cũng sửa `Forge.class.php` (phần `fuse()`/`fuseAll()` bảo thạch,
`GEM_EXP_POOL_MAX`). Bản trong `source/` và container chứa cả hai thay đổi. File patch ở đây chỉ chứa phần trái ác quỷ.

## Kiểm chứng

CLI trên uid 25602 (tài khoản thử):

| Kịch bản | Trước khi sửa | Sau khi sửa |
|---|---|---|
| Fuse-all, không tràn (Griffin gắn trên tướng, 35.900 → 36.400, lên +1) | OK | OK |
| Fuse-all, tràn (24.091.500 + 500) | **Fatal Unsupported operand types** | Trái lên +10 (24.091.850), trừ 3 trái nguyên liệu, kho exp 0 → 150 (dòng `t_apple_factory` được tạo) |
| Fuse đơn, tràn (max−100 + 500) | (cùng lỗi) | exp = max, trái nguyên liệu bị trừ, kho exp 150 → 550 |
| Fuse-all qua lcserver → php-fpm (`ServerProxy::asyncExecuteRequest`, người chơi online) | — | `err:ok` |

Trong game: đã vào tportal2, mở Cường hóa → Nâng cấp trái. Hai lần bị một session khác đăng nhập
cùng tài khoản đẩy ra (14:49 và 14:58 UTC), nên **chưa bấm được "Có" trong giao diện**. tportal1 chưa mở
chức năng Cường hóa. Dữ liệu thử còn sẵn trên 25602: trái 1285802 (cấp 9, exp 24.089.000) cùng trái
nguyên liệu 81119, 81120×2 (cho exp) và 81001×2, 81020 (0 exp, phải còn lại sau khi dung hợp).

## Còn tồn đọng (chưa sửa)

- **Lệch exp 81123** (và có thể các trái exp khác): server 10.000.000, client 50.000. Cần quyết định giá trị
  nào đúng rồi đồng bộ btstore ↔ XML client.
- Container thiếu `/home/pirate/admin/log`, nên lỗi PHP fatal của php-fpm bị mất. Nên thêm thư mục này vào image.
- Log PHP vừa bật bắt được một lỗi khác: `Class 'GameConf' not found in rpcfw/module/boss/BossUtil.class.php:226`
  (22:38:08 giờ server).

## Công cụ

`fuseall_dryrun.php` mô phỏng `daimonAppleFuseAll` **chỉ đọc**: liệt kê trái đích trên tướng (mẫu 82704),
nguyên liệu, tổng exp và mức tràn. Chạy:
`su pirate -s /bin/sh -c "/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /tmp/fuseall_dryrun.php <uid>"`.
