# Bật OPcache cho php-fpm (2026-12-09)

Người dùng thấy game lag nhẹ. Đo trong `rpc.log`, uid 25600, ngày 09/12: trung bình 88 ms mỗi RPC, trong đó framework cost
37 ms (ngày 07/12 là 21 ms). PHP 5.5.15 chưa bật bộ đệm opcode nào (eaccelerator trong php.ini bị comment), nên mỗi request
php-fpm đọc và dịch lại mọi file .php mà nó nạp. Trong lúc đo, session admin còn chạy `build_catalog.py` / `dump_btstore.php`
lặp lại, mỗi lần chiếm 1 nhân vài giây. Phần đó là tạm thời.

Đã làm: thêm vào cuối khối `[btstore]` trong `programs/php/lib/php.ini` (container vht-logic và `source/`, cùng md5 d88df34a):

```
zend_extension=/home/pirate/programs/php/modules/opcache.so   ; Zend OPcache 7.0.4-dev đi kèm bản PHP này
opcache.enable=1, enable_cli=0, memory_consumption=512, interned_strings_buffer=16, max_accelerated_files=20000,
opcache.validate_timestamps=1, revalidate_freq=0, save_comments=1, fast_shutdown=0
```

- `revalidate_freq=0`: mỗi request đều kiểm tra mtime, nên sửa file .php vẫn có hiệu lực ngay như trước, không cần nạp lại php-fpm.
- `enable_cli=0`: các script CLI (admin tools, script sửa dữ liệu) không dùng cache.
- Đã kiểm `php-fpm -t` trước, rồi nạp lại một lần (`kill -USR2 10`) lúc 14:24:53 UTC. Pool pirate và admin đều chạy.
- Kiểm qua pool admin bằng `opcache_get_status()`: bật, 190 script, khoảng 30 MB, không có oom_restarts.
- Bản gốc: `_backups/opcache-20261209/php.ini.before`.

Quay lại: chép bản gốc vào `/home/pirate/programs/php/lib/php.ini` rồi `kill -USR2 10` trong vht-logic.
