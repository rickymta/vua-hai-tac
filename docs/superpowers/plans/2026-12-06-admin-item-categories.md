# Phân loại tài nguyên và cấp thẳng — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Ô chọn vật phẩm chia theo nhóm lấy từ dữ liệu thật của máy chủ, và tab "Cấp thẳng" cấp thú cưỡi, trang trí thú cưỡi, pet chính, pet phụ, danh hiệu thẳng vào tài khoản người chơi.

**Architecture:** `build_catalog.py` đọc thêm btstore của máy chủ (`/home/pirate/rpcfw/data/btstore/`) để gắn nhóm cho từng vật phẩm và sinh danh sách cấp thẳng; `Catalog` + `catalog.php` lọc theo nhóm. Cấp thẳng đi route 3: hàm mới `VhtAdmin::grant` chạy trong luồng của người chơi; `Actions` kiểm điều kiện trước bằng `Readers`, gửi, rồi đọc lại để xác nhận như `execHero`. Giao diện thêm hàng nút nhóm vào `catalogPicker` và một tab mới.

**Tech Stack:** PHP 5.5, Python 2.7 (chỉ thư viện chuẩn), JS thuần + Tabler 1.8.1, bash + curl.

**Spec:** `docs/superpowers/specs/2026-12-06-admin-item-categories-design.md` (thiết kế gốc của trang quản trị: `docs/superpowers/specs/2026-12-06-admin-dashboard-design.md`).

## Global Constraints

- PHP 5.5 (không `??`, không kiểu vô hướng), không CDN, chữ giao diện tiếng Việt có dấu, CSRF `Csrf::requireToken()`, POST cần `Content-Type: application/json`, mỗi thao tác ghi đúng một dòng `admin_log`, dữ liệu hiển thị bằng `textContent` (không `innerHTML`).
- Không PDO ghi vào bảng game; ghi game chỉ qua route 1/2/3 sẵn có. Không sửa `source/`. Chỉ thêm vào lõi game qua `admin/rpcfw/module/vhtadmin/` và `admin/tools/patch-rpcfw.sh`.
- Giữ nguyên lệnh `python /home/pirate/admin/tools/build_catalog.py` (Dockerfile gọi nó, Dockerfile thuộc phiên khác). Python 2.7; được gọi PHP (`/home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini`) để giải mã btstore (PHP-serialize).
- Không sửa `portal/`, `.gitignore`, `docker/Dockerfile`, `docker/Dockerfile.dockerignore`, `docker/patch-for-docker.sh`, `docker/patch-for-split.sh`. Không build image, không tạo lại container.
- **Không nạp lại php-fpm trong `vht-logic`** (không `kill -USR2`): sửa file PHP có hiệu lực ngay; mỗi lần nạp lại làm game ngưng ~3 giây.
- Mỗi lần sửa `admin/public/app.js`/`app.css` đổi `?v=` trong `index.html` (hiện `20261206d`).
- Cấp thẳng không thu hồi được: test chỉ cấp mỗi loại một lần trên uid 20400 (tài khoản thử), chọn mã người chơi chưa có; lần chạy sau chọn mã khác hoặc kiểm nhánh "đã có".

## Review Focus

- Mã có trong `itemconfig.xml` mà btstore `ITEMS` không có (vd 80001 trái ác quỷ): không xuất hiện ở ô chọn và `send_items` từ chối với "Vật phẩm không có trong danh mục".
- Cấp thú cưỡi/trang trí/danh hiệu người chơi đã có: báo "đã có", không gọi lcserver, nhật ký `result='error'`.
- Cấp pet khi người chơi chưa xây phòng pet, chưa mở tính năng, hoặc hết chỗ: báo đúng lý do trước khi gửi, không ra "chưa xác nhận" mập mờ.
- `patch-rpcfw.sh` chạy trên container đã vá từ trước (dòng `vhtadmin` cũ chưa có `grant`): dòng được cập nhật, vẫn chỉ đúng một dòng `vhtadmin`, `php -l` qua.
- Ô chọn nhóm "Tinh linh": hiện ghi chú "chưa có tác dụng trong game"; nhóm rỗng không làm hỏng giao diện.

---

### Task 1: Danh mục theo nhóm từ btstore

**Files:**
- Modify: `admin/tools/build_catalog.py`, `admin/lib/Catalog.php`, `admin/api/catalog.php`, `admin/tests/php/catalog_test.php`, `admin/tests/php/mail_test.php`
- Create (nếu cần): `admin/tools/dump_btstore.php`

