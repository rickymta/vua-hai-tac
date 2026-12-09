# Việt hoá vật phẩm còn sót chữ Trung (2026-12-09)

Tiếp nối [docs/devil-fruit-vi](../devil-fruit-vi/README.md), phần đó đã làm trái ác quỷ (itemClass 8), fuse và buffer. Đợt này quét **mọi vật phẩm còn lại** trong `itemconfig.xml` của `assets/T9NuoYa/assets/xmls/xmls.txt`.

## Kết quả

- 154 vật phẩm, 294 giá trị được dịch: 132 `name`, 145 `info`, 15 `mist_dem1..3`, 2 `skillName`. Chi tiết từng dòng ở [report.tsv](report.tsv) (id, thuộc tính, gốc, bản dịch).
- Sau khi dịch, trong itemconfig không còn chữ Hán, trừ hai chỗ:
  - Ký hiệu `卍` trong bộ "卍-Vô ngôn" (id 117022…187022). Đây là ký hiệu trang trí có sẵn.
  - Một dòng chú thích XML `<!--<item tepmlateID="模板ID">…-->`, không hiển thị trong game.
- md5 `xmls.txt`: `4805e17a…` (bản đã có thay đổi bảo thạch của session Bảo thạch) → **`a4350d8b9fc38f17bd8076124a0985a3`**.
  - Ba nơi giống nhau: repo, `vht-web` và `vht-logic` (`/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`, chủ sở hữu pirate:pirate).
  - Bản trước khi ghi: `_backups/item-vi-20261209/xmls.txt.4805e17a`.
- Chỉ entry `itemconfig.xml` của zip thay đổi; 430 entry còn lại được chép nguyên byte. Chỉ chữ trong name/info/mist_dem/skillName thay đổi; mọi thuộc tính khác giữ nguyên (đã kiểm từng dòng).
- Không đổi btstore, không cần nạp lại php-fpm, không build lại image.

## Nhóm vật phẩm đã dịch

| Nhóm | id | Cách đặt tên (theo tên đang có trong game) |
|---|---|---|
| Danh hiệu (class 6) | 75176–75206 | `Dùng xong sẽ được danh hiệu “X”, thông qua HĐ nhận được.(T.tính T.bị: SM+…, VC+…. T.tính chưa t.bị: …)`, giống 75010/75011 |
| Bảo thạch 8 sao (class 3) | 177020–177050, 400050–400056 | `K.cương tâm Hỗn độn/Duệ trí/Thánh ca`, `K.cương Phá vực/Thiên độ/Long uy/Thánh thuẫn/Thiên phạt/Hư không/Mộ quang`, `K.cương Phá`; mô tả `Tăng 1 cấp sẽ tăng TC 1%\nTăng 1 cấp sẽ tăng TC 100`, giống 40071–40077 |
| Trang bị Thiên Sứ cải tiến (class 2) | 177011–177017 | Mô tả lấy từ bộ Thiên sứ gốc (12501, 13501, 15501…) |
| Bộ Tinh Linh +500 và mảnh (class 2/11) | 400027–400049 | `Súng bắn tỉa / Nhẫn / Gậy chỉ huy / Kim giáp / Khắc quan / Phi phong / Dây chuyền Tinh Linh`; `1 phần trong trang bị [Sáng Thế], Thanh Long`; `Thu thập đủ 50 mảnh … có thể hợp thành Lv95 …` |
| Túi chọn (class 6) | 79122–79144 | Tên vật phẩm bên trong lấy đúng tên đang có: Mảnh Xe Cẩu Chopper, Mảnh Hoe, Mảnh Fenrisulfr, Vịt Karoo, Tàu máy Merry, Vedona, Draco, Liselle… |
| Vật phẩm dùng | 400017–400035, 79010, 79128, 92000, 706165 | Eustass Kid, Điểm Haki, Moria Cuồng Bạo, Sắc màu Vũ Trang/Quan Sát, Râu Trắng Ma Hóa, Chỉ dẫn Hải Vương… |
| Thú cưỡi (class 17) | 7000063–7000066 | Phần chỉ số: `VC+3000, TC+3000, MC+3000, VP+…, TCP+…, MP+…, S.mệnh+…` |
| Pet (class 9) | 110223–110230, 810085/6 | `Thiên phú: +0.6% VC, … +5000 Lôi công, +0.01 mọi thiên phú, tiến hóa có thể lĩnh ngộ 20 KN, nhiều nhất có 18 KN, giới hạn cấp KN: lv.28` |
| Trang phục đồng đội (class 21) | 1110001–1110005 | mist_dem: `VC+2%, TC+2%…`, `Miễn s.thương đánh thường+5%`, `Đánh nộ có tỉ lệ hạ gục mục tiêu ngay lập tức` |
| Cầu nguyên tố (class 19) | 91009, 91010 | skillName: Kiên Cường, Hồi Phục |

## Cách làm lại

```
py -3 docs/item-vi/translate_items.py <xmls.txt vào> <xmls.txt ra> --report r.tsv
```

- Script sửa theo vị trí từng thẻ `<item>`, không tra theo id, vì itemconfig có id trùng.
- Nó dừng (exit 1) và in `CHUA DICH` nếu còn giá trị chữ Hán chưa có bản dịch, hoặc nếu bản dịch làm mất một con số của bản gốc.
- Chạy lại trên bản đã dịch thì không đổi gì.
- Nếu session khác ghi `xmls.txt` sau đó, chạy lại script trên bản mới nhất rồi so md5 trước khi chép đè.

## Kiểm tra

- Quét lại itemconfig sau khi ghi: chỉ còn `卍` và dòng chú thích (xem trên).
- Session nâng cấp trái sau đó ghi bản `1147769f` (chỉ đổi 81123). Đã quét lại bản này: vẫn giữ đủ bản dịch.
- Trong game, tportal1 (uid 25601), thư "Thử vật phẩm Việt hoá" gửi bằng `MailSender::send`. Rê chuột tệp đính kèm:
  - 110223 Chim hồng hạc (dòng thiên phú),
  - 400036 Súng bắn tỉa Tinh Linh+500,
  - 79125 Túi chọn thời trang (mô tả dài nhất),
  - 75176 Phòng Ngự Tuyệt Đối (danh hiệu),
  - 177020 K.cương tâm Hỗn độn (`
` xuống dòng đúng).

  Cả năm đều toàn tiếng Việt và nằm gọn trong khung game. Thư chưa nhận, đã thoát game.
