# Hình đồng đội quá to trong cửa sổ Đồng đội (Yorki / Moria)

Ngày 2026-12-07.

## Triệu chứng
Mở cửa sổ **Đồng đội** (tab Đ.đội) rồi chọn **Yorki** (htid 10021, "Thuyền trưởng Rumba"). Hình toàn thân của Yorki
quá to: tràn khỏi khung giữa, đè lên danh sách đồng đội, cột trang bị và thanh nút trên cùng.
Hình nằm trên cùng và nhận chuột, nên người chơi không bấm sang đồng đội khác được.

## Nguyên nhân
- Hình ở khung giữa không phải ảnh PNG mà là MovieClip `<atctionId>_stand` trong `assets/battle/<atctionId>.swf`
  (`UrlManager.getHeroModelSWF`, `HeroDataUtil.getHeroModelid` trả về `@atctionId` trong `heroes.xml`).
- Trong `heroes.xml`, Yorki dùng `atctionId="A047"`, tức model **Moria cuồng bạo** (bản khổng lồ, dùng chung với
  htid 30096 và 38152). Khung frame đầu của `A047_stand` rộng **838×579 px**. Đồng đội thường chỉ cỡ 157×183 px
  (trung vị của 443 model mà `heroes.xml` dùng).
- Cửa sổ Đồng đội (`HeroInfoWindowControlersUI`, nằm trong Main.swf) đặt hình bằng `HeroStandAnimationWithToolTip`.
  Lớp này **không có giới hạn kích thước, không có mask**. Lớp anh em `HeroStandAnimation` thì có `MaxWidth`/`MaxHeigh`.
  Vì vậy model lớn hiện đúng kích thước gốc. Asset không hỏng, cũng không phải lỗi Ruffle: đây là thiếu sót của client gốc.
- Không sửa asset, vì `A047.swf` cũng là model dùng trong trận (boss Moria). Thu nhỏ asset sẽ làm boss nhỏ đi trong trận.

## Sửa
Vá lớp `game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip` trong Main.swf
(`ruffle/patches/…/equipList/HeroStandAnimationWithToolTip.as`). Trong `addStandMC()`, sau khi đặt vị trí, nếu là hình đứng
(không phải hoạt cảnh đánh/nộ) thì thu nhỏ đều theo `min(250 / width, 280 / height)` khi hệ số < 1.
Gốc của MovieClip là chân nhân vật, nên hình co về phía chân và vẫn đứng đúng chỗ. Model thường (≤ 250×280) không đổi.

Vì đã vừa khung nên hình không còn đè lên danh sách. Không tắt `mouseEnabled` để giữ tooltip khi rê chuột lên hình.

Lớp này dùng chung cho mọi chỗ hiện hình đứng có tooltip: cửa sổ Đồng đội, HeroInfoModule, Báu vật, Chuyển hồn,
Bộ sưu tập, Phòng thời trang, Đại sảnh danh vọng, ManlyModule… Model to đều được thu nhỏ ở các chỗ đó.

Build và triển khai:
```sh
sh ruffle/build_main.sh                       # → ruffle/patched/rf/Main.swf
docker cp ruffle/patched/rf/Main.swf vht-web:/home/pirate/www/T9NuoYa/rf/Main.swf
```
`rf/Main.swf` được trả về với `Cache-Control: no-cache`: người chơi chỉ cần tải lại trang.
Bản trước khi vá: md5 `f70b8285e3b863fc4aee9c5de1566672`; bản mới: md5 `4ed5b4f909dfc97316a5d56d6ffef554`.

## Quét hàng loạt
`swfbounds.py` đọc các SWF model và tính khung frame đầu của `<model>_stand`. Script tự phân tích SWF,
áp ma trận PlaceObject và đệ quy qua sprite con:
```sh
python docs/hero-image-size/swfbounds.py assets/T9NuoYa/assets/battle out.json
```
Kết quả đối chiếu với `heroes.xml` nằm trong [affected.md](affected.md): 153 tướng vượt 250×280 px, gồm 20 tướng htid
10xxx/11xxx (Yorki, Laboon, Kashigami, Sayo, Dorry, Brogy…), phần còn lại là quái/NPC. Tất cả được bản vá xử lý.
Số đo đã được kiểm lại bằng ảnh FFDec xuất ra: `A047_stand` cho ảnh 838×579, khớp với số script tính.
Lưu ý: số đo tính cả bóng và hào quang. Ví dụ `A301` (Luffy 30466) đo 512×426 vì có vòng lửa.

## Kiểm chứng
Thử trên trình duyệt tích hợp với tài khoản `tportal2` (uid 25602, có Yorki, Igaram, Bách Thú Kaido, Drought Jack).
Main.swf thử được nạp qua thư mục tạm `rf_test/` (đã xoá) bằng cách móc `fetch`.
- Chọn Yorki: Moria nằm gọn giữa hai cột ô trang bị, không đè lên danh sách hay thanh nút.
- Đang chọn Yorki vẫn bấm sang đồng đội thứ 3, 4, 5 được; hình các đồng đội này cũng vừa khung.
