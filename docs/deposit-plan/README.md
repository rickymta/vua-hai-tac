# Quỹ Hải Tặc (depositPlan): sửa lỗi và giao diện, 2026-12-06

## Lỗi đã tìm thấy

**Máy chủ** (`rpcfw/module/depositplan`, `data/btstore/FOUNDATION`)

1. **Bảng giá máy chủ khác client.** `btstore/FOUNDATION` vẫn là bảng cũ: giá 300/600/1000 vàng, trả 360/810/1500, VIP 1/3/5.
   Client (`foundation.xml` trong `xmls.txt`) hiện giá 100000/200000/500000, trả 120000/270000/750000, VIP 6/9/12.
   Hậu quả: mua 1 suất máy chủ chỉ trừ 300 vàng nhưng client trừ 100000 trên màn hình; lĩnh thì được 360 thay vì 120000.
   → Tạo lại `FOUNDATION` từ `foundation.xml` (cùng định dạng serialize).
2. **Lĩnh nhiều lần.** `receivePrize` cộng lại mọi kỳ đã tới hạn mỗi lần bấm, không trừ các kỳ đã lĩnh.
   → Chỉ trả các kỳ có chỉ số ≥ `reward` (số kỳ đã lĩnh).
3. **Mốc tính ngày cố định 2017-10-25.** Mọi suất mua đều có `time` = 2017-10-25 10:00, nên mua xong là lĩnh hết ngay (lời 20–50% tức thì).
   HĐ trong `layIn.xml` kéo tới 2099, nên quy tắc gốc "tính từ khi HĐ kết thúc" cũng không dùng được.
   → `time` = lúc mua: lĩnh ngay đợt đầu, sau đó mỗi 5 ngày một đợt, đủ 20 ngày.
4. **Không kiểm tra gì khi mua.** Không kiểm loại quỹ, số suất (âm/0), VIP, giới hạn 10 suất, thời gian HĐ, đủ vàng.
   → Thêm đủ các kiểm tra; giới hạn và thời gian HĐ đặt trong `conf/DepositPlan.cfg.php` (khớp `layIn.xml`).
5. `getDepositPlanInfo` lần đầu gọi `DepositPlanDao::get` với tham số sai sau khi chèn bản ghi mặc định → trả `array()`.

Số ngày trên máy chủ giờ tính giống client: `floor((now - time) / 86400)`.

Các suất cũ (mua trước bản sửa, `time` = 2017) giữ nguyên dữ liệu; những suất chưa lĩnh sẽ lĩnh theo bảng giá mới
(đúng con số client đã hiện khi họ mua, dù máy chủ khi đó chỉ trừ giá cũ 300/1000 vàng). Không kể nhân vật thử 25601,
có 13 nhân vật đang có suất chưa lĩnh kỳ nào: 11 nhân vật (20816, 20817, 20820–20823, 20844, 21201, 21202, 21204, 21402)
mỗi người 10 × Doflamingo (lĩnh được 7,5 triệu vàng), uid 25200 có 1 × Doflamingo, uid 25600 có 1 × Chopper và 9 × Doflamingo.
Nếu muốn họ chỉ được hoàn theo bảng giá cũ thì phải sửa riêng các suất có `time` = 1508896800.

**Client** (`DepositPlanModule.swf`)

- Số tiền hiện đầy đủ (100000, 750000), câu tiếng Việt dài hơn tiếng Trung nên tràn khỏi thẻ quỹ.
- Đoạn "Điều cần biết" 3 dòng chữ 12px đè lên dòng "T.gian HĐ"; nhãn "Điều cần biết:" đè lên chữ "1.".
- Dòng thời gian HĐ dạng "ngày 01 tháng 10 năm2022 10:00:00~…" đè lên "Đã mua 0/10 suất".
- Câu xác nhận lĩnh vàng tràn khỏi hộp thoại.

## Đã sửa

| File | Nội dung |
|---|---|
| `source/home/pirate/rpcfw/module/depositplan/DepositPlan.class.php` | Lỗi 2–5 ở trên |
| `source/home/pirate/rpcfw/conf/DepositPlan.cfg.php` | `BUY_START`, `BUY_END`, `MAX_NUM` |
| `source/home/pirate/rpcfw/data/btstore/FOUNDATION` | Tạo lại từ `foundation.xml` (lỗi 1) |
| `ruffle/module-patches/DepositPlanModule/…/view/utils/GL.as` | Chuỗi chữ ngắn gọn; `GL.num()` định dạng 100k / 2,7tr / 2,1tỷ (dùng `ChineseString.numShort` của Main nếu có); `GL.returnInfo()` dựng câu chu kỳ trả lãi; định dạng ngày `01/10/2022 10:00` |
| `…/view/components/DepositPlanComp.as` | Chữ 11px, đặt "Điều cần biết" sau nhãn, rộng tới nút bên phải; căn phải "Đã mua x/10 suất" |
| `…/view/components/FundComp.as` | Chữ 11px, tự xuống dòng trong bề rộng thẻ, số gọn |
| `…/view/components/SendComp.as` | Số gọn; số vàng gửi đi tính bằng `số suất × giá` thay vì đọc lại chữ trên nhãn |
| `…/view/components/DetailComp.as`, `HadFundComp.as`, `ReturnGoldComp.as` | Số gọn, câu chu kỳ trả lãi mới |
| `ruffle/swf_abc.py`, `ruffle/build_module_with_main.sh` | Công cụ build module (xem dưới) |

