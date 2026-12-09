# Chạy client Flash gốc bằng Ruffle

Không viết lại client: `loading.swf` → `Main.swf` và các module gốc chạy nguyên trong Ruffle (trình giả lập Flash bằng WebAssembly).

```
Trình duyệt ── HTTP :80 ──> nginx (portal, /T9NuoYa/T9NuoYa_ruffle.html, /ruffle/*.wasm, assets)
   │
   └─ WebSocket :8003 ──> ws_tcp_bridge.py ──TCP──> lcserver 192.168.0.142:8002 (cổng người chơi)
```

## File trong thư mục này
| File | Đặt trên server | Vai trò |
|---|---|---|
| `T9NuoYa_ruffle.html` | `/home/pirate/www/T9NuoYa/` | Trang chơi bằng Ruffle (thay cho `T9NuoYa.html` dùng swfobject) |
| `ws_tcp_bridge.py` | `/home/pirate/ruffle_bridge/` | Cầu nối WebSocket → TCP, chỉ dùng thư viện chuẩn, chạy được trên Python 2.6 (CentOS 6) và Python 3 |
| `start_all.sh` | `/home/pirate/start_all.sh` | Khởi động toàn bộ stack theo đúng thứ tự, gồm cả cầu nối |
| `patched/rf/Main.swf` | `/home/pirate/www/T9NuoYa/rf/Main.swf` | `Main.swf` đã sửa cho Ruffle (xem "Bản Main.swf cho Ruffle") |
| `patches/` | – | Mã nguồn AS3 của 15 lớp đã sửa (xem mục "Bản Main.swf cho Ruffle") |
| `build_main.sh` | – | Biên dịch `patches/` vào bản sao của `Main.swf` → `patched/rf/Main.swf` |
| `ruffle-src-patches/` | – | Bản vá mã nguồn Ruffle (xem "Bản Ruffle tự build") |
| *(Tool/ruffle)* | `/home/pirate/www/ruffle/` | `ruffle.js` + 2 file `.wasm`: Ruffle nightly 2026-12-06 build lại với bản vá trên |

## Khởi động sau khi bật VM
```
ssh vht 'sh /home/pirate/start_all.sh'
```
Sau đó vào `http://192.168.0.142/`, đăng nhập rồi chọn server. `app/Game/game.php` giờ mở `T9NuoYa_ruffle.html`
(bản gốc lưu ở `game.php.orig`). Có thể vào thẳng `http://192.168.0.142/T9NuoYa/T9NuoYa_ruffle.html?sid=<id tài khoản>`.

## Thay đổi đã làm trên VM
- `programs/nginx/conf/mime.types`: thêm `application/wasm wasm;` (bản gốc: `mime.types.orig`).
- `www/app/Game/game.php`: URL iframe trỏ sang `/T9NuoYa/T9NuoYa_ruffle.html` (bản gốc: `game.php.orig`).
- Thêm `www/ruffle/`, `www/T9NuoYa/T9NuoYa_ruffle.html`, `www/T9NuoYa/rf/` (Main.swf đã sửa + symlink), `ruffle_bridge/`, `start_all.sh`.
- Chuyển 3 webshell PHP vào `/root/quarantine/20261206-151307/www/`.
- `lcserver/conf/game20002.xml`: `max_request_per_second` 40 → 200 (bản cũ: `game20002.xml.bak.20261206181428`, xem mục 6 bên dưới).
- `lcserver/log`, `lcserver/status`: đổi chủ sở hữu sang `pirate` (trước là root nên lcserver không ghi log được khi chạy bằng user pirate).

## Các điểm cần biết (đã gặp khi thử)
1. **Cầu nối phải trỏ tới `192.168.0.142:8002`, không phải `127.0.0.1:8002`.** `lcserver` nghe cùng cổng 8002 trên 2 địa chỉ:
   `127.0.0.1` là cổng *private* (lệnh nội bộ), nên `user.login` qua đó bị từ chối với lỗi `invalid command user.login, not supported`.
   `start_all.sh` tự đọc địa chỉ public từ `lcserver/conf/game20002.xml`.
2. **`maxExecutionDuration: 300`**: giữ làm lưới an toàn. Với `rf/Main.swf` (xem bên dưới) không còn bước nào chạy gần tới giới hạn 15 giây mặc định.
3. **Font:** game dùng font hệ thống (SimSun, Verdana, Times New Roman). Font dự phòng của Ruffle thiếu ký tự tiếng Việt,
   nên trang đặt `deviceFontRenderer: "canvas"` để trình duyệt tự vẽ chữ.