**Interfaces:**
- Produces `admin/data/items.json`: mảng `{id, name, cat}`; chỉ gồm id vừa có tên trong `itemconfig.xml` vừa có trong btstore `ITEMS`. `cat` theo bảng dưới (theo `ITEMS[id].type`, và với type 9 theo khoá đầu tiên khớp trong `use_info`):

  | cat | Nhãn | Quy tắc |
  |---|---|---|
  | `equip` | Trang bị | type 1 |
  | `jewelry` | Báu vật | type 17 |
  | `fruit` | Trái ác quỷ | type 6 |
  | `dress` | Thời trang | type 16 |
  | `hero_dress` | Thời trang tướng | type 22 |
  | `mount` | Thú cưỡi | type 18 |
  | `pet_egg` | Trứng pet chính | type 11, `petEggType` 1, `use_pet_template_id` có trong btstore `PET` |
  | `copet_egg` | Trứng pet phụ | type 11, `petEggType` 0, `use_pet_template_id` có trong `PET` |
  | `gem` | Đá quý | type 2 |
  | `boat` | Đồ tàu | type 10 |
  | `element` | Nguyên tố | type 20 |
  | `card` | Thẻ bài | type 3 |
  | `fragment` | Mảnh | type 13 |
  | `goodwill` | Quà tướng | type 14 |
  | `fish` | Cá | type 15 |
  | `gift` | Túi quà | type 4 |
  | `randgift` | Túi ngẫu nhiên | type 5 |
  | `title` | Danh hiệu | type 9, `use_title` |
  | `decoration` | Trang trí thú cưỡi | type 9, `use_decoration` |
  | `resource` | Tài nguyên | type 9, một trong `use_gold use_belly use_energy use_execution use_domineer use_star_stone use_sea_soul use_element` |
  | `direct` | Vật phẩm dùng khác | type 9 còn lại |
  | `spirit` | Tinh linh | type 21 (ghi chú: "Chưa có tác dụng trong game") |
  | `normal` | Nguyên liệu, khác | type 12 |
  | `mission` | Nhiệm vụ | type 8 |

  Trứng type 11 có `use_pet_template_id` không có trong `PET` bị loại hẳn (dùng sẽ lỗi).
- Produces `admin/data/grants.json`: `{"ride":[{id,name,item}], "decoration":[…], "pet":[…], "copet":[…], "title":[…]}`. `id` là mã trong game (ride 1–36 = `use_mount_template_id`; decoration = `use_decoration`; pet/copet = `use_pet_template_id`; title = `use_title`), `item` là id vật phẩm nguồn, `name` là tên vật phẩm trong XML. Mỗi `id` chỉ một lần (lấy vật phẩm id nhỏ nhất); id phải có trong bảng btstore tương ứng (`MOUNTS_RIDING`, `HORSE_DECORATION_ITEM`, `PET`, `TITLE`).
- `Catalog::categories(): array` — danh sách có thứ tự `array(array('key'=>…, 'label'=>…, 'note'=>string|null, 'count'=>int))` đúng thứ tự bảng trên.
- `Catalog::search($kind, $q, $limit = 30, $cat = null)` — `$cat` lọc nhóm; `$q` rỗng + có `$cat` thì trả 30 mục đầu của nhóm.
- `Catalog::grants($type): array` và `Catalog::grantName($type, $id): string|null`; `$type` ∈ `ride|decoration|pet|copet|title`.
- `GET catalog.php?kind=items&cat=&q=` (cat sai → 422), `kind=categories` → `{rows: categories()}`, `kind=grant&type=&q=` → tối đa 30 dòng `{id,name,item}` (type sai → 422).

- [ ] **Step 1: Test trước.** `catalog_test.php`: `Catalog::itemName(80001) === null`; mỗi `cat` trong `items.json` thuộc bảng trên; `search('items','',30,'mount')` khác rỗng và mọi dòng có `cat=='mount'`; `categories()` có 24 nhóm đúng thứ tự, nhóm `spirit` có note; `grants('ride')` có id trong 1..36 không trùng; `grants('pet')` mọi id có trong btstore `PET`. `mail_test.php`: `MailSender::validate` với item 80001 báo "Vật phẩm không có trong danh mục". HTTP (thêm vào `admin/tests/http/action_test.sh` hoặc file mới): `catalog.php?kind=categories` 200; `kind=items&cat=xyz` 422; `kind=grant&type=ride` 200.
- [ ] **Step 2:** Chạy, thấy FAIL.
- [ ] **Step 3:** Viết. Đường dẫn btstore lấy từ biến môi trường `VHT_BTSTORE` (mặc định `/home/pirate/rpcfw/data/btstore`).
- [ ] **Step 4:** `bash admin/tools/sync.sh` rồi `bash admin/tests/run.sh` → PASS (test `log_test.sh` "to gồm cả ngày" có thể hỏng trong khung 23:00–24:00 giờ máy do lệch múi giờ; ghi rõ nếu gặp).
- [ ] **Step 5: Chốt.** CHANGELOG một dòng; commit chỉ file của mình.

