# Phân loại tài nguyên và cấp thẳng trên trang quản trị — thiết kế ngắn

## Vì sao

Quản trị viên phải gõ tên hoặc mã để tìm trong khoảng 3.200 vật phẩm trộn lẫn, và muốn tặng thú cưỡi hay pet thì phải gửi thư kèm vật phẩm rồi chờ người chơi tự dùng. Người dùng muốn tài nguyên được chia nhóm (trang bị, báu vật, trái ác quỷ, thú cưỡi, pet chính, pet phụ, tài nguyên…) để thao tác nhanh, và muốn có nút cấp thẳng.

## Mục tiêu

1. **Danh mục theo dữ liệu thật của máy chủ.** Loại vật phẩm lấy từ `rpcfw/data/btstore/ITEMS` (trường `type` và khoá trong `use_info`), tên tiếng Việt lấy từ `itemconfig.xml` như hiện nay. Mã có trong XML mà máy chủ không có (145 mã, gồm 130 trái ác quỷ 80001–83080) bị loại khỏi danh mục, và `send_items` từ chối chúng.
2. **Ô chọn vật phẩm chia nhóm** ở tab "Vật phẩm & thư": hàng nút nhóm và ô tìm kiếm trong nhóm đang chọn. Nhóm (theo `type` của máy chủ):
   - Trang bị (1), Báu vật/trang sức (17), Trái ác quỷ (6), Thời trang (16), Thời trang tướng (22)
   - Thú cưỡi (18), Trứng pet chính, Trứng pet phụ (11, tách theo `petEggType` 1/0; chỉ giữ trứng có `use_pet_template_id` tồn tại trong `PET`)
   - Đá quý (2), Đồ tàu (10), Nguyên tố (20), Thẻ bài (3), Mảnh (13), Quà tướng (14), Cá (15)
   - Túi quà (4), Túi ngẫu nhiên (5)
   - Vật phẩm dùng (9), tách nhỏ theo `use_info`: Danh hiệu (`use_title`), Trang trí thú cưỡi (`use_decoration`), Tài nguyên (`use_gold`, `use_belly`, `use_energy`, `use_execution`, `use_domineer`, `use_star_stone`, `use_sea_soul`, `use_element`), Khác
   - Tinh linh (21), có ghi chú "chưa có tác dụng trong game"; Nguyên liệu/khác (12); Nhiệm vụ (8)
3. **Khung "Cấp thẳng"** ở trang chi tiết người chơi, cho năm loại. Chọn từ danh sách, có hộp xác nhận, đọc lại để xác nhận, và ghi một dòng nhật ký như các thao tác khác:
   - **Thú cưỡi:** `RideLogic::addRide($uid, $rideId)`, id 1–36, tên lấy từ vật phẩm thú cưỡi tương ứng. Nếu người chơi đã có thì báo "Người chơi đã có thú cưỡi này".
   - **Trang trí thú cưỡi:** `HorseDecorationLogic::addDecorationId($uid, $id)`, 264 món. Hàm game không chống trùng, nên admin phải kiểm trước.
   - **Pet chính:** `EnPet::hatch($tid)`. **Pet phụ:** `EnCoPet::hatch($tid)`. Cả hai cần phiên người chơi, nên chạy trong `vhtadmin`. Gặp điều kiện chặn thì báo rõ bằng tiếng Việt: chưa xây phòng pet, chưa mở tính năng (switch 16 / 55), hết chỗ.
   - **Danh hiệu:** `EnAchievements::addNewTitle`, id lấy từ `use_title` của vật phẩm danh hiệu.
4. **Thời trang gửi qua thư:** `ItemManager::addItem` gọi `DressLogic::addDressRoom`, mà hàm này đọc uid của phiên. Task đầu tiên kiểm chứng điều này trên tài khoản thử. Nếu đúng là lỗi, thời trang sẽ được tạo trong phiên người chơi qua `vhtadmin`, thay vì tạo trong tiến trình admin.

## Không làm

- Cấp tinh linh: vật phẩm tinh linh chưa có tác dụng, còn tinh linh tự thu hoạch chỉ mua bằng vàng.
- Cấp thẳng trái ác quỷ, báu vật, trang bị, thẻ bài: bản thân vật phẩm là thứ người chơi sở hữu, nên vẫn gửi qua thư.
- Thu hồi thú cưỡi, pet hay danh hiệu đã cấp.
- Sửa dữ liệu btstore, sửa `source/`, build image, nạp lại php-fpm trong `vht-logic`.

## Ràng buộc

- Mọi ràng buộc của trang quản trị vẫn áp dụng: PHP 5.5, không CDN, chữ tiếng Việt có dấu, CSRF, mỗi thao tác ghi đúng một dòng `admin_log`, dữ liệu hiển thị bằng `textContent`, không dùng PDO ghi vào bảng game.
- Giữ nguyên lệnh `python /home/pirate/admin/tools/build_catalog.py` (Python 2.7). Dockerfile thuộc phiên khác nên không được sửa; script có thể tự gọi PHP để giải mã btstore.
- Hàm mới của `vhtadmin` được thêm vào `$ARR_PRIVATE_METHOD` qua `patch-rpcfw.sh` (chạy lại nhiều lần vẫn đúng). Không được sửa `source/`.
- Không nạp lại php-fpm: sửa file PHP có hiệu lực ngay. Đổi `?v=` mỗi lần sửa giao diện.
- Các lần cấp thử trên tài khoản 20400 để lại dấu vết vĩnh viễn (thú cưỡi, pet, danh hiệu), vì không có hàm thu hồi. Test chỉ cấp một lần cho mỗi loại, và với loại đã có thì kiểm thông báo "đã có".

## Các phương án đã cân nhắc

- **A (đã chọn):** danh mục lấy từ btstore của máy chủ; ô chọn chia nhóm; cấp thẳng năm loại; xử lý thời trang. Chính xác, tự loại mã lỗi, và theo kịp khi dữ liệu game đổi (danh mục được sinh lại mỗi lần sync hay build).
- **B:** chia nhóm theo `itemClass` của file client và chặn tay danh sách mã lỗi, chỉ cấp thẳng thú cưỡi và pet. Nhanh hơn, nhưng danh sách chặn tay dễ lệch khi dữ liệu đổi.

## Để người làm tự quyết

- Định dạng JSON của danh mục, và giải mã btstore bằng PHP hay Python.
- Bố cục cụ thể của hàng nút nhóm và khung "Cấp thẳng" (dùng Tabler như các trang khác).
- Cách xác nhận sau khi cấp (đọc lại `t_user_ride`, `t_pet`, `t_copet`, `t_horse_decoration`, danh hiệu qua Dao).