4. Lỗi trong console kiểu `Property boatids not found on String` hay `Cannot access ... last_smelt_times` là do server trả dữ liệu thiếu cho vài tính năng,
   khớp với mục "Lỗi đã biết" trên portal; không phải lỗi Ruffle. Request tới `www.zuiyouxi.com/notice/do` (server thông báo cũ của nhà phát hành) thất bại, không ảnh hưởng.
5. Trình duyệt có thể giữ bản HTML cũ trong cache: thêm `&v=...` vào URL hoặc nhấn Ctrl+F5 sau khi sửa trang.
6. **lcserver giới hạn 40 yêu cầu/giây cho mỗi kết nối** (`max_request_per_second`). Trong lúc trang bận, Ruffle giữ lại
   các gói game gửi đi rồi đẩy ra một lượt, nên ngay sau đăng nhập lcserver ngắt kết nối
   (log `lcserver/log/game20002.log.wf`: `Connection send 41 requests per second, close now`; trong game: "Kết nối với Server chưa thiết lập").
   Đã nâng lên 200 trên VM và trong Docker (`docker/patch-for-docker.sh`).
   Khởi động lại lcserver: đừng gọi `run.sh stop` trong một dòng lệnh có chứa cả chữ `lcserver` lẫn `game20002`,
   vì `run.sh` tìm tiến trình bằng `grep` và sẽ kill luôn chính lệnh đó. Hãy để các lệnh trong một file script rồi chạy file đó.

## Bản Main.swf cho Ruffle (`rf/Main.swf`)
Trong Ruffle, bản gốc mất khoảng 3 phút mới tải xong. Sau khi đăng nhập trang lại treo thêm khoảng 80 s.
Trong lúc đó Chrome báo **"Trang không phản hồi"**.
Đã đo từng bước bằng `trace()` và `getTimer()`. Phần lớn thời gian nằm ở vòng lặp O(n²) và bộ lọc E4X `children().(@x == y)` chạy lặp đi lặp lại.
Flash Player tối ưu được những chỗ này, còn Ruffle thì không.
Các lớp dưới đây được sửa rồi biên dịch lại vào một bản sao của `Main.swf` (FFDec `-replace`).
Kết quả trả về giữ nguyên như bản gốc: khi đánh chỉ mục, phép so sánh vẫn giống `==` của E4X (so sánh số hoặc chuỗi tuỳ kiểu tham số) và vẫn lấy nút khớp đầu tiên.

**Giai đoạn tải (trước khi kết nối server)**

| Lớp (`patches/…`) | Sửa gì |
|---|---|
| `game/data/skill/SkillAndBuffXMLManager.as` | `iniSkill`/`iniBuff`: tạo `children()` một lần thay vì mỗi vòng lặp. 109 s + 41 s → dưới 0,3 s |
| `game/manager/com/XmlReader.as` | Chỉ lập chỉ mục file trong `xmls.txt`; file nào được hỏi tới lần đầu mới dựng XML. `initData()` gọi lại nhiều lần cũng không sao |
| `game/ui/uiloader/UIloader.as` | Dựng trước 289 file XML mà `XmlManager.initXML()` cần, mỗi khung hình tối đa 60 ms, có hiện % trên màn hình tải |
| `main.as` | Chạy ~50 hàm khởi tạo trong `initXML()` theo đúng thứ tự cũ, mỗi khung hình tối đa 60 ms, xong mới mở socket |

**Giai đoạn sau đăng nhập (server gửi dữ liệu nhân vật, tướng, thú nuôi…)**

