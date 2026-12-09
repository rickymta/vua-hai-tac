# Nhà bếp: xếp món theo cấp từ thấp đến cao (2026-12-09)

Cửa sổ "Nhà bếp" (nấu ăn trên tàu), module `assets/modules/Kitchen.swf`.

## Triệu chứng
- Các món trong 4 trang (9 ô mỗi trang) xếp lộn xộn. Ví dụ trang 4/4 hiện Lv.25, Lv.5, Lv.17, Lv.1, Lv.55, Lv.41, Lv.13, Lv.33, Lv.9.
- Cửa sổ luôn mở ở trang 4/4, dù người chơi chỉ nấu được món ở trang đầu.

## Nguyên nhân
Danh sách món lấy từ `dish.xml` trong `xmls.txt` (36 món, id 1–36, đã xếp theo `makeLevel`). Server chỉ trả tồn kho,
không quyết định thứ tự. Lỗi nằm ở client:
- `XmlManager.dishConf = initXmlToObj(getXml("dish"), "@id")` là một `Object` thường, dùng id làm khoá.
- `KitchenProxy.getCookDishInfo()` duyệt `for each (… in XmlManager.dishConf)`. Flash Player tình cờ duyệt theo thứ tự id,
  còn Ruffle duyệt theo thứ tự băm, nên món bị xáo trộn.
- `getDishIdMax()`/`getNextDishLevel()` cũng duyệt `dishConf` như vậy. Bản gốc chỉ định liệt kê món đã mở khoá cộng một món kế tiếp,
  nhưng trong Ruffle kết quả tuỳ thứ tự băm, và thực tế ra đủ 36 món. `DishListPanel.setDishList` mở ở trang cuối của danh sách
  (`ceil((length-1)/9)`), nên khi danh sách đủ 36 món thì cửa sổ mở ở trang 4, toàn món đang khoá.

## Sửa (`ruffle/module-patches/Kitchen/…`)
Sửa trong module, không đụng Main.swf, `xmls.txt` hay server:
- `kitchen/proxy/KitchenProxy.as`, `getCookDishInfo()`:
  - Liệt kê đủ cả 36 món (đúng như người chơi đang thấy), không còn phụ thuộc `getNextDishLevel()` duyệt theo thứ tự băm.
  - Sắp `_dishStaticData` theo `showLevel` tăng dần, cùng cấp thì theo id (`compareDishByLevel`), trước khi dựng `DishData`.
    Đơn giá (`dishUnitPrice`) và tồn kho (`stock`) tính theo chỉ số của `_dishStaticData` sau khi sắp, nên vẫn khớp từng món.
- `kitchen/view/component/DishListPanel.as`, `setDishList()`: mở ở trang chứa món cấp cao nhất mà người chơi nấu được
  (`level <= cấp nấu`), tối thiểu trang 1.
- Nút Chế biến/Bán gửi `DishItem.id` (= `dishId`), không gửi vị trí ô, nên đổi thứ tự không làm lệch món.
- Bản vá cũ `kitchen/mediator/KitchenMediator.as` (vàng/berry kiểu `Number`) được giữ nguyên và build cùng.

Lý do chọn cách này: sắp ngay lúc dựng danh sách thì không phụ thuộc thứ tự dữ liệu. Sắp lại dòng trong `dish.xml` không có tác dụng,
vì lỗi nằm ở việc duyệt `Object`, không nằm ở thứ tự các dòng xml. Phạm vi sửa chỉ gói trong một module.

Nếu muốn trở lại hành vi gốc (chỉ hiện món đã mở khoá cộng một món kế tiếp), hãy lọc `makeLevel <= cấp của món kế tiếp`,
và tính món kế tiếp bằng cách duyệt `XmlManager.getXml("dish").dish` (có thứ tự) thay cho `dishConf`.

Build (`PY` phải là một lệnh chạy được Python 3; trên Windows dùng một shim gọi `py -3`):
```
sh ruffle/build_module_with_main.sh Kitchen    # ra ruffle/patched/modules/Kitchen.swf
```
Không dùng `build_modules.sh`, vì `KitchenProxy` kế thừa `Proxy` của Main.swf.
Kết quả có md5 `268b652604c7fbddcad6e1fa6cc5cd54`, đã chép vào `/home/pirate/www/T9NuoYa/assets/modules/Kitchen.swf`
trên vht-web và vht-logic (chủ sở hữu pirate, 755). Bản cũ được sao lưu ở `_backups/kitchen-sort/`.
Dockerfile chép `ruffle/patched/modules/`, nên lần build image sau tự có bản vá.

## Kiểm chứng (trình duyệt tích hợp, 127.0.0.1, tportal2 uid 25602)
- tportal2 chưa có phòng bếp. Đã cải tạo tàu lên Griffin Lv.2 và mở các phòng trong game (Nhà bếp Lv.1).
- Cấp nấu 1: cửa sổ mở ở trang 1/4. Các trang 1→4 lần lượt là Lv.1–9, Lv.10–21, Lv.23–39, Lv.41–57, tăng dần, đủ 36 món.
- Chế biến "Bánh bột dừa" (Lv.1): lượt còn 29/30. DB `t_kitchen.va_kitchen_info.stock` ghi `{id:1, num:5}`, đúng món đã bấm.
- Bán: client gửi `kitchen.sell` nhưng server báo `invalid port_id:0`, vì tportal2 chưa vào cảng nào.
  Đây là trạng thái sẵn có của tài khoản thử, không liên quan bản vá. Nút Bán dùng cùng `DishItem.id` như nút Chế biến.

## Người chơi cần làm gì
Tải lại trang game (F5). Module chỉ được tải một lần mỗi phiên.
