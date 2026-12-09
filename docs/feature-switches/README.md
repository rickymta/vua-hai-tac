# Công tắc tính năng trỏ vào nhiệm vụ không tồn tại (2026-12-10)

btstore `SWITCH` (`rpcfw/data/btstore/SWITCH`) gán mỗi công tắc tính năng cho một nhiệm vụ; công tắc mở khi nhiệm vụ
đạt trạng thái ghi trong bảng (3 = nhận, 4 = xong), hoặc lúc đăng nhập qua `SwitchLogic::fixSwitch()`.
Client chỉ hiện nút/tính năng khi công tắc đã mở (`OpenSwitchEnum.stepNN`). Năm công tắc trỏ vào nhiệm vụ không có
trong `TASKS` nên không bao giờ mở:

| Công tắc | Tính năng (client) | Nhiệm vụ cũ | Server | Xử lý |
|---|---|---|---|---|
| 50 BLOOD | Huyết chiến đến cùng (icon) | 380001 | đã viết lại (`docs/blood-battle/`) | → nhiệm vụ phụ 38106, khi nhận |
| 60 HAKI_MANLY | Haki cho nhân vật chính (nhân vật chính hiện trong danh sách truyền Haki) | 199996 | `haki.convert` có `convertMaster` | → nhiệm vụ 15, khi xong (cùng lúc mở Haki, công tắc 54) |
| 52 BOAT_BATTLE | Tiến công hải quân (`attackOnGeneralsEnterBTN`, `boatbattle.*`) | 510001 | đã viết (`docs/boat-battle/`), chưa đánh trận thật trên trình duyệt | → nhiệm vụ chính 101004, khi xong (`fix_switch_boat.php`); nên khoá lại tới khi thử xong |
| 62 | Khiêu chiến cuối cùng / Mười hai núi (`btn_TwelveMountainBtn`, `twelvemountain.*`) | 620001 | stub: chỉ `getTwelveMountainInfo` | **giữ khoá** |
| 63 ELVES_SYSTEM | Rừng Tinh Linh (nút Tinh linh dưới thanh công cụ, `elvessystem.*`) | 630001 | stub: 2 hàm trả mảng rỗng | **giữ khoá** |

52, 62, 63 để khoá vì mở ra chỉ được nút dẫn vào tính năng không chạy (giống Huyết chiến trước khi viết lại).
Muốn mở thì phải viết server cho từng tính năng trước.

## Sửa công tắc 60
`fix_switch_haki_master.php` (chạy trong vht-logic, rồi `kill -USR2 10` một lần). SWITCH md5 ce505005… → dd410e40…,
bản trước ở `_backups/switch-20261210/SWITCH.before`; `source/` đã đồng bộ.
uid 25600 đã xong nhiệm vụ 15 nên công tắc 60 sẽ được `fixSwitch()` mở ở lần đăng nhập tới (F5).

## 2026-12-10 06:20 — khoá lại công tắc 52
Session Tiến công hải quân đã viết server (`docs/boat-battle/`) và mở 52 → nhiệm vụ 101004, nhưng chưa đánh trọn trận trên
trình duyệt (một lần thử làm lcserver ném exception, các đăng nhập khác bị timeout ~1 phút). Đã đưa 52 về 510001 bằng
`lock_switch_52.php`, nạp lại php-fpm. SWITCH md5 79c27911… → 56dca131…, bản trước `_backups/switch-20261210/SWITCH.before-lock52`.
Mở lại khi đã thử trọn trận trên trình duyệt: chuyển 52 về 101004.
Lưu ý: `BoatBattleLogic`/`BoatBattleConfData` trong `source/` mới hơn container (lọc tướng theo `boatBattle_heroesId`), sẽ vào ở lần build image sau.