| Lớp (`patches/…`) | Sửa gì |
|---|---|
| `game/net/BabelTimeSocket.as` | Các gói trả lời được xếp hàng và xử lý lần lượt, mỗi lượt của trình duyệt tối đa 50 ms; quá thì nhường cho trình duyệt rồi làm tiếp. Thứ tự xử lý không đổi |
| `game/items/ItemManager.as` | Chỉ mục `id` → `<item>` |
| `game/xmlParsers/cachet/CachetPropertyManager.as` | Chỉ mục ấn chương theo `id` (17.550 nút) |
| `game/data/group/HeroData.as` | Chỉ mục thiên phú theo `heroId` / `htid` |
| `game/data/group/HeroDataUtil.as` | `getTranforXMLNode`: tạo `children()` một lần |
| `game/data/group/HeroPropertyCalculator.as` | `indexRidePetProperty` (được gọi ~50 lần cho mỗi tướng): mỗi thú cưỡi chỉ tách chuỗi thuộc tính một lần. TavernData 8,6 s → 3,4 s |
| `game/modules/user/view/HeroNatureSkillData.as` | Chỉ mục thiên phú theo `id` |
| `game/data/tech/TechData.as` | Chỉ mục công nghệ theo `addatrid` |
| `game/data/dressRoom/FashionRoomData.as` | Không nối lại cùng một chuỗi thời trang nhiều lần |
| `game/data/pet/PetManager.as`, `PetSkillManager.as` | Chỉ mục thú nuôi / kỹ năng thú nuôi theo `id`. PetGroupData 5,6 s → dưới 0,3 s |

**Sửa lỗi hiển thị**

| Lớp (`patches/…`) | Sửa gì |
|---|---|
| `game/modules/mainUI/view/SpecialButtonModule.as` | Thanh icon hoạt động góc phải: hàng 1 cố định 10 hoạt động hằng ngày, phần còn lại xuống các hàng dưới, nút đầu lâu "Thu"/"Mở" dưới Đấu trường để thu gọn (nhớ bằng SharedObject). Xem `docs/activity-icons-layout/README.md` |
| `game/modules/user/view/HeroInfoBoard/heroInfoPanel/equipList/HeroStandAnimationWithToolTip.as` | Thu nhỏ hình đứng của đồng đội cho vừa 250×280 px (model boss như Yorki/Moria `A047` rộng 838 px tràn cửa sổ Đồng đội và chặn chuột). Xem `docs/hero-image-size/README.md` |
| `game/modules/bag/ui/BagPanel.as`, `DepotBagPanel.as`, `mediator/BagMediator.as`, `DepotMediator.as` | Túi đồ và kho 20 trang (600 / 840 ô): 5 nút trang theo nhóm và mũi tên ◀ ▶; rê qua mũi tên khi kéo đồ cũng chuyển nhóm. Xem `docs/bag-20-pages/README.md` |
| `game/modules/bag/commond/SellItemCommand.as` | Bán đồ: client chặn khi Beri > 10 tỷ; nâng ngưỡng lên `BELLY_MAX` của server (2^53-1). Xem `docs/bag-20-pages/README.md` |
| `game/modules/donateItem/win/DonateItemBagWin.as`, `mediator/DonateItemBagMediator.as` | Cửa sổ tặng đồ All Blue: thêm mũi tên ◀ ▶ chuyển nhóm trang, xem được quá 5 trang (150 món). `BagMediator`/`DepotMediator` cũng sửa giá mở ô bằng vàng cho khớp server (số ô ban đầu 300). Xem `docs/bag-20-pages/README.md` |

Kết quả đo trên Chrome (Docker, 2026-12-06): mất khoảng 11 s để tới lúc kết nối server, và khoảng 25 s để vào thành.
Lần treo dài nhất khoảng 4 s; bản gốc có lần treo 3 phút lúc tải và một khối khoảng 80 s sau khi đăng nhập.

Hai điều cần biết khi đặt file:
- File phải tên đúng là **`Main.swf`**. `loading.swf` (bị mã hoá) không chạy được Main nếu đặt tên khác, nên bản sửa nằm trong thư mục riêng `rf/`.
- Main tải tài nguyên theo đường dẫn tương đối với chính nó, nên trong `rf/` có symlink trỏ về `../assets`, `../loading.swf`…

Biên dịch lại (từ thư mục gốc dự án). Script lấy mọi file `.as` trong `ruffle/patches/`:
```
sh ruffle/build_main.sh                 # ra ruffle/patched/rf/Main.swf
PATCHES=thu_muc_khac sh ruffle/build_main.sh out.swf   # dùng bộ vá khác (ví dụ bản có đo thời gian)
```
Trình biên dịch của FFDec còn thử nghiệm: không khai báo nhiều biến trên một dòng (`var a, b`), mỗi biến một dòng.

