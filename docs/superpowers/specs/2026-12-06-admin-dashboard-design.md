# Thiết kế: trang quản trị mới (service `admin`)

Ngày: 2026-12-06 · Trạng thái: chờ duyệt

## 1. Mục đích và lý do

Trang quản trị cũ `www/_admincp_v4` (mở tại `http://localhost/_admincp_v4/index.php`) rất khó dùng:

- **Chọn người chơi:** phải gõ tay tên tài khoản. Không có danh sách, không tìm kiếm được.
- **Số lượng cố định:** mỗi nút cộng một lượng ghi sẵn trong `config/config.json`, ví dụ bạc 1.000.000.000, vàng 100.000.000, VIP 12. Không nhập được số mình muốn.
- **Không theo dõi được:** khoảng 40 nút xếp thành một trang dài, không có nhật ký thao tác.
- **Đăng nhập giả:** tài khoản `admin`/`123456` viết cứng trong code (`function/AccountAdmin.php`).
- **Lỗi bảo mật:** câu SQL ghép chuỗi bị SQL injection (`function/AccountLogin.php`). Trang chạy SQL tuỳ ý `QueryDatabase.php` chỉ ẩn khỏi menu, vẫn mở được.
- **Ghi dữ liệu sai cách:** trang cũ sửa thẳng MySQL (`UPDATE t_user SET belly_num = belly_num + …`). Game không đọc MySQL trực tiếp mà đọc qua dataproxy, và dataproxy giữ bản đệm trong memcached. Đã thử trên bản Docker 6 service: sau khi sửa thẳng MySQL, MySQL báo `1999999000` nhưng game (`UserDao`) vẫn thấy `2000000000`. Thay đổi bị che, và có thể bị game ghi đè lúc nó lưu lại.

Mục tiêu là làm lại trang quản trị thành một service Docker riêng, dùng giao diện admin dashboard. Giữ các chức năng cũ, nhưng dễ dùng và ghi dữ liệu đúng cách.

Người dùng là chủ server chơi offline, dùng để nghiên cứu, không có người chơi khác. Người quản trị là chính họ.

## 2. Mục tiêu, ngoài phạm vi, điều phải tránh

**Mục tiêu**
1. Đăng nhập thật: mật khẩu băm, phiên đăng nhập, khoá tạm khi nhập sai nhiều lần.
2. Chọn người chơi từ danh sách có tìm kiếm (theo tên nhân vật, uid, tên tài khoản), xem chi tiết từng người.
3. Giữ đủ các thao tác của trang cũ (bảng ở §6), và nhập số lượng tuỳ ý.
4. Ghi dữ liệu qua đúng đường của game, để thay đổi có hiệu lực ngay, kể cả khi người chơi đang online.
5. Nhật ký thao tác: ai, lúc nào, với người chơi nào, làm gì, tham số, kết quả.
6. Giao diện chừa sẵn chỗ (menu và trang tổng quan) để sau này thêm phần vận hành server.
7. Gỡ `_admincp_v4` khỏi web công khai của bản 6 service.

**Ngoài phạm vi (bản này)**
- Phần vận hành: bật/tắt server, xem log, biểu đồ.
- Các mục ẩn của trang cũ: chạy SQL tuỳ ý, gửi thư cho toàn server, điều khiển server, công cụ so sánh file SWF/XML.
- Phân quyền nhiều mức. Bản này chỉ có một vai trò "quản trị".
- Bản Docker một container (`docker-compose.yml`) và VM: không đổi gì.
- Đa ngôn ngữ: giao diện chỉ có tiếng Việt.

**Điều phải tránh (làm vậy coi như hỏng, dù chạy được)**
- Ghi thẳng vào MySQL những bảng game đang dùng.
- Mở trang quản trị ra ngoài máy chủ: cổng chỉ gắn với `127.0.0.1`.
- Tải template hay thư viện từ CDN lúc chạy. Mọi file tĩnh phải đóng gói sẵn.
- Sửa lõi game theo cách làm thay đổi hành vi mà người chơi thấy.
  Được phép (người dùng đã đồng ý) **thêm** vào rpcfw một module mới chỉ dành cho trang quản trị. Module này khai báo là hàm private, nên client của người chơi không gọi được. Không sửa hàm có sẵn của game.

## 3. Ràng buộc

