# Túi đồ và kho: 20 trang

Yêu cầu: mở rộng túi đồ và kho tới 20 trang, rồi mở hết số ô đó cho nhân vật của người dùng (uid 25600 "Duyên").

## Trước khi sửa
| | Ô mỗi trang | Server tối đa | Ô mặc định | Client hiện được |
|---|---|---|---|---|
| Túi đồ (`BagPanel`) | 30 (6×5) | 360 | 300 | 10 trang = 300 ô (hai hàng nút 1–5 và 6–10) |
| Kho (`DepotBagPanel`) | **42 (6×7)** | 360 | 300 | 5 trang = 210 ô |

Kho có trang 42 ô chứ không phải 30, nên 20 trang kho là 840 ô. Trước khi sửa, kho của uid 25600 có 223 món đồ,
nên 13 món nằm ở ô 211–223 không xem được trong game.

## Server (`source/home/pirate/rpcfw`, đã chép vào vht-logic)
- `conf/Bag.cfg.php`: `USER_BAG_GRID_NUM` 360 → **600**, `DEPOT_BAG_GRID_NUM` 360 → **840**. Ô mặc định vẫn là 300 (`BAG_UNLOCK_GID_START`).
  Đây là file .php nên có hiệu lực ngay, không cần nạp lại php-fpm.
  Mã ô túi 1–600, kho 3000001–3000840, không chồng lên túi tạm (1000001) hay túi nhiệm vụ (2000001).
  Các chỗ dùng hai hằng này đều tự theo giá trị mới:
  `bagInfo` (gửi `user_bag_grid_num` / `depot_bag_grid_num` cho client), `openGrid*` (kiểm trần), `__addItem`
  (thêm đồ, chuyển túi↔kho), `__arrange` (sắp xếp, chỉ duyệt ô đã mở).
  Thành tựu `BAG_GRID_NUM` (214) chỉ so số ô với ngưỡng.
  `ItemStore::getItems` tự chia lô 100, nên nạp 1440 ô không vướng giới hạn `IN` của CData.
- `module/bag/Bag.class.php`: thêm `Bag::openGridsTo($user_total, $depot_total)`. Hàm mở miễn phí ô túi và ô kho tới số cho trước
  (không vượt trần), ghi bằng `update()` (CData qua dataproxy) và cập nhật phiên.
  Hàm không nằm trong `ARR_PUBLIC_METHOD`, nên client không gọi được.
- `admin/rpcfw/module/vhtadmin/VhtAdmin.class.php`: thêm `vhtadmin.openBagGrids(uid, userTotal, depotTotal)`. Hàm này gọi `openGridsTo` trong
  luồng của người chơi qua cổng private của lcserver: người chơi đang online thì dùng túi trong phiên, offline thì đọc `t_bag`.
  `admin/tools/patch-rpcfw.sh` khai báo thêm hàm này là private; `admin/tests/http/vhtadmin_private_test.sh` kiểm đủ 8 hàm.

Mở ô cho một nhân vật (trong vht-logic, user pirate):
```php
require '/home/pirate/admin/lib/Rpcfw.php'; require '/home/pirate/admin/lib/GameWrite.php';
GameWrite::callAdmin($uid, 'openBagGrids', array(600, 840));   // bất đồng bộ; xem rpc.log "vhtadmin.openBagGrids"
```
Đã chạy cho 25600, 25601 và 25602 (2026-12-09). Cả ba có 600 ô túi và 840 ô kho trong `t_bag_0`.
25600 lúc đó đang online, nên gọi qua lcserver chứ không ghi SQL. Client đang mở chỉ thấy số ô mới sau khi tải lại trang (F5),
vì `bagInfo` chỉ gửi lúc đăng nhập.

## Client (`ruffle/patches/game/modules/bag/`, build vào `rf/Main.swf`)
Mỗi cửa sổ giữ 5 nút trang. Nhãn của 5 nút đổi theo nhóm trang: 1–5, 6–10, 11–15, 16–20.
Hai mũi tên ◀ ▶ ở hai đầu hàng nút chuyển sang trang đầu của nhóm trước hoặc sau.
Mũi tên mờ khi đang ở nhóm đầu hoặc nhóm cuối, và ẩn khi chỉ có một nhóm (ví dụ túi tạm ít đồ).
Số trang hiện ra = ô đã mở + 1, nên trang kế tiếp có ô khoá để mua thêm. Số trang tối đa = `maxGrids` ÷ số ô mỗi trang (20).