`?orig=1` trên URL trang chơi sẽ chạy `Main.swf` gốc để so sánh.
`?debug=1` bật log `trace()` của game và ghi mỗi lần trang bị treo quá 1 giây (`[vht] ...` trong console).
Khi đó cũng in ra bước khởi tạo nào quá 300 ms và callback socket nào quá 300 ms (`[vht] callback ...`).
Trang có `window.__vhtTick()`, một bộ đếm chỉ tăng khi trình duyệt thật sự được chạy một tác vụ.
`BabelTimeSocket` dựa vào bộ đếm này để biết đã nhường được cho trình duyệt hay chưa, vì Ruffle có thể chạy bù nhiều khung hình liền nhau trong cùng một tác vụ.

## Bản Ruffle tự build (`Tool/ruffle`)
Với bản Ruffle chính thức, game giật mạnh trong trận, nhất là lúc tướng ra chiêu.
Đo trên Chrome bằng JS Self-Profiling (trận phó bản, 2026-12-06):

| Bản | CPU bận | Thời gian khung (trung vị / 95% / 99%) | Khung > 250 ms |
|---|---|---|---|
| Nightly 2026-12-06 chính thức | 97% | – / 350 ms / – | 501 |
| Build lại với bản vá 0001 | 69–78% | 17 / 17–33 / 50–67 ms | 1 |

**Bản vá** (thư mục `ruffle-src-patches/`, áp theo thứ tự; mỗi bản sửa các file riêng):

| Bản vá | Sửa gì |
|---|---|
| `0001-wasm-allocator-grow-in-chunks` | Bộ cấp phát `talc` xin bộ nhớ theo khối lớn (1/8 dung lượng hiện có, 16–128 MB; gần giới hạn 4 GB thì xin đúng phần cần). Thêm tính năng build `vht_diag` để đếm bộ nhớ (xem dưới). Ghi log khung vẽ chậm (`VHT RENDER`). |
| `0002-share-timeline-bitmaps-and-gc-pixel-debt` | Mỗi ảnh bitmap của SWF chỉ giải mã một lần và dùng chung cho mọi lần đặt lên timeline (trước đây mỗi lần đặt tạo thêm một bản pixel và một texture). Pixel của `BitmapData` được tính vào "nợ" của GC, để GC dọn kịp rác ảnh. |
| `0003-keep-device-font-glyph-cache` | Chỉ dọn bộ đệm ký tự của font thiết bị khi một font vượt 1024 ký tự. Canvas vẽ chữ được tạo với `willReadFrequently`. |
| `0004-skip-idle-orphans` | Bỏ qua các clip AS3 đã bị gỡ khỏi màn hình (orphan) mà cả cây con không còn việc gì (không chạy, không có frame script hay tag đang chờ). Một clip được xét lại khi có `play`, `goto`, `addFrameScript` hoặc khi nó nhận thêm con. |
| `0005-frame-and-gc-timing-logs` | Ghi log khung chậm theo phần (`VHT TICK`) và lần GC dài (`VHT GC`). |
| `0006-custom-mouse-cursors` | Làm `Mouse.registerCursor()`: khung đầu của `MouseCursorData` được mã hoá PNG và hiện bằng CSS `cursor: url(data:…)` khi game đặt `Mouse.cursor` theo tên đó (con trỏ hai thanh kiếm khi rê vào đội quân trong phó bản). Mũi tên và bàn tay đọc biến CSS `--vht-cursor` / `--vht-cursor-hand` của trang (xem dưới). |
| `0007-smooth-bitmaps-when-viewport-scaled` | Khi trang phóng to stage (thanh zoom, "Vừa cửa sổ"; trang báo `devicePixelRatio` lớn hơn để Ruffle vẽ ở độ phân giải thật), bitmap game không bật smoothing (ảnh tải bằng `Loader`, `new Bitmap(bd)`) được lấy mẫu tuyến tính thay vì điểm gần nhất, nên hết răng cưa. Ở zoom 100% và trong `BitmapData.draw` không đổi gì. Ảnh gốc có độ phân giải cố định: phóng quá cỡ gốc thì chỉ mượt hơn, không nét thêm được. |

Các log `VHT …` ở mức info, nên chỉ hiện khi mở trang với `?debug=1`.