### Task 2: Thời trang gửi qua thư

**Files:**
- Modify: `admin/lib/MailSender.php`, `admin/tests/php/mail_test.php`; nếu cần: `admin/rpcfw/module/vhtadmin/VhtAdmin.class.php`, `admin/tools/patch-rpcfw.sh`, `admin/lib/Actions.php`

**Interfaces:**
- Consumes: `Catalog` nhóm `dress` (Task 1).
- Kiểm chứng trước: gửi một thời trang (vd 2100001) cho uid 20400 bằng `MailSender::send` hiện tại; ghi vào báo cáo: có ném lỗi không, và `t_user_dress` của uid nào đổi (so trước/sau, đọc bằng `DressDao`/`CData` qua dataproxy, không PDO).
- Quy tắc quyết định:
  - Không lỗi và chỉ uid 20400 (hoặc không uid nào) đổi → giữ nguyên đường gửi, thêm test ghi lại hành vi, xong.
  - Ném lỗi, hoặc uid khác 20400 bị đổi → thư có vật phẩm nhóm `dress` được tạo trong luồng người chơi: `VhtAdmin::sendItems(int $uid, string $subject, string $content, array $items)` (cùng logic `MailSender::send`, chạy sau `guard`), thêm `'sendItems' => true` vào mục private; `send_items` chọn đường này khi có ít nhất một vật phẩm `dress`, xác nhận bằng đọc lại thư như route 2 hiện có; thư không có thời trang giữ đường cũ.
- `patch-rpcfw.sh` (nếu đụng tới): khi dòng `'vhtadmin' => array(…)` đã có trong `Framework.cfg.php` mà thiếu hàm mới, thay cả dòng bằng danh sách mới; sau vá vẫn đúng một dòng chứa `vhtadmin`, `php -l` qua.

- [ ] **Step 1:** Chạy kiểm chứng, ghi kết quả vào báo cáo.
- [ ] **Step 2:** Viết test cho nhánh đã chọn (`mail_test.php`: gửi 2100001 cho 20400 → ok, thư có vật phẩm, không uid nào khác đổi `t_user_dress`).
- [ ] **Step 3:** Chạy, thấy FAIL (nếu nhánh giữ nguyên thì test có thể PASS ngay; ghi rõ).
- [ ] **Step 4:** Viết phần sửa (nếu có).
- [ ] **Step 5:** `sync.sh`, `run.sh` PASS. CHANGELOG, commit.

### Task 3: Cấp thẳng (máy chủ)

**Files:**
- Modify: `admin/rpcfw/module/vhtadmin/VhtAdmin.class.php`, `admin/tools/patch-rpcfw.sh`, `admin/lib/Readers.php`, `admin/lib/Actions.php`, `admin/lib/Players.php`, `admin/tests/http/vhtadmin_private_test.sh`
- Create: `admin/tests/php/vhtadmin_grant_test.php`

**Interfaces:**
- Consumes: `Catalog::grants`, `Catalog::grantName` (Task 1); `GameWrite::callAdmin`, `Actions::markSent/afterSend/waitExact/unconfirmed/fail` (có sẵn, xem `execHero`).
- `VhtAdmin::grant($uid, $type, $id): string` — `guard($uid)`, `requireString($type)`, kiểm `$id` có trong bảng btstore tương ứng (sai → `Exception('fake')`). Trả `'ok'` hoặc `'exists'`, `'no_room'`, `'not_open'`, `'full'`. Gọi:
  - `ride`: `RideLogic::addRide($uid, $id)` (FALSE → `'exists'`).
  - `decoration`: đã có trong bộ sưu tập → `'exists'`; nếu không `HorseDecorationLogic::addDecorationId($uid, $id)`.
  - `pet` / `copet`: phòng pet cấp 0 → `'no_room'`; switch `SwitchDef::PET` (16) / `SwitchDef::COPET` (55) đóng → `'not_open'`; `EnPet::hatch($id)` / `EnCoPet::hatch($id)` trả false → `'full'`.
  - `title`: đã có → `'exists'`; nếu không `EnAchievements::addNewTitle` (đọc chữ ký thật trong `module/achievements`).