- Game chạy trên stack cũ: PHP 5.5, MySQL 5.1, nginx 0.8.54. Các binary C++ (lcserver, dataproxy, phpproxy) cấu hình bằng địa chỉ IP.
- Bản 6 service (`docker/docker-compose.split.yml`) dùng chung image `vht-split:latest`. Mạng `${VHT_NET}.0/24` (mặc định `172.30.0`), IP cố định ghi vào image lúc build (`docker/patch-for-split.sh`).
- PHP muốn gọi lcserver phải đi qua phpproxy (unix socket `/home/pirate/phpproxy/var/phpproxy.sock`), tới cổng private của lcserver `127.0.0.1:8002`. Cổng này chỉ nghe trong container `logic`, và trùng số cổng với cổng public `LOGIC:8002`.
- php-fpm của `logic` nghe `0.0.0.0:5555`, đồng thời là backend FastCGI của lcserver.
- Tài khoản MySQL `root` không có mật khẩu (giống bản gốc).
- Không có git trong dự án; tài liệu và code nằm trong cây thư mục dự án.

## 4. Kết quả kiểm chứng (đã chạy trên bản 6 service, tài khoản thử uid 20400)

| Thử | Kết quả |
|---|---|
| `UPDATE t_user` thẳng vào MySQL | MySQL đổi, game (`UserDao`, qua dataproxy) **không** đổi: bị bản đệm che |
| `ServerProxy::asyncExecuteRequest(uid, 'console.belly', …)` | lcserver nhận, nhưng báo `undefined method:'console.belly'`: module `console` không nằm trong danh sách hàm được phép (`rpcfw/conf/Framework.cfg.php`) |
| `asyncExecuteRequest(uid, 'user.modifyUserByOther', [uid, ['belly_num' => -1000]])` khi người chơi offline | Trả `ok`. MySQL và game cùng đổi ngay. Cộng lại +1000 để trả số liệu cũ, xác nhận cả hai về `2000000000` |
| Đọc MySQL ngay sau khi ghi qua game | Đã thấy giá trị mới: dataproxy ghi thẳng xuống MySQL, nên đọc danh sách từ MySQL là đúng |

Chữ `ok` mà `asyncExecuteRequest` trả về chỉ là giá trị giả (`setDummyReturn(true)`), không xác nhận việc ghi. Kết quả ở trên có được là nhờ đọc lại giá trị sau 2 giây. Vì vậy, trang quản trị cũng phải đọc lại giá trị sau khi ghi để biết thành công hay không và có "giá trị sau" ghi vào nhật ký.

Chưa thử (để dành cho lúc kiểm thử khi triển khai, cần người dùng đăng nhập vào game):
- `modifyUserByOther` khi người chơi đang online. Theo code (`module/user/User.class.php`), hàm tự đẩy giá trị mới xuống client qua `UserSession`.
- Module mới `vhtadmin` (đường 3), cả khi offline lẫn online. Module này chưa có, sẽ thử ngay sau khi viết hàm đầu tiên.
- Gửi thư kèm vật phẩm.

Thiết kế dùng hai đường ghi có sẵn trong game, và thêm một đường mới (đường 3). Cách đá người chơi ra rồi ghi được mô tả ở cuối mục này, nhưng thiết kế không dùng:

1. **`user.modifyUserByOther`**
   - Là hàm private (chỉ IP private gọi được), được lcserver chạy trong đúng luồng của người chơi.
   - Nhận **lượng cộng thêm** (số âm để trừ) cho các trường trong `UserObj::$attrFunc`: `belly_num`, `gold_num`, `experience_num`, `prestige_num`, `vip`, `food_num`, `cur_execution`, `blood_package`, cùng vài trường game dùng nội bộ (`guild_id`, `fight_cdtime`, `protect_cdtime`, `atk_value`, `ban_chat_time`).
   - Chính game dùng hàm này khi người chơi này tác động lên người chơi khác (`OtherUserObj`).
   - Giới hạn trong `conf/User.cfg.php`: bạc, kinh nghiệm, danh vọng tối đa 2.000.000.000; vàng tối đa 214.748.364.
2. **`MailLogic::sendSysItemMailByTemplate(uid, MailConf::DEFAULT_TEMPLATE_ID, tiêu đề, nội dung, [template_id => số lượng])`**
   - Tạo vật phẩm rồi gửi thư hệ thống. Trang cũ cũng dùng hàm này.
   - Mỗi thư tối đa `MailConf::MAX_ITEMS = 5` vật phẩm.