## Build module: phải dùng `build_module_with_main.sh`

`ruffle/build_modules.sh` cho FFDec biên dịch lại lớp ngay trên SWF của module. Lớp nào có lớp cha nằm ở Main.swf
(PopUpWindow, Proxy, PirateMediator…) thì FFDec không thấy lớp cha và sinh script initializer sai.
Ruffle báo `VerifyError: Error #1024: Stack underflow occurred` khi nạp lớp, và màn hình kẹt ở "Đang tải T.nguyên 100%".
`build_module_with_main.sh` đặt tạm khối ABC của Main.swf trước khối ABC của module, biên dịch trên file ghép,
rồi chỉ lấy lại khối ABC của module:

```
sh ruffle/build_module_with_main.sh DepositPlanModule    # ra ruffle/patched/modules/DepositPlanModule.swf
```

## Triển khai (nóng, không build image)

- `vht-logic`: `docker cp` 3 file máy chủ vào `/home/pirate/rpcfw/...`, `chown 500:500`, xoá `data/btscache/FOUNDATION.php`
  nếu có, `kill -USR2 <pid master php-fpm>`.
- `vht-web` và `vht-logic`: `ruffle/patched/modules/DepositPlanModule.swf` → `/home/pirate/www/T9NuoYa/assets/modules/`.

Image Docker chỉ cần build lại nếu muốn bản sửa có sẵn khi tạo container mới: 3 file máy chủ trên và
`DepositPlanModule.swf` (thay `assets/T9NuoYa/assets/modules/DepositPlanModule.swf` gốc bằng bản trong `ruffle/patched/modules/`).

Sao lưu bản gốc: `_backups/depositplan-20261206-*`.

## Ảnh

- `before-main.jpg`: trước khi sửa (chữ tràn và chồng nhau).
- `after-main.jpg`, `after-buy-dialog.jpg`, `after-my-funds-received.jpg`, `after-detail.jpg`: sau khi sửa.

## 2026-12-09: trình duyệt vẫn hiện bản gốc (bộ nhớ đệm cũ)

Người dùng gửi ảnh cửa sổ Quỹ Hải Tặc vẫn tràn chữ như bản gốc ("Mỗi suất 100000 vàng… nhận120000vàng!"),
dù vht-web đang phục vụ đúng bản vá (md5 `ea228f38…`, khớp `ruffle/patched/modules/DepositPlanModule.swf`).

**Nguyên nhân.** Trước 21:34 ngày 06/12, nginx cổng 80 không gửi `Cache-Control` cho SWF, chỉ có `Last-Modified`
từ 2013–2016. Trình duyệt tự cho file một thời hạn heuristic (khoảng 10% tuổi file, tức hơn một năm) và trong thời gian đó
không hỏi lại máy chủ. Header `no-cache` thêm sau đó chỉ áp cho bản lưu mới. Log nginx: hôm 09/12, Chrome của người dùng
gửi 304 cho nhiều module nhưng không có một request nào cho `DepositPlanModule.swf`. Lỗi này không riêng Quỹ Hải Tặc:
mọi module đã vá mà trình duyệt lưu trước 06/12 đều có thể đang hiện bản cũ.

**Sửa.** `ruffle/T9NuoYa_ruffle.html` móc `window.fetch` (Ruffle tải file qua hàm này). Với đúng những đường dẫn nginx
đánh dấu `no-cache` (`rf/Main.swf`, `assets/modules/*.swf`, `assets/xmls/`), request được gửi với `cache: "no-cache"`,
nên trình duyệt luôn hỏi lại máy chủ: file không đổi thì nhận 304 không có thân, file đã vá thì tải bản mới.
Bản thân trang HTML vẫn được kiểm tra lại mỗi lần vào game (log: 304), nên người chơi chỉ cần tải lại trang là nhận móc mới.
Không cần xoá cache trình duyệt.

Triển khai: chép `ruffle/T9NuoYa_ruffle.html` vào `/home/pirate/www/T9NuoYa/` của vht-web và vht-logic
(md5 `cbb9a1c4…`). Bản cũ sao lưu ở `_backups/ruffle-html-revalidate-20261209/`. `docker/Dockerfile` đã `COPY` file này,
nên lần build image sau sẽ có sẵn. Module Quỹ Hải Tặc không đổi.

Kiểm chứng bằng tportal2: trang game có móc `fetch`. Các module đã lưu trả 304. Cửa sổ Quỹ Hải Tặc hiện bản vá, mọi chữ nằm trong khung
(3 dòng "Điều cần biết", dòng "T.gian HĐ … Đã mua 0/10 suất", 3 dòng mô tả dưới thẻ quỹ "Mỗi suất 100k vàng, sau 20 ngày nhận tổng 120k vàng!").
