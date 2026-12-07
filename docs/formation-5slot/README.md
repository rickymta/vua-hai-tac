# Trận hình: giới hạn tối đa 5 slot

## Nguyên nhân

Bảng cấu hình trận hình đã bị sửa (bản server năm 2020, bản client năm 2022) để mở thêm 4 vị trí khi trận hình lên cấp 10:

| Phía | File | Trước | Sau |
|---|---|---|---|
| Server | `source/home/pirate/rpcfw/data/btstore/FORMATION` (PHP serialize, được `btstore.so` của php-fpm nạp) | `order` 9 phần tử, `needScFmtLevel = 1,1,2,7,10,10,10,10,10` | 5 phần tử, `1,1,2,7,10` |
| Client | `formation.xml` trong `assets/T9NuoYa/assets/xmls/xmls.txt` (file zip) | `openSort` 9 phần tử, `openPositionLv = 1,1,2,7,10,10,10,10,10` | 5 phần tử, `1,1,2,7,10` |

Bản gốc 2013 (`rpcfw/data/btscache/FORMATION.php`) chỉ có 5 vị trí. Bản sửa giữ nguyên 5 vị trí đầu và thứ tự mở của bản gốc, áp dụng cho cả 8 trận hình (10001 đến 10008).

Server kiểm tra vị trí trong `FormationLogic::getPosByFidLevel()` khi lưu trận hình, nên sau khi sửa, client cũ có gửi tướng vào slot 6 đến 9 cũng bị từ chối.

Bản gốc trước khi sửa được lưu ở `_backups/formation-9slots-20261206/`. Ở đó cũng có `repack_xmls.py`, script đóng gói lại `xmls.txt`: chỉ thay mục `formation.xml`, các mục khác giữ nguyên từng byte.

## Dữ liệu nhân vật cũ

Game không tự xử lý: `EnFormation::getFormationInfo()` đưa thẳng cả 9 cột `hid1..hid9` vào trận đánh mà không kiểm tra vị trí nào đang mở. Vì vậy `fix_formation_5slots.py` làm các việc sau:

- giữ nguyên tướng ở vị trí còn mở, dời tướng ở vị trí bị đóng sang vị trí mở còn trống, tướng không còn chỗ thì bỏ khỏi trận hình (tướng vẫn còn, chỉ không ra trận);
- sao lưu bảng thành `t_hero_formation_bak_5slot_<thời điểm>` trước khi cập nhật;
- xoá key memcache `pirate20002.battle_info#<uid>`.

Bảng `t_hero_formation` không thuộc danh sách bảng dataproxy đệm (`rpcfw/data/dataproxy.xml`), nên sửa SQL trực tiếp là có hiệu lực. Ngày 2026-12-06 có 5 dòng bị ảnh hưởng (uid 20400, 24900, 25000 (2 trận hình), 25200), không dòng nào có tướng chính nằm ở vị trí bị đóng.

## Cách áp dụng

Sửa trực tiếp trên stack đang chạy, không cần build lại:

1. Server: chép file vào vht-logic rồi nạp lại php-fpm. `btstore.so` chỉ đọc dữ liệu lúc php-fpm khởi động, vì `btstore_reload` không được cài đặt. Tín hiệu USR2 khởi động lại php-fpm nhẹ nhàng; lcserver vẫn chạy nên người chơi không bị đá.
   ```
   MSYS_NO_PATHCONV=1 docker cp source/home/pirate/rpcfw/data/btstore/FORMATION vht-logic:/home/pirate/rpcfw/data/btstore/FORMATION
   MSYS_NO_PATHCONV=1 docker exec vht-logic sh -c 'chown pirate:pirate /home/pirate/rpcfw/data/btstore/FORMATION && kill -USR2 $(pgrep -f "php-fpm: master")'
   ```
2. Client: chép `xmls.txt` vào vht-web. Người chơi tải lại trang (Ctrl+F5) để nhận cấu hình mới.
   ```
   MSYS_NO_PATHCONV=1 docker cp assets/T9NuoYa/assets/xmls/xmls.txt vht-web:/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt
   ```
3. Dữ liệu: chạy khi những người chơi bị ảnh hưởng đã thoát, vì phiên đăng nhập (`formation.all`) còn giữ bản trận hình cũ.
   ```
   python docs/formation-5slot/fix_formation_5slots.py          # chạy thử
   python docs/formation-5slot/fix_formation_5slots.py --apply
   ```

Để thay đổi tồn tại lâu dài, build lại image `vht-split:latest`. Dockerfile chép `source/home/pirate/` và `assets/T9NuoYa/`, nên image mới tự có cả hai file đã sửa. Chưa sửa VM 192.168.0.142.
