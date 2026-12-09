# Font chữ client: IBM Plex Sans (2026-12-09)

Người dùng muốn đổi font chữ trong game sang IBM Plex Sans.

## Game chọn font thế nào
- Client gọi font hệ thống theo tên trong `new TextFormat(...)`: Verdana khoảng 300 chỗ, 宋体 75 chỗ, ngoài ra Tahoma, Comic Sans MS, Georgia, Arial, Courier New…
- Trang `ruffle/T9NuoYa_ruffle.html` đặt `deviceFontRenderer: "canvas"`. Ruffle (`web/src/ui/canvas_font_renderer.rs`) vẽ từng ký tự lên OffscreenCanvas với `ctx.font = "<cỡ>px \"<đúng tên font game xin>\""`.

## Đã làm
- Font: gói npm chính thức `@ibm/plex-sans` 2.0.0. Checksum sha512 khớp với registry. Giấy phép SIL OFL 1.1, cho phép đóng gói và phát lại. Lấy `fonts/complete/woff2/IBMPlexSans-Regular.woff2` và `-Bold.woff2`, kèm `IBMPlexSans-LICENSE.txt`, đặt ở `ruffle/fonts/`. Trên server chúng nằm ở `/home/pirate/www/T9NuoYa/fonts/` (vht-web, vht-logic). Dockerfile có thêm dòng `COPY ruffle/fonts/`.
- Trang game: `loadPlexFonts()` tạo `FontFace` Plex Sans (400 và 700) dưới các tên Verdana, Tahoma, tohoma, Arial, Segoe UI, 宋体, SimSun, 新宋体, NSimSun, 黑体, SimHei, 微软雅黑, Microsoft YaHei, Times New Roman, New time roman, Georgia, Comic Sans MS, Noto Sans, _sans, _serif và "IBM Plex Sans". Trang chờ các font này nạp xong (tối đa 5 giây) rồi mới tạo Ruffle player, vì ký tự vẽ trước lúc đó sẽ bị lưu cache bằng font dự phòng (bản vá 0003 giữ cache ký tự). `defaultFonts.sans` có thêm "IBM Plex Sans" ở đầu. Courier New (chữ đơn cách) giữ nguyên.
- Muốn xem lại font cũ để so sánh: thêm `&font=system` vào URL trang game.
- Bản gốc: `_backups/font-plex-20261209/T9NuoYa_ruffle.html.before`.

## Kiểm chứng
- Canvas vẽ "Verdana"/"宋体" ra Plex Sans, đủ dấu tiếng Việt (Ư ư Ơ ơ Đ đ ạ ẵ ỹ ợ ự…), cả thường và đậm.
- Mở trang game: 42 FontFace đều `loaded`, không lỗi console mới. Ruffle chạy tiếp, chữ "Tạo nhân vật" hiện bằng Plex Sans.
- Chưa xem trong một phiên chơi thật. Lúc thử mình dùng sid giả, nên game hiện màn tạo nhân vật; mình không tạo nhân vật nào, `t_user` không có dòng mới.
- Không ảnh hưởng: chữ vẽ sẵn trong ảnh và font nhúng trong SWF.
- nginx trả `.woff2` là `application/octet-stream` (mime.types không có woff2). `FontFace` vẫn nạp được.
