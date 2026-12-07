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
   Sau đó đặt giá theo bậc, xem mục "Giá".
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

`ex` qua lcserver chỉ chạy khi nhân vật đang online (method public cần đăng nhập; offline thì `need login`).
Nhân vật offline thì dùng `ex_cli.php <uid> <id> <num>` (CLI harness, tự từ chối nếu người chơi online).

Chưa thử trong game bằng tài khoản test: lúc thử, cả tportal1 và tportal2 đều đang có session khác dùng.
Client không đổi gì, request và kết quả trả về (`ret`, `items`) cùng dạng với trước.

```
docker exec vht-logic su pirate -s /bin/sh -c "/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /tmp/honour_test.php <uid> state|online|add <n>|ex <id> <num>"
```

## Giá theo bậc (người dùng chọn ngày 2026-12-07)
Trước đó mọi món giá 1 điểm do chủ server cũ đặt. Duyên có 200.000.000 điểm, các nhân vật khác có 0.
Điểm vinh dự chỉ kiếm được từ chiến trường phe (`groupwar`) và chiến trường liên server (`worldwar`);
server cảnh báo khi một người nhận ≥ 1.500 điểm/ngày. Bảng gốc CN có giá từ 5 đến 100.000.

`set_prices.py` đặt giá cho từng id, theo 4 bậc:

| Bậc | Giá | Món |
|---|---|---|
| Tiêu hao, nguyên liệu | 10–300 | Lam Mộc 20, Răng Thú 50, Chuông Thú/Thủy Ngọc/Điêu Văn 150, Hạt Nhân Long 250, Tinh Văn/Nguyệt Thạch/Huyễn Tinh 300, Sao tím, đá nguyên tố, kinh nghiệm, túi quà 200–300 |
| Trang bị thường, thời trang | 1.000–5.000 | túi trang sức Lưu Ly 1.000, Tượng 2.000, Hoa Văn/Dấu Ấn/Đào Bản 5.000; thời trang 3.000 (q7: 5.000); 1 tỉ Beri 3.000 |
| Nhật Phượng, vũ khí q6 | 10.000–30.000 | Nhật Phượng 10.000; 20101–20107 (gồm Ma trượng tinh linh lột xác) 20.000; túi trang sức 7 sao 20.000 |
| Hiếm | 50.000–100.000 | trái ác quỷ 50.000 (q8 và 震震果实 80.000); bộ trang sức Caesar/Yaksha/Shiki 50.000/món; 星灵+500 80.000; đồng đội Kid/Moria/Râu Trắng 100.000 |

Các món có trong bảng gốc giữ giá gốc: Truyền thuyết Hắc Ám 3.000, Mỳ nước vàng 10.000, Thủy tinh thời trang 60, hai món cá 1.
Bốn món bán theo lô khổng lồ đổi thành 1 cái/lần (`getNum` 1, vẫn đổi nhiều được): 83 Thủy tinh thời trang (trước 99.999),
109 5000 đá nguyên tố (trước 999), 118 Túi quà random tím và 119 100 Nhân tố ác quỷ (trước 99).
Cấp, danh vọng và giới hạn số lần giữ nguyên (cấp 1, không giới hạn).

Triển khai lúc ~12:50 UTC: `xmls.txt` md5 `982f77e61ec29782b741f587bd085914` (repo, vht-web, vht-logic; chỉ entry
`honor_shop.xml` đổi, bản trước `_backups/honor-shop-20261207/xmls.txt.before`), btstore `HONOURSHOP` md5
`d6b0690c7057f8f0a08f13e9d093a2e1`, đã nạp lại php-fpm. Người chơi phải tải lại trang (Ctrl+F5) để client nhận giá mới.
Nếu client còn bản cũ (giá 1), server vẫn trừ theo giá mới, còn số điểm trên client sẽ đúng lại khi mở lại cửa hàng.

Thử bằng `ex_cli.php` trên uid 25602 (offline): cộng 20.200 điểm (điểm 5 → 20.205), đổi Ma trượng (77) → 205,
đổi 2 Thủy tinh (83) → 85 và túi có thêm 2 cái, đổi Moria (152, 100.000) → `noPoint`, điểm không đổi.

Đổi giá lần sau:
```
python -c "import zipfile;open('hs.xml','wb').write(zipfile.ZipFile('assets/T9NuoYa/assets/xmls/xmls.txt').read('honor_shop.xml'))"
python docs/honor-shop/set_prices.py hs.xml hs_new.xml          # sửa bảng PRICE trong script trước
python docs/activities-events/xmls_replace.py assets/T9NuoYa/assets/xmls/xmls.txt xmls.new honor_shop.xml=hs_new.xml
```
rồi chép `xmls.new` vào repo, vht-web, vht-logic (`/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`) và sinh lại btstore
từ `hs_new.xml` như trên. Trước khi ghi, kiểm tra md5 ba bản xmls.txt còn giống nhau (các session khác cũng sửa file này).