Khi đang kéo một món đồ, rê chuột vào mũi tên cũng chuyển nhóm, mỗi lần một nhóm, cách nhau tối thiểu 0,6 s.
Cách này giống cách rê qua nút trang đã có sẵn trong game, nhờ đó kéo được đồ từ trang 1 sang trang 20 trong cùng cửa sổ.

| Lớp | Sửa gì |
|---|---|
| `ui/BagPanel.as` | Bỏ hàng nút 6–10 cũ (`bagListNow` giữ mảng rỗng). Nút trang rộng 52 px, cách nhau 53 px, đặt từ x=26. Mũi tên trái ở x=0, phải ở x=294. Thêm `pageGroup`, `setPageGroup()`, `PAGE_BUTTONS`. Mũi tên được kích hoạt khi kéo đồ qua (trong `dragHandler` OVER). |
| `mediator/BagMediator.as` | Trang được chọn là chỉ số 0..19; nút được chọn là `index % 5` trong nhóm `index / 5`. `showBagPageButton` giới hạn số trang theo `maxGrids` và bật/tắt mũi tên. (Giữ bản vá cũ `freshCurrentGold(Number)`.) |
| `ui/DepotBagPanel.as` | Tương tự (nút từ x=28, mũi tên ở x=2 và x=297). Lớp này giờ implements `IDropable` để nhận rê qua mũi tên khi kéo đồ. Thả đồ ra nền cửa sổ kho thì huỷ kéo, giống túi đồ. |
| `mediator/DepotMediator.as` | Như `BagMediator` cho trang 42 ô; tối đa 840 ÷ 42 = 20 trang. |

Build: `sh ruffle/build_main.sh` → `ruffle/patched/rf/Main.swf`, md5 `0468164f2d6b3ba61b772de256ce6180`, đã chép vào
`vht-web:/home/pirate/www/T9NuoYa/rf/Main.swf`, md5 trùng khớp. Bản trước: `_backups/bag-20-pages-20261209/Main.swf.before`.

## Kiểm chứng (Chrome, trình duyệt tích hợp, tportal1 uid 25601)
- Túi hiện "111/600". Mũi tên phải đưa qua Trang 6–10, 11–15, 16–20; các ô trống, không khoá. Bố cục nằm gọn trong cửa sổ.
- Kéo một món đồ ở Trang 1, rê qua mũi tên phải rồi thả vào Trang 6. Tiếp tục kéo nó sang Trang 11 (ô 330), rồi sang Trang 19.
  DB: `t_bag_0` uid 25601 gid 541 = món đồ đó, ô 1 trống.
- Nút "Chỉnh lý" (sắp xếp): đồ dồn về ô 1..116, vẫn đủ 600 ô.
- Kho (tportal2 uid 25602, Main.swf 444331fe…): hiện "20/840", lưới 6×7. Mũi tên đưa qua Trang 6–10 … 16–20,
  và ở hai đầu bấm tiếp thì không đổi.
  - Kéo một món từ túi thả vào Trang 20 thì món vào ô trống đầu tiên của kho (gid 3000021). Đây là hành vi gốc:
    `bag.swapBagDepot` → `addDepotItem` luôn chọn ô trống đầu tiên.
  - Trong kho, kéo món đó qua mũi tên tới Trang 10 (gid 3000393), rồi tới Trang 20 (gid 3000828). DB khớp cả hai lần.
  - Kéo từ kho về túi thì món về túi (gid 4). Số món sau khi thử là 306 trong túi và 20 trong kho, như trước khi thử.
  - Lưu ý: giữ chuột trên mũi tên chỉ lật một nhóm. Muốn lật tiếp thì rê ra khỏi mũi tên rồi rê vào lại.

## Bán đồ khi có nhiều Beri (`game/modules/bag/commond/SellItemCommand.as`)

- Lỗi: bán đồ báo "Beri của bạn quá nhiều, không thể bán nữa!" (key `bag.76`) khi Beri trên 10 tỷ.
  Client tự chặn ở `SellItemCommand` (`belly_num > 10000000000`) và không gửi lệnh bán lên server.
  uid 25600 có khoảng 10,64 tỷ Beri.