Nguyên nhân của từng bản vá (đo trên Chrome bằng JS Self-Profiling, 2026-12-06):
- **0001.** Bộ cấp phát mặc định (dlmalloc) mỗi lần hết chỗ chỉ xin thêm vừa đủ bằng `memory.grow`, hàng chục lần mỗi giây. Với bộ nhớ 1–2 GB, khoảng 85% thời gian của luồng chính nằm ở bước này.
- **0002.** Bộ nhớ tăng khoảng 2 GB sau 5 phút chơi; riêng pixel ảnh chiếm 574 MB. Sau đó trang hết bộ nhớ wasm32 (4 GB) và hiện màn "Có lỗi xảy ra". GC của Ruffle chỉ đếm số đối tượng, không đếm dung lượng, nên ngủ quên trong khi rác ảnh dồn lại.
- **0003.** Khi game đổi nội dung ô chữ (chat, số liệu trận), 310/343 mẫu nằm trong `getImageData`: ký tự tiếng Việt bị vẽ lại liên tục vì bộ đệm bị xoá sau mỗi khung có ký tự mới.
- **0004.** Game giữ lại các giao diện đã đóng (nút, ô đội hình, mục thông tin trận…). Danh sách orphan tăng khoảng 100–200 mỗi trận, chẳng hạn 721 lên 1595 trong 90 giây, và không bao giờ giảm. Ruffle duyệt cả danh sách này ở mỗi khung hình. Trước bản vá, 49% mẫu trong các khung giật nằm ở đây; sau bản vá còn 4% (231/240 orphan được bỏ qua).
- **0006.** Ruffle chính thức chỉ ghi lại tên con trỏ trong `registerCursor`, không bao giờ hiện hình, nên mất hình kiếm khi rê vào đội quân.

Kết quả sau các bản vá 0001–0005 (bản `2026-12-06-vht2`; bản `2026-12-06-vht3` thêm 0006; bản hiện tại `2026-12-06-vht4` thêm 0007):
- Bộ nhớ wasm đứng ở khoảng 1,1–1,3 GB sau 5 phút chơi có đánh trận. Phần đang dùng dao động 700–990 MB theo chu kỳ GC (khoảng 35 giây).
- Khung hình trung vị 16,7 ms, 99% dưới 33 ms. Thời gian nằm trong khung giật (≥ 65 ms) giảm từ khoảng 16% xuống 6%.

**Build lại** (Windows, Git Bash). Cần: Rust có target `wasm32-unknown-unknown`, `wasm-bindgen-cli` 0.2.127
(đúng bản trong `Cargo.lock`), `wasm-opt` (binaryen) trên PATH, Java 21, Node 22.
```
git clone https://github.com/ruffle-rs/ruffle Tool/ruffle-src
cd Tool/ruffle-src && git checkout 4dc80efb   # tag nightly-2026-12-06
for p in ../../ruffle/ruffle-src-patches/*.patch; do git apply "$p"; done
cd web && npm install
BUILD_WASM_MVP=true npm run build --workspace=ruffle-core   # phải đúng chữ "true": thêm bản .wasm cho trình duyệt cũ
npm run build --workspace=ruffle-selfhosted
```
Kết quả nằm ở `web/packages/selfhosted/dist`. Chép `ruffle.js`, `*.wasm` và hai file LICENSE vào `Tool/ruffle` (xoá các `.wasm` cũ).
Mỗi lần thay `/ruffle/`, tăng `RUFFLE_BUILD` trong `T9NuoYa_ruffle.html`, vì trình duyệt có thể giữ `ruffle.js` cũ (file này ghi tên các `.wasm`).
Trên server đang chạy, các `.wasm` cũ có thể để lại một thời gian cho trình duyệt còn giữ trang cũ.
Trang `.html` trong `/T9NuoYa/` phải được nginx trả kèm `Cache-Control: no-cache`; nếu không, Chrome có thể giữ trang cũ cùng `RUFFLE_BUILD` cũ.
Dòng cần có trong `server { listen 80; … }` của `programs/nginx/conf/nginx.conf`:
```
location ~ ^/T9NuoYa/.*\.html$ { root /home/pirate/www; add_header Cache-Control no-cache; }
```

**Con trỏ mặc định.** Game gốc dùng mũi tên và bàn tay của hệ thống. `T9NuoYa_ruffle.html` đặt trên `#game`
(ảnh nguồn trong `cursors/`, nhúng vào trang dạng data URL):
- `--vht-cursor`: mũi tên tia sét `cur1.png` của web gốc (`_admincp_v4/css/style-nlct-new.css`), điểm nóng (10, 6).
- `--vht-cursor-hand`: bàn tay cùng kiểu `hand.png`, vẽ bằng `cursors/mkhand.py` (Python + Pillow), điểm nóng ở đầu ngón trỏ (12, 5).

Đổi ảnh thì nhúng lại base64 của file PNG vào hai dòng đó. Bản Ruffle không có bản vá 0006 bỏ qua hai biến này.

