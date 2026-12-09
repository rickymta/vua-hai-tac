# Cẩm nang hải tặc hiện sai mốc mở tính năng (2026-12-10)

Panel "Cẩm nang hải tặc" ở góc phải dưới thành phố hiện "Lv.xx sẽ mở …". Có lúc nó hiện "Tạm thời chưa mở tính năng", có lúc hiện mốc không khớp thực tế.

## Cách client chọn mốc
Code ở `Main/scripts/game/xmlParsers/valuableBook/ValuableBookManager.as` và `game/modules/mainUI/mediator/ValuableBookMediator.as`. Dữ liệu lấy từ `valuablebook.xml` trong `xmls.txt`, mỗi mốc có `nodeId` = số công tắc.

`getNextNodeTips(allOpenStep)` duyệt danh sách mốc **theo thứ tự trong xml**:
1. Tìm mốc *cuối cùng* đã mở.
2. Hiện `openTips` của mốc ngay sau nó.
3. Nếu mốc cuối danh sách đã mở thì hiện `valueBook.8` "Tạm thời chưa mở tính năng".
4. Khi mọi mốc đều mở thì panel ẩn.

Vì vậy thứ tự trong xml phải trùng với thứ tự mở thật.

## Nguyên nhân
Thứ tự mở thật lấy từ btstore `SWITCH` (công tắc → nhiệm vụ, trạng thái), rồi lần ngược chuỗi tiền đề trong `TASKS` (`condition[8]` là nhiệm vụ trước, `condition[1]` là cấp). Đối chiếu với xml:

| Mốc | Xml cũ | Thực tế |
|---|---|---|
| 54 Hệ thống Haki | Lv.101, gần cuối | nhiệm vụ 15 (đầu game) |
| 60 Haki NV chính | Lv.120, **cuối danh sách** | nhiệm vụ 15 (`docs/feature-switches`) |
| 19 Đấu trường | Lv.14 | nhận nhiệm vụ 16 (đầu game) |
| 63 Tinh linh | Lv.111 | nhiệm vụ 33001, Lv.70 (session Rừng Tinh Linh vừa đổi) |
| 52 Tấn công Thủy Đội | Lv.99 | nhiệm vụ 101004, Lv.148 (session Tiến công hải quân vừa đổi) |

Hệ quả:
- Mốc 60 nằm cuối và mở ngay từ đầu game, nên ai cũng rơi vào "Tạm thời chưa mở tính năng".
- Trước khi sửa công tắc 60, mốc 54 mở sớm, nên panel nhảy tới mốc kế là "Lv.102 Hải Hồn" dù nhân vật mới Lv.88.

Các mốc khác khớp cấp với xml.

## Sửa (chỉ dữ liệu, không vá Main.swf)
`fix_valuablebook.py <xmls.txt vào> <xmls.txt ra>` chỉ thay `valuablebook.xml` và giữ nguyên 430 entry còn lại. Nó làm hai việc:
- Sắp 49 mốc theo độ sâu chuỗi nhiệm vụ: 54, 60, 19 lên đầu; 63 về sau 55 (Lv.70); 52 xuống cuối (Lv.148).
- Sửa `openTips`/`descText` cho 54, 60, 19 (Lv.1, tên nhiệm vụ "Bắt đầu thám hiểm" / "Tàu chiến bốc cháy"), 63 (Lv.70, "Thần binh tập kết") và 52 (Lv.148, "Nghênh đón chính diện 3 Đại tướng").

Không xoá mốc nào, vì cửa sổ Cẩm nang dùng chính danh sách này để lĩnh thưởng (`SWITCH_REWARD`). Hải Hồn (56, Lv.102) giữ lại: server đầy đủ, xem `docs/sea-soul/`.

Kết quả với nhân vật Lv.88 (đã qua 51): panel hiện "Lv.90 AllBlue thu thập".

Triển khai 06:02: xmls.txt md5 4b87fd68… → **38f7843a…**. Repo, vht-web và vht-logic đã đồng bộ. Người chơi cần F5.

## Lưu ý
- Công tắc 52/62/63 còn đang được các session Tiến công hải quân / Khiêu chiến cuối cùng / Rừng Tinh Linh chỉnh. Nếu họ đổi nhiệm vụ lần nữa, chạy lại phép đối chiếu: script PHP đọc `SWITCH` + `TASKS` trong vht-logic bằng `/home/pirate/programs/php/bin/php`, lần ngược `condition[8]`. Sau đó sửa `ORDER`/`EDITS` trong script, chạy trên bản xmls.txt mới nhất.
- Mốc 50 (Huyết chiến) mở khi *nhận* nhiệm vụ phụ 38106. Ai không nhận thì panel bỏ qua mốc này và hiện mốc kế, đây là hành vi chấp nhận được.
- Chưa kiểm server của mốc 58 (Thay thế trận hình) và 61 (Nguyên tố): giữ nguyên như xml gốc.