- `patch-rpcfw.sh`: danh sách private thành `addSecondary, addStars, addHero, reset, setLevel, grant` (thêm `sendItems` nếu Task 2 đã thêm); cập nhật dòng cũ như mô tả ở Task 2.
- `Readers::grants($uid): array` — `{ride: int[], decoration: int[], title: int[], pet: {room:int, open:bool, used:int, slots:int, tids:int[]}, copet: {…cùng dạng}}`; đọc qua Dao/CData (dataproxy), không PDO. `used/slots` theo đúng công thức game dùng khi `hatch` trả false (đọc `MyPet`/`MyCoPet`).
- `Players::detail()` thêm `grants` = `Readers::grants($uid)`.
- 5 thao tác trong `Actions` (group `grant`, kind `grant`, route 3, khoá `grant` = type): `grant_ride` "Thú cưỡi", `grant_decoration` "Trang trí thú cưỡi", `grant_pet` "Pet chính", `grant_copet` "Pet phụ", `grant_title` "Danh hiệu". Tham số `{id}`. Note chung: "Cấp thẳng vào tài khoản, không thu hồi được."
- `execGrant`: id không phải số nguyên → "Mã phải là số nguyên"; không có trong `Catalog::grants` → "Mã không có trong danh mục"; kiểm trước bằng `Readers::grants`:
  - ride/decoration/title đã có → "Người chơi đã có <nhãn> này".
  - pet/copet: `room == 0` → "Người chơi chưa xây phòng pet"; `!open` → "Người chơi chưa mở tính năng <nhãn>"; `used >= slots` → "Hết chỗ chứa <nhãn>". Pet trùng loại được phép.
  - Rồi `markSent`, `callAdmin($uid, 'grant', array($type, $id))`, `waitExact` (ride/decoration/title: id có trong danh sách; pet/copet: số con có tid đó tăng 1). `before`/`after` = số mục đã có của loại đó. Không xác nhận được → `unconfirmed`. Thành công: "Đã cấp <nhãn> <tên> (<id>)".
- Nếu `hatch` không chạy được khi người chơi offline (kiểm trên 20400 khi offline): ghi vào báo cáo; `execGrant` pet/copet trả "Người chơi cần đang online để cấp <nhãn>" khi offline (dùng cách kiểm online trang chi tiết đang dùng).

- [ ] **Step 1: Test trước.** `vhtadmin_grant_test.php` trên 20400: mỗi type, chọn một id trong `Catalog::grants` mà `Readers::grants` chưa có → `Actions::run(20400, 'grant_<type>', array('id'=>…), 't_test_grant', '127.0.0.1')` → `ok`, `after == before + 1`, nhật ký 1 dòng `ok`; gọi lại cùng id (ride/decoration/title) → `ok == false`, "đã có", nhật ký `error`, không gọi lcserver. Pet/copet: nếu 20400 chưa đủ điều kiện, kiểm đúng thông báo chặn thay vì cấp. id ngoài danh mục → "Mã không có trong danh mục". `vhtadmin_private_test.sh`: `ARR_PRIVATE_METHOD['vhtadmin']` có `grant`; chạy `patch-rpcfw.sh` hai lần vẫn một dòng `vhtadmin`.
- [ ] **Step 2:** Chạy, thấy FAIL.
- [ ] **Step 3:** Viết.
- [ ] **Step 4:** `sync.sh`, `run.sh` PASS; `rpcfw/log/rpc.log.wf` không có FATAL mới từ `vhtadmin`.
- [ ] **Step 5: Chốt.** CHANGELOG, commit.

### Task 4: Giao diện nhóm và tab "Cấp thẳng"

**Files:**
- Modify: `admin/public/app.js`, `admin/public/app.css`, `admin/public/index.html`, `admin/tests/http/ui_test.sh`

