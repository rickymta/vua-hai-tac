# Thương thành uy tín (đổi vật phẩm bằng điểm vinh dự)

Sửa ngày 2026-12-07. Module server: `rpcfw/module/honourshop`, btstore `rpcfw/data/btstore/HONOURSHOP`,
config client `honor_shop.xml` trong `assets/T9NuoYa/assets/xmls/xmls.txt`.

## Triệu chứng
Nhân vật Duyên (uid 25600, tài khoản quancoina, 200.000.000 điểm vinh dự) chọn [Ma trượng tinh linh lột xác]
(trang 9/17), nhập số lượng 1, bấm "Xác nhận" nhưng không đổi được.
"Vinh dự: 200000000" trong hộp "Đổi V.phẩm" là điểm vinh dự của người chơi, không phải giá. Giá là "Mất V.dự: 1".

`rpc.log` ghi:
```
HonourShopLogic.class.php:55 Err para:exItemId is not exist in conf.
uncaught exception:fake for method:honourshop.exItemByHonour  ... exItemByHonour(25600, 77, 1)
```

## Nguyên nhân
Client và server dùng hai bảng khác nhau:

| | Số món | Id | Giá |
|---|---|---|---|
| Client `honor_shop.xml` (chủ server cũ đã thay) | 153 | 1–153 | đều là 1 điểm, cấp 1, không giới hạn số lần |
| Server `HONOURSHOP` (bảng gốc tiếng Trung, giống `_admincp_v4/config/toolCompareXmls/XMLS-CN/honor_shop.xml`) | 63 | 1–63 | 5 đến 100.000 |

- Client id 64–153 (gồm id 77 = Ma trượng, mẫu 20103) không có trên server, nên server ném `fake`.
- Client id 1–63 lại là món khác so với server. Ví dụ client id 1 là "Truyền thuyết Hắc Ám" 2100011 giá 1,
  nhưng server sẽ phát 70608 và trừ 10.000 điểm.

Lỗi phụ trong `HonourShopLogic` gốc, cũng đã sửa:
- `num` <= 0 không bị chặn, nên giá thành số âm (số lượng âm còn cộng thêm điểm).
- Đổi số lượng > 1 chỉ cho món đầu tiên vào túi (`$itemIdAry[0]`), phần còn lại mất mà điểm vẫn bị trừ.
  Ví dụ món 83 (99.999 Thủy tinh thời trang, mỗi ô chứa 999) chỉ nhận được 999.
- Giới hạn số lần đổi chỉ so `đã đổi >= giới hạn`, nên đổi nhiều món một lần có thể vượt giới hạn.
- Không tạo được vật phẩm vẫn trả `ok`.

`ItemManager::rollback` cũng hỏng từ trước: nó unserialize cả mảng `m_original_items`, mà mảng này
chứa từng item đã serialize riêng, nên báo lỗi PHP. Trước đây không module nào gọi `Bag::rollback`.
Giờ đường đổi vinh dự gọi nó khi túi đầy, nên đã sửa cho đúng.

## Đã sửa
1. **btstore `HONOURSHOP`** sinh lại từ `honor_shop.xml` của client bằng `build_honourshop.php`
   (153 món, id/vật phẩm/số lượng/giá/cấp/danh vọng/giới hạn khớp đúng client). Đã nạp lại php-fpm một lần.
   Giá vẫn là 1 như client đang hiện. Chưa đổi giá, xem mục "Giá".
2. **`HonourShopLogic::exItemByHonour`**:
   - Chặn `exItemId`/`num` <= 0.
   - Kiểm tra điểm, danh vọng, cấp và số lần (`đã đổi + num > giới hạn`).
   - Cho **tất cả** item vào túi trước. Túi không đủ chỗ thì `Bag::rollback` và trả `noBag`, không trừ điểm.
   - Trừ điểm, ghi số lần, `save()`, `bag->update()`, rồi mới gửi thông báo chat.
   - Ghi `Logger::info` mỗi lần đổi.
3. **`ItemManager::rollback`**: khôi phục từng item đã nạp; item mới tạo (chưa lưu) bị bỏ.

Bản cũ: `_backups/honor-shop-20261207/` (`HONOURSHOP.before`, `HonourShopLogic.class.php.before`,
`ItemManager.class.php.before`). Tất cả file đã chép y hệt về `source/home/pirate/rpcfw/...` (md5 khớp container).

