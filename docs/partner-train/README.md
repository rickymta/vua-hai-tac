# Huấn luyện partner không hiện đồng đội đang luyện

Ngày 2026-12-07. Đây là lỗi trong mục "Lỗi đã biết" ở trang chủ: "Màn Huấn luyện có thể không hiện đồng đội đang huấn luyện".

## Triệu chứng

Mở Đồng đội → H.luyện. Cột trái có đồng đội và dòng "Số ô H.luyện" vẫn đúng (ví dụ 10/10), nhưng khung "P.Huấn luyện" chỉ hiện nền của một ô.
Khung "Tăng tốc" bên dưới cũng trống (C.tích cần, Nhận Exp không có số).
Lỗi chỉ xảy ra khi có đồng đội luyện ở chế độ 8 ("Kuja"/"九蛇训练"). Đồng đội luyện chế độ 1–7 hiện bình thường.

Lỗi trong console Ruffle (tái hiện trên nhân vật thử, xem dưới):

```
TypeError: Error #1010: A term is undefined and has no properties. (accessing field: split)
  at game.rooms.framework.rooms::TrainRoom/getTrainModelNameByModel()
  at game.data.group::TrainingHeroData/getCurTrainModelName()
  at partner.mvc.view::HeroTrainingPosition/setData()
  at partner.mvc.view::HeroTrainingPane/refreshPageData()
  ...
```

## Nguyên nhân

Bảng chế độ luyện của server và của client không khớp ở chế độ 8:

| Nơi | Giá trị hệ số chế độ 8 |
|---|---|
| server, btstore `TRAIN_ROOM.train_lv_ratio[7]` (file gốc 2020) | 2099999999 |
| client, `xmls.txt` → `train_room.xml` (client không dùng file này cho phòng luyện) | 2099999999 |
| client, `xmls.txt` → `roomconfig.xml` `<expRate_pergrade>` (client đọc file này) | **50000** |

- `TrainLogic::startTrain` lưu `train_mode = train_lv_ratio[mode] / 10000`, tức 209999.9999 với chế độ 8, và `train.getUserTrainInfo` trả nguyên giá trị này khi đăng nhập.
- Client lấy mẫu phòng từ `XmlManager.room = getXml("roomconfig")`, không lấy từ `train_room.xml`.
- `TrainRoom.getTrainModelByTrainRate(train_mode)` so `train_mode * 10000` với từng giá trị của `expRate_pergrade` và không tìm thấy 2099999999 nên trả 0.
- `getTrainModelNameByModel(0)` duyệt hết mảng tên rồi gọi `split` trên `undefined`, ném lỗi #1010.
- `HeroTrainingPane.refreshPageData` vẽ 3 ô mỗi trang; lỗi ở ô chế độ 8 đầu tiên làm dừng cả vòng lặp, nên các ô sau và phần Tăng tốc (`freshHeroRapidData` chạy sau `freshHeroTrainingList`) không được vẽ.

Server không có lỗi: `train.getUserTrainInfo` trả `err:ok`, dữ liệu `va_train_info` hợp lệ, double được mã hoá AMF big-endian đúng.
Với người dùng (uid 25600) cả 9 đồng đội đều luyện chế độ 8, nên ô đầu tiên đã hỏng và khung giữa trống.

## Cách sửa

Đồng bộ client theo server, vì server là nguồn chuẩn và tác giả bản đóng gói đã cố ý đặt chế độ 8 "siêu tốc" (`train_room.xml` cũng ghi 2099999999):
trong `roomconfig.xml` đổi `expRate_pergrade` từ `10000,12000,15000,20000,25000,30000,40000,50000` thành `...,40000,2099999999`.

- Script: `docs/partner-train/sync_roomconfig_train_rate.py <xmls.txt vào> <xmls.txt ra> [hệ số]`.
  Script chỉ ghi lại entry `roomconfig.xml` trong zip, các entry khác giữ nguyên từng byte (cùng cách với `docs/client-missing-titles/add_missing_items.py`).
- Đã áp vào `assets/T9NuoYa/assets/xmls/xmls.txt` (md5 sau khi sửa `1e1e102b4ccc0eb901cd083aabf2b4a9`) và chép vào `vht-web:/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`.
  `xmls.txt` bị `.gitignore` bỏ qua, image vht-web lấy file từ `assets/` khi build lại.
- Không cần sửa server, không cần nạp lại php-fpm, không đụng dữ liệu người chơi.
  Người chơi chỉ cần tải lại trang game (client luôn kiểm tra lại `xmls.txt` mỗi lần tải).
- Các cột khác của bảng chế độ luyện trong `roomconfig.xml` (`gold__pergrade`, `trainTimes`, `trainTime_bellyAndGold`, tên chế độ) đã khớp với btstore.

Hệ quả của chế độ 8 vẫn như thiết kế của server: phòng luyện cấp 50 cộng khoảng 840 triệu exp mỗi phút, nên đồng đội lên ngay bằng cấp nhân vật chính.
Lúc đó server không cho tăng tốc (đồng đội không được vượt cấp nhân vật chính), đây là luật gốc của game.
Ô chọn chế độ hiện tỉ lệ chế độ 8 là 20999999.99%.

## Kiểm chứng

Nhân vật thử: tài khoản tportal2 (`docs/portal-test-accounts.md`), uid 25602, tạo ngày 2026-12-07 trên `http://127.0.0.1/` (để không đụng phiên tportal1 ở `localhost`).
Dữ liệu dựng bằng CLI harness lúc nhân vật offline, qua module `console` của game: `open(0)`, `vip(12)`, `hero('recruit', ...)`, cấp phòng luyện 50, `TrainLogic::train(hid, 1|8, 6)`.

- Trước khi sửa: ô 1 (Igaram, chế độ 1) hiện, ô 2 (Yorki, chế độ 8) ném lỗi #1010 như trên, khung Tăng tốc trống.
- Sau khi sửa: cả hai ô hiện ("Loại hình: Kuja" cho Yorki), khung Tăng tốc có số, console không còn lỗi.
- Tăng tốc: chọn Igaram, bấm "Tăng tốc" → `train.rapid err:ok`, exp 0 → 158400; "Tăng tốc 10 lần" → `train.rapidByTimes err:ok`, Lv.30 → Lv.35, CD tăng tương ứng.