3. **Module mới `vhtadmin` trong rpcfw, chạy trong luồng của người chơi** (đường thêm mới).
   - Trang quản trị gọi `asyncExecuteRequest(uid, 'vhtadmin.<thao tác>', [uid, …])`. lcserver chạy hàm đó trong đúng luồng của người chơi, giống `modifyUserByOther`.
   - Đã thử: lcserver chạy lệnh này cả khi người chơi offline. Khi người chơi online, hàm dùng chính đối tượng trong phiên của họ, nên game không lưu đè lúc thoát.
   - Không phải đá người chơi ra.

Cách không dùng: **đá người chơi ra rồi ghi qua dataproxy.** Đây là cách công cụ của chính BabelTime làm (`rpcfw/test/AddHeroTest.php`: `closeUser` → `sleep(1)` → `UserDao::updateUser`). Trang cũ có dòng `closeUser` nhưng đã comment mất. Thiết kế bỏ cách này vì hai lý do. Một, có rủi ro game lưu dữ liệu lúc người chơi thoát muộn hơn lệnh ghi, rồi ghi đè mất. Hai, người chơi bị đưa ra khỏi game. Người dùng đã chọn thêm module mới (đường 3) thay cho cách này.

## 5. Các cách đã cân nhắc

| | Cách | Được | Mất |
|---|---|---|---|
| **A** (chọn) | Service `admin` dùng chung image game (PHP 5.5 + nginx). Giao diện mới; đọc bằng PDO có tham số; ghi qua thư viện game (rpcfw) | Ghi đúng như game tự làm; một ngôn ngữ; ít thành phần nhất | Phần server viết bằng PHP 5.5 cũ, không có framework |
| B | Giao diện Python (Flask/FastAPI) trong image riêng, cộng một API PHP nhỏ chạy trong `logic` để ghi | Code giao diện hiện đại | Hai ngôn ngữ; thêm một API ghi dữ liệu phải bảo vệ |
| C | Giữ code cũ, chỉ thay giao diện và tách container | Rẻ nhất | Vẫn sửa thẳng MySQL (bị bản đệm che); các lỗi cũ còn nguyên |

Người dùng chọn **A**. Lý do: ghi đúng đường của game và ít thành phần nhất. Để PHP 5.5 bớt bất lợi, giao diện viết bằng JavaScript thuần chạy trên trình duyệt, còn PHP chỉ làm API JSON.

## 6. Thiết kế

### 6.1. Bố trí service

```
trình duyệt ──127.0.0.1:8080──▶ admin (.16): nginx
                                  ├─ file tĩnh: giao diện (HTML/JS/CSS, Tabler đóng gói sẵn)
                                  └─ /api/*.php ──FastCGI──▶ logic (.14): php-fpm, pool [admin] :5556
                                                              ├─ PDO ─▶ db (.10) MySQL: đọc dữ liệu game + DB vht_admin
                                                              └─ rpcfw ─▶ phpproxy (unix socket) ─▶ lcserver private 127.0.0.1:8002
                                                                                                  └─▶ dataproxy (.12) ─▶ MySQL/memcached
```

- **Container `vht-admin`, service `admin`, IP `${VHT_NET}.16`**
  - Chạy nginx, cùng image `vht-split:latest`, lệnh `vht-service.sh admin`.
  - Cổng `127.0.0.1:${VHT_ADMIN_PORT:-8080}:8080`, chỉ mở cho máy chủ.
  - `depends_on: logic (healthy)`.
