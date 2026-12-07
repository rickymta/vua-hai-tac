# Cửa sổ kết quả Đào vàng: danh sách cuộn cố định (2026-12-08)

Hoạt động "HD đào vàng" (Bản đồ kho báu), nút "Đào vàng lượng lớn".

## Triệu chứng
- Đào nhiều lượt xong, cửa sổ "Nhắc nhở" liệt kê vật phẩm thành một đoạn dài
  ("Mảnh Ace*2, 1 túi lớn Đá Lục Tinh*2, ...") kèm lưới icon. Cửa sổ tràn khỏi màn hình,
  nút X và nút Xác nhận không bấm được.
- Có lần Ruffle crash: `RuntimeError: unreachable`, `alloc::handle_alloc_error` trong
  `WgpuCommandHandler::push_command`.

## Nguyên nhân
Lớp `digtreasuremodule.mvc.view.components.GoodsComp` trong `assets/modules/DigTreasureModule.swf`:
1. Chiều cao cửa sổ = chiều cao đoạn chữ + lưới icon (`setSize(300, ...)`, `_paneBG.setSize(290, _goods.height + 20)`).
   Nền cửa sổ và nền khung là `UISkin` scale-9: mỗi lần `setSize`, `UISkin.resizeBitmap` vẽ lại thành
   một `BitmapData` cao bằng cửa sổ. Cửa sổ càng cao thì càng tốn bộ nhớ.
2. `PopUpCenter.addPopUp` đặt cửa sổ vào giữa màn hình theo `posWidth/posHeight` (= `width/height`).
   Trong Ruffle, phần nội dung của `ScrollPane` đã cuộn khỏi khung (`scrollRect`) vẫn bị tính vào
   `height` của cửa sổ. Do đó cửa sổ bị đẩy lên quá mép trên và nút X văng khỏi màn hình.
   Ngay cả khi dùng một danh sách cuộn cố định mà không sửa điểm này, cửa sổ vẫn nằm hẳn ngoài màn hình,
   chỉ còn thấy lớp phủ tối.
3. `updateData` gỡ nội dung cũ nhưng không `dispose()`, nên các `Slot` cũ bị rò rỉ sau mỗi lần đào.

Server đã gộp vật phẩm theo template (`drop` = {templateId: số lượng}). Một lượt đào 100 lần trả về khoảng 60 loại.

## Sửa (`ruffle/module-patches/DigTreasureModule/.../GoodsComp.as`)
- Cửa sổ cố định 340×~370, nền khung cố định. Dòng tiêu đề vẫn dùng chuỗi `DigTreasure.19` ("Chúc mừng bạn đào được:").
- Danh sách nằm trong `ScrollPane(312, 252)` của game (có thanh cuộn, `scrollRect`, tự ẩn các dòng ngoài khung).
  Mỗi vật phẩm một dòng cao 34 px gồm `Slot` thu nhỏ 0,625 (vẫn có tooltip) và nhãn `Tên × số lượng`.
  Nhãn giữ màu phẩm chất có sẵn trong chuỗi HTML do `ServiceProxy` dựng; ký tự `*` cuối được đổi thành ` × `.
  Mỗi dòng có vùng nhận chuột trong suốt, để lăn chuột ở phần chữ cũng cuộn được danh sách.
- `override get posWidth/posHeight` trả kích thước cố định, nên cửa sổ luôn nằm giữa màn hình và nút X/Xác nhận luôn bấm được.
- Mỗi lần đào mới, `ScrollPane` cũ được `dispose()` (dispose đệ quy các `Slot`).

Build: `sh ruffle/build_module_with_main.sh DigTreasureModule`. Không dùng `build_modules.sh`: lớp kế thừa
`PopUpWindow` sẽ gặp VerifyError #1024. Kết quả `ruffle/patched/modules/DigTreasureModule.swf`
(md5 `6883b0ba5781f78af45f8007b73b4f53`) được chép vào vht-web `/home/pirate/www/T9NuoYa/assets/modules/`
(chủ sở hữu pirate). Dockerfile đã chép cả `ruffle/patched/modules/`, nên lần build image sau tự có bản vá.

## Kiểm chứng (Ruffle trong trình duyệt tích hợp, uid 25602)
- Đào lượng lớn 100 lượt, 2 lần liên tiếp: lần đầu dựng cửa sổ, lần sau đi qua `updateData`.
  Cửa sổ nằm giữa màn hình, kéo thanh cuộn tới cuối danh sách được.
  Nút X và nút Xác nhận đều đóng được cửa sổ. Không crash, console không có lỗi AS3 mới.
- Lăn chuột trong môi trường tự động không cuộn được, kể cả danh sách "Xem bảo bối" có sẵn của game.
  Đây là hạn chế của công cụ điều khiển, không phải của bản vá. Người chơi thật vẫn dùng lăn chuột qua `ScrollPane.onWheel` như các danh sách khác.

## Người chơi cần làm gì
Tải lại trang game (F5). nginx trả `Cache-Control: no-cache` cho SWF, nên không cần thêm tham số cache-busting.
Module chỉ được tải một lần trong mỗi phiên, nên tab đang mở vẫn dùng bản cũ cho tới khi tải lại.