Thử một bản build khác mà không thay bản chính: chép vào `/home/pirate/www/ruffle-TEN/` rồi mở trang chơi với `?ruffle=TEN`.
`?renderer=webgl|wgpu-webgl|webgpu` ép dùng một trình vẽ cụ thể. Mặc định `wgpu-webgl` là trình vẽ duy nhất chạy được game:
`webgl` thiếu `BitmapData.draw` nên game kẹt ở màn tải, còn `webgpu` làm treo tab sau khi đăng nhập.

**Chẩn đoán** (với `?debug=1`):
- `window.__vhtWasmMemMB()`: dung lượng bộ nhớ wasm hiện tại (MB).
- Log `VHT TICK` (khung chậm, chia theo frame / sockets+net / timers / streams), `VHT RENDER`, `VHT GC`, và `VHT ORPHANS` mỗi 300 khung (số orphan, số được bỏ qua, lý do còn bận, các lớp nhiều nhất).
- Build thêm `CARGO_FEATURES=vht_diag` (không dùng cho bản chính, vì chậm hơn) để có:
  - `__vhtHeap()`: bộ nhớ đang dùng theo cỡ cấp phát.
  - `__vhtAllocStart(bytes)` / `__vhtAllocStop()`: lấy mẫu chỗ cấp phát, mỗi `bytes` byte một mẫu.
  - `__vhtAllocTop(depth, n)`: các chỗ cấp phát nhiều nhất.
  - `__vhtLiveTop(depth, n)`: các chỗ cấp phát còn sống, tức bộ nhớ thật sự bị giữ.
- Muốn đo bằng `new Profiler(...)` của Chrome, trang phải được trả kèm header `Document-Policy: js-profiling`. Header này chỉ bật tạm khi đo.

**Còn tồn tại:**
- Cây XML E4X của dữ liệu game (file XML 72 MB) chiếm khoảng 400–500 MB.
- Vẫn còn khoảng 20 khung giật 65–200 ms mỗi phút, chủ yếu lúc chuyển bản đồ hoặc mở trận: vẽ (wgpu), GC, dò chuột (`run_mouse_pick`), `BitmapData.draw`, và mã game xử lý gói tin.
- Danh sách orphan vẫn dài dần khi chơi (game giữ chúng), nhưng các orphan đứng yên không còn tốn thời gian mỗi khung.

## Kích thước cửa sổ game
Game bố trí giao diện cố định 1260×660 (`StageScaleMode.NO_SCALE`). Trang phóng to cả khung bằng CSS `transform`.
Đồng thời trang báo `devicePixelRatio` lớn hơn tương ứng, để Ruffle vẽ ở độ phân giải thật thay vì kéo giãn ảnh (bị mờ).
- Thanh điều khiển ở góc dưới phải (hiện rõ khi rê chuột tới): **−**, **+**, **Vừa cửa sổ** (mặc định), **Gốc**.
- Phím tắt: `Ctrl+Alt+0` vừa cửa sổ, `Ctrl+Alt+1` kích thước gốc, `Ctrl+Alt++` / `Ctrl+Alt+-` phóng to / thu nhỏ.
- Lựa chọn được lưu trong `localStorage` của trình duyệt.

## Vá module SWF (`assets/modules/*.swf`)
Mã sửa đặt ở `module-patches/<Module>/…` (cùng cấu trúc package). Lớp nào có lớp cha nằm ở Main.swf
(PopUpWindow, Proxy, PirateMediator, Mediator…) phải build bằng `build_module_with_main.sh`:
```
sh ruffle/build_module_with_main.sh DepositPlanModule   # ra ruffle/patched/modules/DepositPlanModule.swf
```
`build_modules.sh` cho FFDec biên dịch trên riêng SWF của module, nên FFDec không thấy lớp cha và viết sai script initializer.
Khi đó Ruffle báo `VerifyError: Error #1024: Stack underflow occurred` lúc nạp lớp, và màn hình kẹt ở "Đang tải T.nguyên 100%".
`build_module_with_main.sh` đặt tạm khối ABC của `Main.swf` trước ABC của module (`swf_abc.py merge`), biên dịch trên file ghép,
rồi chỉ ghép lại ABC của module vào SWF gốc (`swf_abc.py graft`). Ví dụ: Quỹ Hải Tặc, xem `docs/deposit-plan/README.md`.