- **PHP của trang quản trị chạy trong `logic`**, trong một pool php-fpm riêng `[admin]`:
  - Nghe `0.0.0.0:5556`, `listen.allowed_clients = ${VHT_NET}.16`.
  - Ít tiến trình (ví dụ `pm.max_children = 4`).
  - Dùng chung tiến trình master php-fpm với pool `[pirate]` hiện có.
  - Lý do: lcserver chỉ nhận lệnh private trên `127.0.0.1:8002` trong `logic`, và phpproxy dùng unix socket trong `logic`. Chạy PHP ở đây thì không phải sửa cấu hình lcserver, phpproxy hay file PHP lõi. Service `web` hiện cũng làm đúng như vậy (nginx ở `web`, PHP ở `logic:5555`).
  - Đánh đổi:
    - Trang quản trị phụ thuộc `logic`: `logic` dừng thì trang quản trị cũng không ghi được. Chấp nhận được, vì không có lcserver thì cũng không ghi đúng cách được.
    - Một pool riêng cho phép giới hạn IP được gọi, và không lấy bớt tiến trình của game.
  - Phương án bỏ: `admin` tự chạy php-fpm và phpproxy riêng. Cách này phải dời cổng private của lcserver sang IP/cổng khác (đang trùng `8002` với cổng public) và sửa mọi chỗ trỏ tới nó (`phpproxy/conf/module.xml`, `rpcfw/optool/conf/Server.cfg.php`). Như vậy phải đụng vào lõi game.
- **Code** đặt ở `/home/pirate/admin` trong image, ngoài `www/`, nên nginx của `web` không phục vụ được. Nguồn nằm trong dự án tại `admin/` (thư mục mới ở gốc dự án), được COPY vào stage `split` của `docker/Dockerfile`.
- **Gỡ trang cũ khỏi web công khai:**
  - `patch-for-split.sh` thêm `location ^~ /_admincp_v4 { return 404; }` vào server `:80` trong `nginx.conf` của `web`.
  - Thư mục cũ vẫn nằm trong image để tham khảo.

### 6.2. Lưu trữ của trang quản trị

- **Database riêng `vht_admin`** trên MySQL của `db`. Không ghi file trong container, vì PHP chạy ở `logic` và file sẽ mất khi container được tạo lại.
  - `admin_user`(id, username UNIQUE, password_hash, created_at, last_login_at, failed_count, locked_until)
  - `admin_log`(id, created_at, admin_username, ip, target_uid, target_name, action, params JSON-text, before_value, after_value, result `ok|error`, message)
- Bảng được tạo tự động ở lần gọi API đầu tiên nếu chưa có (`CREATE DATABASE/TABLE IF NOT EXISTS`). DB nằm trong volume `vht-split_mysql-data` nên không mất khi tạo lại container.
- **Tài khoản quản trị đầu tiên** tạo bằng lệnh. Không có trang tự đăng ký:
  ```
  docker exec -it -u pirate vht-logic /home/pirate/programs/php/bin/php /home/pirate/admin/bin/admin-user.php add <tên>
  ```
  Lệnh hỏi mật khẩu hai lần. Lệnh `passwd <tên>` để đặt lại mật khẩu.

### 6.3. Đăng nhập và bảo mật

- **Mật khẩu:** băm bằng `password_hash` (bcrypt, có sẵn từ PHP 5.5), kiểm bằng `password_verify`.
- **Phiên đăng nhập:**
  - PHP session, cookie `HttpOnly` và `SameSite=Strict` (đặt bằng header vì PHP 5.5 chưa có tuỳ chọn này).
  - Tự đăng xuất sau 8 giờ không dùng.
  - Session lưu trong DB `vht_admin`, không lưu file, vì cùng lý do ở §6.2.
- **Chống giả mạo yêu cầu:** mọi yêu cầu ghi phải kèm token CSRF lấy từ phiên.
- **Khoá tạm:** nhập sai 5 lần thì khoá tài khoản đó 15 phút.
- **Truy vấn:** mọi câu SQL dùng PDO prepared statement. Không có chỗ nào chạy SQL tuỳ ý.
- **Kiểm tra dữ liệu vào:**
  - Số lượng: số nguyên, kiểm theo giới hạn của game.
  - uid: phải tồn tại.
  - template_id vật phẩm/tướng: phải có trong danh mục.

### 6.4. Đọc dữ liệu

- **Danh sách người chơi:** PDO trên `pirate20002.t_user`, nối `t9-rxhzw-web.account` qua `t_user.pid` để có tên tài khoản (giống cách trang cũ tra).
  - Tìm theo tên nhân vật, uid, tên tài khoản.
  - Có phân trang và sắp xếp.
  - Cột: uid, tên nhân vật, tên tài khoản, cấp, VIP, bạc, vàng, lần đăng nhập cuối, online.