**Interfaces:**
- Consumes: `catalog.php?kind=categories|items&cat=|grant&type=` (Task 1); thao tác `grant_*` và `detail.grants` (Task 3).
- `catalogPicker('items', …)`: phía trên ô tìm là hàng nút nhóm "Tất cả" + 24 nhóm (nhãn + số lượng, nhóm `count==0` ẩn); bấm nhóm thì danh sách gợi ý lọc theo nhóm, ô tìm rỗng thì hiện 30 mục đầu của nhóm; nhóm có `note` thì hiện note dưới hàng nút. Chọn tướng (`heroes`) giữ nguyên.
- Tab mới "Cấp thẳng" (group `grant`) ngay sau "Vật phẩm & thư". Năm thẻ (Thú cưỡi, Trang trí thú cưỡi, Pet chính, Pet phụ, Danh hiệu), mỗi thẻ: dòng "Đang có: <n>" (pet: thêm "Phòng pet cấp <room>, <used>/<slots> chỗ" hoặc lý do bị chặn), ô chọn tìm trong `kind=grant&type=…` (mục đã có đánh dấu "đã có" và không chọn được, trừ pet/copet), nút "Cấp", hộp xác nhận "Cấp <nhãn> <tên> (<id>) cho <tên người chơi>? Không thu hồi được.", kết quả hiện như các thao tác khác (xanh/đỏ/vàng "chưa xác nhận") rồi tải lại chi tiết. Thẻ pet bị chặn thì khoá nút và hiện lý do.
- `?v=` đổi sang `20261206e`.

- [ ] **Step 1:** `ui_test.sh` thêm: `app.js` có `kind=categories`, `grant_ride`, chữ "Cấp thẳng"; `index.html` có `app.js?v=20261206e`; không có `innerHTML`.
- [ ] **Step 2:** Chạy, thấy FAIL.
- [ ] **Step 3:** Viết.
- [ ] **Step 4:** `node --check admin/public/app.js`, `sync.sh`, `run.sh` PASS.
- [ ] **Step 5: Chốt.** CHANGELOG, commit. Controller kiểm bằng trình duyệt (admin tạm, xoá sau).

### Task 5: Nâng giới hạn tài nguyên và thêm Lực hoạt động

Thêm sau khi duyệt kế hoạch (người dùng nhờ chạy tiếp mọi việc còn lại, qua phiên cha 2026-12-07). Phiên "Tài nguyên không giới hạn" đã đổi máy chủ: `t_user.gold_num, belly_num, prestige_num, experience_num, cur_execution` là `BIGINT UNSIGNED` (đã kiểm trên DB), `UserConf::GOLD_MAX, BELLY_MAX, PRESTIGE_MAX, EXPERIENCE_MAX, MAX_EXECUTION = 9007199254740991` (đã kiểm `conf/User.cfg.php`).

**Files:**
- Modify: `admin/lib/Actions.php`, `admin/lib/GameWrite.php`, `admin/public/app.js` (nếu có giới hạn số phía giao diện), `admin/public/index.html` (`?v=`), test liên quan trong `admin/tests/php/` và `admin/tests/http/action_test.sh`

**Interfaces:**
- Hằng `Actions::MAX_RESOURCE = 9007199254740991`. Thao tác `belly`, `gold`, `experience`, `prestige`: `max` = `MAX_RESOURCE`, note "Cộng/trừ; tổng tối đa 9.007.199.254.740.991".
- Thao tác mới `execution` (group `resource`, nhãn "Lực hoạt động", route 1, kind `delta`, field `cur_execution`, min 0, max `MAX_RESOURCE`, cùng note), đặt ngay sau `prestige`. `GameWrite::$userFields` thêm `'cur_execution'`; `Readers::user` đọc được `cur_execution`.
- Giới hạn đọc số đầu vào (`MAX_ABS`, hiện 100000000000) nâng lên `MAX_RESOURCE` để nhập được số lớn; số ngoài khoảng vẫn bị từ chối như cũ. Giao diện: số nhập lớn tới 9.007.199.254.740.991 không bị JS cắt hoặc làm tròn (giới hạn an toàn của JS là đúng 2^53-1).
- `VIP`, xu portal, tài nguyên phụ (`MAX_SECONDARY`) giữ nguyên.

- [ ] **Step 1: Test trước.** Định nghĩa `gold`/`belly`/`experience`/`prestige`/`execution` có `max === 9007199254740991`; `clampDelta(2199322122, 1200000000, Actions::MAX_RESOURCE) === 3399322122`; trên uid 20400: `execution` +1 rồi −1 → ok, `after` đúng, trả về như cũ; `gold` +3000000000 rồi −3000000000 (giá trị vượt 2^31) → ok, trả về như cũ; nhập 9007199254740992 → bị từ chối như số ngoài khoảng.
- [ ] **Step 2:** Chạy, thấy FAIL.
- [ ] **Step 3:** Viết.
- [ ] **Step 4:** `node --check admin/public/app.js`, `sync.sh`, `run.sh` PASS.
- [ ] **Step 5: Chốt.** CHANGELOG, commit. Controller kiểm thẻ "Vàng" và "Lực hoạt động" trên trình duyệt cùng lượt kiểm Task 4.