- Server không chặn: lệnh bán là `trade.sell` → `Trade::sellNoUpdate` → `addBelly`. Hàm này chỉ kẹp Beri ở
  `getMaxBelly()` = `UserConf::BELLY_MAX` = 9007199254740991 (2^53-1, `conf/User.cfg.php`).
- Bản vá: ngưỡng ở client đổi thành `Number(belly_num) >= 9007199254740991`, so sánh bằng Number.
  Client chỉ còn cảnh báo khi Beri đã chạm trần, vì khi đó server sẽ bỏ phần Beri vượt trần.
- Kiểm chứng: người dùng xác nhận uid 25600 (khoảng 10,64 tỷ Beri) đã bán được đồ với Main.swf df43ee3e.

## Giá mở ô bằng vàng (`BagMediator.openLock_Handler`, `DepotMediator`)

- Lỗi có từ trước: client tính giá theo số ô ban đầu `Environment.OPENGRID`=12 (túi) / `DEPOTOPENGRID`=6 (kho),
  còn server tính theo `BagConfig::BAG_UNLOCK_GID_START` / `DEPOT_BAG_UNLOCK_GID_START` = 300.
  Ví dụ ô túi thứ 301: client hiện 290 vàng, server chỉ thu 2.
- Server (`Bag::openGrid`, `openDepotGrid`) tính giá ô thứ g (đếm từ 1):
  túi `2 + (g-1-300)*1`, kho `4 + (g-1-300)*2`. Client gốc dùng đúng dạng công thức này, chỉ khác số ô ban đầu.
- Bản vá: đổi 12 → 300 trong `BagMediator` (`g - 300 + 1`) và 6 → 300 trong `DepotMediator` (`(g - 300 - 1)*2 + 4`).
  Giờ client hiện đúng số vàng server sẽ thu. Mở ô bằng vật phẩm thì hai bên vốn đã khớp (mỗi ô 1 vật phẩm).
- Chưa thử được trong game: cả 3 nhân vật thử đều đã mở đủ 600/840 ô, nên không còn ô khoá nào để bấm.

## Cửa sổ tặng đồ All Blue (`game/modules/donateItem/win/DonateItemBagWin.as`, `mediator/DonateItemBagMediator.as`)

- Cửa sổ này không hiện theo vị trí ô trong túi. Nó lọc các món tặng được (`allblueDonateScore` khác 0), sắp theo id mẫu,
  rồi chia mỗi trang 30 món. Bản gốc chỉ có 5 nút trang, nên từ món thứ 151 trở đi không bao giờ hiện ra.
- Bản vá làm giống túi đồ: vẫn 5 nút trang (rộng 52, x = 26 + 53*i), thêm mũi tên ◀ ▶ (`button_left`/`button_right`,
  x = 0 / 294, y = 18) để chuyển nhóm trang 1–5, 6–10, … Số nhóm = ceil(max(5, ceil(số món / 30)) / 5).
  Mũi tên chỉ hiện khi có hơn 150 món tặng được. Trang tuyệt đối = nhóm × 5 + vị trí nút.
- Thực tế: trong `itemconfig.xml` (xmls.txt) chỉ có 3 vật phẩm có `allblueDonateScore` khác 0:
  121453 (20000 điểm), 121454 Linh hồn biển cả (240), 121455 Hồn biển (1000), mỗi chồng tới 99999 món.
  Danh sách tặng đồ tính theo chồng, nên gần như không bao giờ vượt 150 mục. Giới hạn 5 trang của bản gốc
  không chặn ai trong thực tế; bản vá chỉ để phòng xa.
- Thử trên tportal2 (uid 25602, Main.swf ccc69ddc…): mở All Blue → Thăng cấp → Quyên góp VP. Cửa sổ "Túi đồ"
  hiện 5 nút Trang 1–5 gọn trong khung, không có mũi tên (0 món tặng được). Chưa thấy mũi tên trong game,
  vì không có cách thực tế nào để có hơn 150 mục.

## Ghi chú, việc còn lại
- Nhân vật mới vẫn bắt đầu với 300 ô túi và 300 ô kho; mua thêm bằng vàng/vật phẩm tới 600/840.
- Trình duyệt tích hợp dùng chung hồ sơ (cookie portal) giữa các session. Khi thử, vào game bằng
  `http://localhost/T9NuoYa/T9NuoYa_ruffle.html?sid=<id tài khoản>` để khỏi phải đổi tài khoản đăng nhập portal.