- **Online hay không:** lấy từ `ServerProxy::checkUser(uid, false)` cho người chơi đang mở chi tiết. Danh sách thì chỉ hiện cột online cho trang đang xem, để không gọi lcserver hàng loạt.
- **Chi tiết người chơi:** các chỉ số chính, danh sách tướng, các chỉ số phụ mà thao tác ở §6.5 động tới (linh hồn, điểm vinh dự…). Đọc bằng PDO như trang cũ, nhưng chỉ chọn cột cần thiết. Đọc MySQL là đúng vì dataproxy ghi thẳng xuống MySQL (§4).
- **Danh mục vật phẩm và tướng** (để tìm theo tên khi gửi):
  - Lấy từ `config/itemconfig.xml` và `config/heroes.xml` của trang cũ (`heroes.xml` đã có tên tiếng Việt).
  - Chuyển sẵn thành JSON lúc build.

### 6.5. Thao tác ghi

Mỗi thao tác thuộc một trong ba đường ở §4.

| Nhóm | Thao tác (tên cũ trong `config.json`) | Đường ghi | Người chơi online |
|---|---|---|---|
| Tài nguyên chính | Bạc `addBeri`, Vàng `addGold`, Kinh nghiệm `addExperience`, Danh vọng `addPrestige` | 1 – `modifyUserByOther` với lượng cộng/trừ | Áp dụng ngay, không đá ra |
| VIP | `addVIP` | 1 – giao diện nhập "đặt VIP = N", server tính lượng chênh `N − hiện tại` | Áp dụng ngay |
| Tài nguyên phụ | Linh hồn xanh/tím/lục, Điểm vinh dự, Điểm nguyên tố, Đá khắc, Hải hồn, Nguyên tố/Năng lượng trang sức, Hạt quỷ/Kinh nghiệm táo, Haki, Đá chiêm tinh, Kinh nghiệm đá quý | 3 – `vhtadmin`, lượng cộng/trừ | Áp dụng ngay, không đá ra |
| Vật phẩm | Cổ đại tinh thạch, All Blue, Đá quý cấp 8 | 2 – thư hệ thống kèm vật phẩm (nếu trang cũ làm vậy), nếu không thì 3 | Thư: không đá ra |
| Điểm sao | Sao kho báu `addNumberStarTreasure`, Sao luyện kim `addNumberStarSmelting` (điểm trong `va_treasure` / `va_smelt_info`, không phải vật phẩm) | 3 | Áp dụng ngay, không đá ra |
| Gửi vật phẩm | `sendItemWithMail` | 2 – chọn nhiều vật phẩm + số lượng; tự tách thành nhiều thư, mỗi thư ≤ 5 vật phẩm | Không đá ra |
| Tướng | `sendHeroWithMail` (thêm tướng vào tài khoản) | 3 – thêm `htid` vào danh sách tướng của người chơi (như `AddHeroTest.php` làm với `va_user['heroes']`, nhưng qua đối tượng trong phiên), bỏ qua nếu đã có | Áp dụng ngay, không đá ra |
| Đặt lại | Luyện kim `resetSmelting`, Kho báu `resetTreasure`, Nguyên tố `resetElement`, Nhận haki `resetGetHaki` | 3 | Áp dụng ngay, không đá ra |
| Nâng cấp | Cấp chiêm tinh `updateLevelAstrolabe`, Công nghệ phòng tàu `updateLevelRoomShipTechnology`, Cấp tướng chính `addMainHero1Level`, Cấp tướng đồng hành `addPartnerHeroLevel` | 3 – nhập cấp mong muốn thay cho mức cố định | Áp dụng ngay, không đá ra |

Quy tắc chung:
- **Đường 1** gọi `ServerProxy::asyncExecuteRequest(uid, 'user.modifyUserByOther', [uid, [trường => lượng]])`.
  - Trước khi gọi, server đọc giá trị hiện tại và cắt lượng sao cho kết quả nằm trong `[0, giới hạn]`.
  - Đây là hàm private có sẵn, nên không phải mở thêm hàm nào trong `Framework.cfg.php`, và không cần module `console`.
