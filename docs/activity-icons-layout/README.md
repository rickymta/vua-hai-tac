# Bố trí lại thanh icon hoạt động (góc trên bên phải)

Ngày 2026-12-09. Vá `Main.swf` (client), không đổi xml hay server.

## Yêu cầu
- Hàng 1 là các hoạt động làm hằng ngày, đọc **từ phải sang trái**: Đấu trường, Chế đồ, Tầm bảo, Hàng ngày, Ảnh hồn, All Blue, Impel Down, TN chiến, Haki, Quà online.
- Hàng 2 trở đi là mọi hoạt động còn lại.
- Ngay dưới Đấu trường có một nút để thu gọn/mở rộng toàn bộ icon từ hàng 2 trở đi.

## Thứ tự do code quyết định, không phải xml
`SpecialButtonMediator.getShowButtons()` dựng danh sách nút đang hiện (theo công tắc mở tính năng, theo lịch hoạt động…) theo một thứ tự cố định trong code.
`SpecialButtonModule.showButtons()` xếp danh sách đó từ phải sang trái, hết chiều rộng `Core.stgW - 470` thì xuống hàng (mỗi hàng cao 70 px).
Vì vậy chỉ cần vá `game/modules/mainUI/view/SpecialButtonModule.as` (bản vá ở `ruffle/patches/game/modules/mainUI/view/SpecialButtonModule.as`, bản gốc ở `_backups/activity-icons-layout/SpecialButtonModule.as.orig`).

| Icon | Nút trong code | Tooltip |
|---|---|---|
| Đấu trường | `battleAreaBtn` | ui.35 Đấu trường |
| Chế đồ | `equipmentBtn` | ui.34 Chế tạo trang bị |
| Tầm bảo | `stoneBtn` | ui.33 Tìm báu vật |
| Hàng ngày | `dailyTaskBtn` | ui.32 Nhiệm vụ hàng ngày |
| Ảnh hồn | `btn_soul` | ui.51 |
| All Blue | `btn_AllBlue` | AllBlue |
| Impel Down | `btn_Push` | ui.59 |
| TN chiến | `btn_worldSourcebattle` | ui.37 TNguyên C.hội chiến |
| Haki | `manlyEnterBTN` | ManlyModule.1 Haki |
| Quà online | `btn_daySign` | ui.38 |

Hai icon trước đây nằm ở hàng 1 nay xuống hàng 2:
- **HĐ** (con ốc sên): `activityBtn`, tooltip ui.31 "Hoạt động". Mở bảng danh sách/lịch hoạt động trong ngày (mở tính năng ở bước `step21`).
- **HĐ Thương thành**: `btn_changeGoods`, tooltip ui.56, đổi điểm lấy vật phẩm.

## Cách xếp mới
1. Lấy các nút của hàng 1 theo đúng thứ tự trên, **nút nào đang hiện thì xếp, nút nào chưa mở/không có thì bỏ qua** (các nút sau dồn sang phải). Nếu cửa sổ quá hẹp, hàng 1 vẫn xuống dòng như cũ.
2. Bắt đầu một hàng mới. Ô ngoài cùng bên phải là nút thu gọn, ngay dưới Đấu trường.
3. Mọi nút còn lại xếp tiếp theo thứ tự gốc của `getShowButtons()`, hết chiều rộng thì xuống dòng.

Hoạt động bật/tắt theo lịch (trang admin "Hoạt động", `conf/ActivityRegistry.cfg.php`) vẫn chạy như cũ: mỗi lần mediator gọi `showButtons()` với danh sách mới, bố cục được tính lại theo quy tắc trên.
Nếu không còn nút nào ngoài hàng 1 thì nút thu gọn tự ẩn.

## Nút thu gọn
- Dùng lại hai nút đầu lâu có sẵn trong `UIAsset.swf`: `hideBtnUI` (chữ "Thu") và `openBtnUI` (chữ "Mở"). Tooltip: "Thu gọn" / "Mở rộng".
  Bản gốc có sẵn tính năng ẩn cả thanh icon bằng hai nút này (đặt ở x = -770, cấp 80 mới hiện, cấp 100 mới bấm được). Tính năng đó được thay bằng nút mới, dùng được ở mọi cấp.
- Thu gọn: chỉ còn hàng 1 và nút "Mở". Các nút ở hàng dưới vẫn nằm trong cây hiển thị nhưng `visible = false`, nên không bấm nhầm được.
- Trạng thái được nhớ qua lần tải trang bằng `SharedObject.getLocal("vht_activity_icons", "/")`, khoá `collapsed` (Ruffle lưu vào `localStorage` của trình duyệt).
- Khi mở khoá một tính năng mới mà nút của nó nằm ở hàng dưới (hiệu ứng nút bay vào, `buttonShowPlayMC`), thanh icon tự mở rộng để người chơi thấy nút đó. Hiệu ứng bay vào dùng cùng cách tính vị trí.
- Ảnh gợi ý dưới All Blue (cá chín) và dưới Tầm bảo (NPC) gắn với icon hàng 1, nên vẫn hiện khi thu gọn.

## Lưu ý khi biên dịch bằng FFDec
Lớp nội bộ `PackageSprite` cuối file: trình biên dịch FFDec báo `This class not found` với `super.addChild(...)` / `super.removeChild(...)` trong lớp nội bộ.
Đã thay bằng `addChildAt(param1, numChildren)` và `removeChildAt(getChildIndex(param1))`; `UISprite` không ghi đè các hàm này nên kết quả như cũ.

## Kiểm chứng (Chrome, khung trình duyệt tích hợp, tportal2, 2026-12-09)
- Hàng 1 từ phải sang trái đúng thứ tự yêu cầu; nút "Thu" nằm ngay dưới Đấu trường, tooltip "Thu gọn": `mo-rong.jpg`.
- Bấm "Thu": chỉ còn hàng 1 và nút "Mở" (tooltip "Mở rộng"): `thu-gon.jpg`.
- Tải lại trang: vẫn ở trạng thái thu gọn. Bấm "Mở": các hàng dưới hiện lại.

Main.swf triển khai: `ruffle/patched/rf/Main.swf` → `vht-web:/home/pirate/www/T9NuoYa/rf/Main.swf` (md5 `c51d5b667c78784dbe8c7e3ad245c322`), build từ toàn bộ `ruffle/patches/`.
Bản trước đó: `_backups/activity-icons-layout/Main.swf.before-20261209`.

Bản sao của bản vá (vì `ruffle/` không nằm trong git): `SpecialButtonModule.as` trong thư mục này. Bản dùng để build là `ruffle/patches/game/modules/mainUI/view/SpecialButtonModule.as`.

Cập nhật 22:05: build lại để gộp thêm `game/items/framework/items/Gem.as` (session bảo thạch). Bản đang chạy trên vht-web: md5 `5f78bdf443cde48da58324aa11a21fb9`; bản `c51d5b66` lưu ở `_backups/activity-icons-layout/Main.swf.c51d5b66`.