Sinh lại btstore khi sửa `honor_shop.xml`:
```
python -c "import zipfile;open('honor_shop.xml','wb').write(zipfile.ZipFile('assets/T9NuoYa/assets/xmls/xmls.txt').read('honor_shop.xml'))"
MSYS_NO_PATHCONV=1 docker cp honor_shop.xml vht-logic:/tmp/honor_shop.xml
MSYS_NO_PATHCONV=1 docker cp docs/honor-shop/build_honourshop.php vht-logic:/tmp/
docker exec vht-logic su pirate -s /bin/sh -c "/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /tmp/build_honourshop.php /tmp/honor_shop.xml /tmp/HONOURSHOP.new"
docker exec vht-logic sh -c 'cat /tmp/HONOURSHOP.new > /home/pirate/rpcfw/data/btstore/HONOURSHOP'
docker exec vht-logic kill -USR2 10        # btstore đổi thì phải nạp lại
```
Sau đó chép HONOURSHOP về `source/`. Client và server phải đổi cùng lúc, nếu không giá sẽ lệch.

## Đã thử
Thử bằng `honour_test.php` trên uid 25602 (tportal2). Lệnh ghi chạy trong luồng lcserver của người chơi
(`asyncExecuteRequest`), không ghi thẳng MySQL:

| Bước | Kết quả |
|---|---|
| `add 10` | honour_point 0 → 10 |
| `ex 77 1` (Ma trượng) | `err:ok`, điểm 10 → 9, túi có 1 món 20103 |
| `ex 77 2` | điểm 9 → 7, túi có 3 món 20103 (2 ô mới) |
| `ex 77 0` | `fake` (đã chặn), điểm không đổi |
| `ex 77 100` | `noPoint`, điểm không đổi |
| `ex 83 1` (99.999 Thủy tinh) | điểm 7 → 6, túi có đủ 99.999 món (101 ô) |
| `ex 83 3` (cần 301 ô, túi còn 256) | `noBag`, điểm và túi không đổi; sau đó `ex 77 1` vẫn chạy bình thường |

Chưa thử trong game bằng tài khoản test: lúc thử, cả tportal1 và tportal2 đều đang có session khác dùng.
Client không đổi gì, request và kết quả trả về (`ret`, `items`) cùng dạng với trước.

```
docker exec vht-logic su pirate -s /bin/sh -c "/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /tmp/honour_test.php <uid> state|online|add <n>|ex <id> <num>"
```

## Giá: chưa đổi, chờ người dùng quyết
Giá 1 điểm/món do chủ server cũ đặt, và Duyên đang có 200.000.000 điểm (các nhân vật khác có 0), nên
cửa hàng này gần như miễn phí. Điểm vinh dự chỉ kiếm được từ chiến trường phe (`groupwar`) và chiến trường liên server (`worldwar`);
server cảnh báo khi một người nhận ≥ 1.500 điểm/ngày. Giá gốc từ 5 (vật phẩm nhỏ) đến 10.000 (đồ hiếm)
và 100.000 (đồ đỉnh, cấp 115).

Chỉ 5 trong 153 món của client có trong bảng gốc: 2100011 Truyền thuyết Hắc Ám 3.000; 120013 Thủy tinh thời trang
60/cái (client đang bán 99.999 cái giá 1); 70209 Mỳ nước vàng 10.000; 200009 và 200010 (cá) 1.
Nếu muốn giá hợp lý, gợi ý theo bậc của bảng gốc:
- vật phẩm tiêu hao, nguyên liệu: 10–300;
- đồ trang bị thường, thời trang: 1.000–5.000;
- bộ Nhật Phượng, vũ khí như Ma trượng tinh linh lột xác: 10.000–30.000;
- đồng đội/tướng hiếm (400017–400042), bộ trang sức 22x7xxx: 50.000–100.000.

Đổi giá thì sửa `consumeHonour` (và `neeLevel`, `limitTime` nếu muốn) của `honor_shop.xml` trong `xmls.txt`
(chỉ ghi lại entry đó, giữ nguyên từng byte các entry khác, như `docs/client-missing-titles/add_missing_items.py`),
rồi sinh lại btstore như trên.