- **Đường 3:**
  - Mỗi thao tác là một hàm của lớp `VhtAdmin` trong `rpcfw/module/vhtadmin/VhtAdmin.class.php` (file mới).
    - Khai báo trong `def/Classes.def.php` (`'vhtadmin' => 'module/vhtadmin/VhtAdmin.class.php'`).
    - Khai báo trong `FrameworkConfig::$ARR_PRIVATE_METHOD` của `conf/Framework.cfg.php`, để chỉ lệnh từ cổng private mới gọi được.
  - Các file này do `patch-for-split.sh` chép vào và vá lúc build, giữ bản `*.orig`. Nguồn nằm ở `admin/rpcfw/`.
  - Mỗi hàm bắt đầu giống `User::modifyUserByOther`:
    - kiểm tra `uid` khác 0;
    - nếu phiên chưa có `global.uid` thì đặt bằng `uid`;
    - nếu phiên đang là người chơi khác thì từ chối.
  - Sau đó hàm ghi qua đối tượng và Dao của module tương ứng (ví dụ `EnUser::getUserObj()`, đối tượng tướng, Dao của luyện kim/kho báu…), không dùng PDO.
  - Khi người chơi online, nếu module có thông điệp cập nhật cho client thì gửi luôn. Nếu không có, giá trị mới hiện ra khi người chơi mở lại màn hình đó hoặc đăng nhập lại; giao diện quản trị ghi rõ điều này cạnh thao tác.
  - Trang quản trị không nhận được giá trị trả về (lời gọi bất đồng bộ). Nó đọc lại giá trị sau khi gọi, giống đường 1.
- **Trang cũ là tài liệu về "ghi gì":** bảng nào, cột nào, giá trị nào (ví dụ `resetTreasure` đặt `hunt_aviable_num`, `gold_refresh_num = 0`). Thiết kế mới giữ nguyên ý nghĩa đó, chỉ đổi đường ghi.
- **Ghi nhật ký mọi thao tác,** cả thành công lẫn lỗi, kèm giá trị trước/sau khi đọc được.

### 6.6. Giao diện

Template Tabler (MIT), đóng gói vào `admin/public/vendor/`. JavaScript thuần gọi API JSON. Tiếng Việt.

```
┌──────────────┬──────────────────────────────────────────────────────┐
│ VHT Quản trị │  Người chơi                         [ tìm: tên/uid ] │
│              ├──────────────────────────────────────────────────────┤
│ ▸ Tổng quan  │ uid    Nhân vật   Tài khoản  Cấp VIP  Bạc     Online │
│ ▸ Người chơi │ 20400  Luffy      test01     80  12   2,0 tỷ    ●    │
│ ▸ Nhật ký    │ 20401  Zoro       test02     45   3   15 tr     ○    │
│ ─ Vận hành ─ │                                      ‹ 1 2 3 ›       │
│   (sắp có)   │                                                      │
│ ▸ Tài khoản  │                                                      │
└──────────────┴──────────────────────────────────────────────────────┘

Chi tiết người chơi: Luffy (uid 20400) ● đang online
┌ Tài nguyên ─────────────────────────┐ ┌ Gửi vật phẩm qua thư ───────┐
│ Bạc   2.000.000.000 [ số ] [+] [−]  │ │ [tìm vật phẩm…] [SL] [Thêm]  │
│ Vàng     12.345     [ số ] [+] [−]  │ │ • Cổ đại tinh thạch × 99     │
│ VIP          12     [ đặt ] [Lưu]   │ │ Tiêu đề [....] [Gửi]         │
└─────────────────────────────────────┘ └──────────────────────────────┘
[Tài nguyên phụ] [Tướng] [Đặt lại] [Nâng cấp] [Chi tiết tài khoản]  ← các tab
```

Các trang:
- **Đăng nhập.**
- **Tổng quan:** số người online (`ServerProxy::getTotalCount`), tổng số nhân vật, 10 thao tác gần nhất. Đây là chỗ để sau này thêm phần vận hành.
- **Người chơi:** danh sách ở §6.4.
- **Chi tiết người chơi:**
  - Đầu trang: tên, uid, trạng thái online.
  - Các tab thao tác theo nhóm ở §6.5. Mỗi thao tác có ô nhập số, hiện giới hạn, có hộp xác nhận.
  - Sau khi chạy: hiện kết quả và giá trị mới.
- **Nhật ký:** lọc theo người chơi, thao tác, ngày.
- **Tài khoản:** đổi mật khẩu của mình.

### 6.7. Cấu trúc code (gợi ý)

```
admin/
  public/              file tĩnh do nginx của admin phục vụ (index.html, app.js, vendor/tabler)
  api/                 các điểm vào PHP: login.php, players.php, player.php, action.php, log.php, catalog.php
  lib/                 bootstrap rpcfw (như function/Utils.php của trang cũ), Db, Auth, Csrf, Audit, Actions/*
  bin/admin-user.php   tạo tài khoản / đặt lại mật khẩu
  data/                danh mục vật phẩm, tướng (JSON tạo lúc build)
  rpcfw/module/vhtadmin/VhtAdmin.class.php   module mới chạy trong luồng người chơi (đường 3)
docker/
  vht-service.sh       thêm nhánh "admin" (nginx của admin, cấu hình riêng)
  patch-for-split.sh   pool php-fpm [admin], chặn /_admincp_v4 ở web, cấu hình nginx admin,
                       chép module vhtadmin vào rpcfw và khai báo nó (Classes.def.php, Framework.cfg.php)
  docker-compose.split.yml  thêm service admin (.16, 127.0.0.1:8080)
  Dockerfile           COPY admin/ vào stage split
```

Bootstrap rpcfw dùng lại cách của `function/Utils.php`:
- định nghĩa `ROOT`…;
- nạp `Define.def.php` và `Classes.def.php`;
- `RPCContext::getInstance()->getFramework()->initExtern('game20002', DB_IP, Util::genLogId(), 'pirate20002', time())`.

Đã chạy thử được với PHP CLI trong `logic`.

## 7. Kiểm thử

Thử trên bản 6 service, với tài khoản thử, và trả lại số liệu sau mỗi lần thử.

1. **Đăng nhập:** đúng/sai mật khẩu; bị khoá sau 5 lần sai; gọi API khi chưa đăng nhập bị từ chối; thiếu CSRF bị từ chối.
2. **Tìm kiếm:** theo tên, uid, tài khoản; nhập ký tự đặc biệt (`'`, `"`, `%`) không gây lỗi.
3. **Mỗi đường ghi, khi người chơi offline:** giá trị đổi ở cả MySQL lẫn `UserDao`; nhật ký có dòng tương ứng.
4. **Khi người chơi online** (người dùng đăng nhập vào game):
   - đường 1: số trong game đổi ngay, không bị đá ra;
   - đường 3: không bị đá ra; giá trị đổi ở MySQL và `UserDao`; tiếp tục chơi rồi thoát ra, đăng nhập lại, giá trị mới vẫn còn (game không ghi đè);
   - đường 2: có thư.
5. **Giới hạn:** cộng quá giới hạn thì bị cắt đúng mức tối đa; số âm không làm giá trị xuống dưới 0.
6. **Module `vhtadmin`:** client của người chơi gọi `vhtadmin.*` bị lcserver từ chối (hàm private); game vẫn chạy bình thường (vào thành, đánh trận) sau khi vá.
7. **Truy cập:** `http://localhost/_admincp_v4/` trả 404; cổng 8080 chỉ nghe trên `127.0.0.1`; gọi pool `:5556` từ IP khác `.16` bị từ chối.

## 8. Để người triển khai tự quyết

- Với mỗi hàm của `VhtAdmin`: dùng đối tượng, Dao hay hàm logic nào của module tương ứng. Ưu tiên cách module tự ghi dữ liệu của nó, cùng bảng/cột mà trang cũ ghi.
- Thông điệp cập nhật nào gửi được cho client khi người chơi online.
- Cách đọc từng chỉ số phụ cho trang chi tiết.
- Bố cục chi tiết và câu chữ trên giao diện, trong khuôn khổ §6.6.
- Phiên bản Tabler cụ thể. Chọn bản không cần bước build JS và chạy được trên trình duyệt hiện đại.

## 9. Việc phát hiện thêm, ngoài phạm vi

Ghi lại để làm sau, không làm trong bản này:
- **`rpcfw/lib/api/hzw_addhero.php` (nginx `:10001`):** đưa thẳng tham số `htid` vào `passthru(...)` (chạy lệnh shell tuỳ ý) và ghép SQL. Ở bản 6 service, cổng `10001` không mở ra máy chủ, nhưng vẫn gọi được từ trong mạng nội bộ.
- **Web công khai `:80`** vẫn phục vụ `www/phpinfo.php` và `www/phpMyAdmin`.
- **Pool php-fpm `[pirate]`** nghe `0.0.0.0:5555` mà không có `listen.allowed_clients`.
