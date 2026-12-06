# Kế hoạch triển khai: trang quản trị mới (service `admin`)

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Mục tiêu:** Thay `_admincp_v4` bằng service Docker `admin` có đăng nhập thật, chọn người chơi, nhập số tuỳ ý, nhật ký, ghi dữ liệu qua đúng đường của game.

**Kiến trúc:**
- Container `vht-admin` (`${VHT_NET}.16`) chạy nginx: phục vụ giao diện tĩnh (Tabler + JS thuần) và chuyển `/api/*.php` sang pool php-fpm `[admin]` (`:5556`) trong `vht-logic`.
- PHP đọc danh sách bằng PDO và ghi bằng ba đường:
  1. `user.modifyUserByOther`;
  2. `MailLogic` gửi thư kèm vật phẩm;
  3. module mới `vhtadmin` trong rpcfw.
- Đường 1 và 3 gọi qua `ServerProxy::asyncExecuteRequest`, nên chạy trong luồng của người chơi.

**Công nghệ:** PHP 5.5.15 (PDO, pdo_mysql, json, openssl), MySQL 5.1, nginx 0.8.54, Tabler (CSS/JS dựng sẵn), bash + curl để kiểm thử.

**Tài liệu thiết kế:** `docs/superpowers/specs/2026-12-06-admin-dashboard-design.md`. Đọc cả hai tài liệu trước khi làm.

## Ràng buộc chung

- Mọi chữ trên giao diện và thông báo lỗi trả về người dùng viết bằng **tiếng Việt có dấu**. Tên định danh trong code viết bằng tiếng Anh.
- Không ghi thẳng bằng PDO vào bảng nào của database game `pirate20002`. PDO chỉ dùng để **đọc** dữ liệu game, và để đọc/ghi database `vht_admin`.
- Mọi câu SQL dùng prepared statement. Không có API nào chạy SQL do người dùng gửi lên.
- Cổng admin publish là `127.0.0.1:${VHT_ADMIN_PORT:-8080}:8080`, không bao giờ là `0.0.0.0`.
- Không tải gì từ CDN lúc chạy. Tabler để trong `admin/public/vendor/tabler/`.
- Không sửa hàm có sẵn của game. Lõi game chỉ được **thêm**:
  - `rpcfw/module/vhtadmin/VhtAdmin.class.php`;
  - một dòng trong `def/Classes.def.php`;
  - một mục `'vhtadmin' => array(...)` trong `FrameworkConfig::$ARR_PRIVATE_METHOD` (`conf/Framework.cfg.php`).
  
  Mỗi file bị vá phải giữ bản `*.orig`.
- Hằng số game: group `game20002`, database game `pirate20002`, database tài khoản `t9-rxhzw-web` (bảng `account`, `t_user.pid = account.id`), database quản trị `vht_admin`.
- IP đọc từ `/etc/vht-split.env` (các khoá `VHT_NET`, `DB`, `CACHE`, `DATA`, `BATTLE`, `LOGIC`, `WEB`, thêm `ADMIN`).
- Giới hạn số (`rpcfw/conf/User.cfg.php`): `belly_num`, `experience_num`, `prestige_num` tối đa `2000000000`; `gold_num` tối đa `214748364`. Chỉ số phụ tối đa `2000000000`. Mọi giá trị không âm.
- Mỗi thư tối đa `MailConf::MAX_ITEMS = 5` vật phẩm. Mỗi lần gửi tối đa 50 vật phẩm (tức tối đa 10 thư).
- Bảo mật đăng nhập:
  - bcrypt qua `password_hash`;
  - sai 5 lần thì khoá 15 phút (900 s);
  - phiên hết hạn sau 8 giờ không dùng (28800 s);
  - cookie `HttpOnly; SameSite=Strict`;
  - yêu cầu ghi (POST) phải có header `X-CSRF-Token` khớp với phiên.
- `asyncExecuteRequest` luôn trả `"ok"` giả. Muốn biết thành công phải đọc lại giá trị: thử lại mỗi 300 ms, tối đa 5 s. Hết thời gian thì báo lỗi "Máy chủ game không phản hồi".
- **Dự án không dùng git.** Thay bước commit bằng bước "chốt": chạy toàn bộ test (`bash admin/tests/run.sh`) và ghi một dòng vào `admin/CHANGELOG.md`.
- Tài khoản thử: uid `20400`. Sau mỗi test có ghi dữ liệu, phải trả lại giá trị cũ (test tự làm việc này).

## Trọng tâm khi review

1. **Người chơi chưa mở tính năng** (không có dòng trong `t_soul`, `t_treasure`, `t_haki`…): thao tác trả lỗi rõ ràng "Người chơi chưa mở tính năng này", không văng exception, nhật ký ghi `error`. Test ở Task 9.
2. **Cộng vượt giới hạn hoặc trừ xuống dưới 0:** lượng cộng bị cắt, kết quả nằm trong `[0, max]`, và thông báo nói rõ là đã cắt. Test ở Task 7.
3. **Phiên hết hạn hoặc thiếu CSRF** giữa chừng: API trả JSON 401/403, giao diện tự quay về trang đăng nhập và không mất dữ liệu đang nhập. Test ở Task 4 (API) và Task 12 (giao diện).
4. **Tìm tên có dấu tiếng Việt hoặc ký tự `'` `"` `%` `_`:** không lỗi SQL; `%` và `_` được hiểu là ký tự thường, không phải ký tự đại diện. Test ở Task 5.
5. **Máy chủ game không phản hồi, hoặc uid không có thật** (đọc lại mãi không đổi): API trả lỗi trong khoảng 5 s, không treo, nhật ký ghi `error`. Test ở Task 7.

---

## Cấu trúc file

```
admin/                                   (thư mục mới ở gốc dự án; vào image tại /home/pirate/admin)
  public/index.html, app.js, app.css     giao diện một trang (Task 12)
  public/vendor/tabler/                  Tabler dựng sẵn (Task 12)
  api/*.php                              điểm vào API JSON (Task 2, 4, 5, 6, 7, 8, 11)
  lib/Config.php                         đọc /etc/vht-split.env + hằng số (Task 1)
  lib/Rpcfw.php                          nạp thư viện game (Task 1)
  lib/Db.php, Schema.php                 PDO + tạo DB vht_admin (Task 3)
  lib/Api.php                            trả JSON, đọc body, bắt lỗi (Task 2)
  lib/Session.php, Auth.php, Csrf.php    phiên trong DB, đăng nhập, CSRF (Task 4)
  lib/Audit.php                          nhật ký (Task 4)
  lib/Players.php                        danh sách/chi tiết người chơi (Task 5)
  lib/Catalog.php                        danh mục vật phẩm/tướng (Task 6)
  lib/GameWrite.php                      gọi lcserver + chờ đọc lại (Task 7)
  lib/Actions.php                        bảng thao tác + chạy thao tác (Task 7–10)
  lib/MailSender.php                     gửi thư kèm vật phẩm (Task 8)
  lib/Readers.php                        đọc giá trị hiện tại của từng thao tác (Task 7–10)
  bin/admin-user.php                     tạo tài khoản / đổi mật khẩu (Task 3)
  rpcfw/module/vhtadmin/VhtAdmin.class.php   module mới chạy trong luồng người chơi (Task 9–10)
  tools/build_catalog.py                 XML trang cũ → data/*.json (Task 6)
  tools/patch-rpcfw.sh                   chép + khai báo module vhtadmin (Task 9)
  tools/sync.sh                          đẩy code vào container đang chạy, dùng khi phát triển (Task 1)
  tests/run.sh                           chạy toàn bộ test (Task 1)
  tests/lib.sh                           assert cho bash + curl có cookie (Task 1)
  tests/php/TestLib.php, *_test.php      test PHP chạy trong vht-logic (Task 1)
  tests/http/*_test.sh                   test HTTP qua 127.0.0.1:8080 (Task 2)
  CHANGELOG.md
docker/patch-for-split.sh                ADMIN IP, pool [admin], nginx admin, chặn /_admincp_v4, gọi patch-rpcfw.sh (Task 2, 9)
docker/vht-service.sh                    nhánh "admin" (Task 2)
docker/docker-compose.split.yml          service admin (Task 2)
docker/Dockerfile, Dockerfile.dockerignore   COPY admin/ vào stage split (Task 2)
docker/README.md                         mục trang quản trị (Task 13)
```

---

### Task 1: Khung test và nạp thư viện game

**Files:**
- Create: `admin/lib/Config.php`, `admin/lib/Rpcfw.php`, `admin/tools/sync.sh`, `admin/tests/run.sh`, `admin/tests/lib.sh`, `admin/tests/php/TestLib.php`, `admin/tests/php/boot_test.php`, `admin/CHANGELOG.md`

**Interfaces:**
- Produces:
  - `Config::get(string $key): string`. Đọc `/etc/vht-split.env` bằng `parse_ini_file`. Thiếu khoá thì ném `Exception`.
  - Hằng số: `Config::GROUP = 'game20002'`, `Config::GAME_DB = 'pirate20002'`, `Config::T9_DB = 't9-rxhzw-web'`, `Config::ADMIN_DB = 'vht_admin'`.
  - `Rpcfw::boot(): void`. Gọi nhiều lần vẫn an toàn. Làm như `www/_admincp_v4/function/Utils.php`: định nghĩa `ROOT`…, nạp `Define.def.php`, `SimpleBtstore.php` nếu thiếu `btstore_get`, `Classes.def.php`, đăng ký autoload bằng `spl_autoload_register` (không dùng `__autoload`), rồi `initExtern(Config::GROUP, Config::get('DB'), Util::genLogId(), Config::GAME_DB, time(), 0)`.
  - `TestLib`: `t_assert_eq($expected, $actual, string $msg)`, `t_assert_true($cond, string $msg)`, `t_run(array $tests)` (in `PASS`/`FAIL` từng test, exit 1 nếu có FAIL).
  - `tests/lib.sh`: `assert_eq EXPECTED ACTUAL MSG`, `http GET|POST PATH [JSON]` (curl tới `http://127.0.0.1:${VHT_ADMIN_PORT:-8080}`, có cookie jar, gửi `X-CSRF-Token: $CSRF` khi biến này có giá trị; in body, đặt `$HTTP_STATUS`).
  - `tools/sync.sh`: dùng `docker cp` chép `admin/` vào `/home/pirate/admin` của cả `vht-logic` và `vht-admin` (bỏ qua container nào không chạy), rồi `chown -R 500:500`. Trên Git Bash phải đặt `MSYS_NO_PATHCONV=1`.
  - `tests/run.sh`: gọi `sync.sh`; chạy mọi `tests/php/*_test.php` bằng `docker exec -u pirate vht-logic /home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini <file>`; chạy mọi `tests/http/*_test.sh`; exit khác 0 nếu có test hỏng. Khi có `NO_SYNC=1` thì bỏ bước `sync.sh`.

- [ ] **Step 1: Viết test `boot_test.php`:**
  - `test_config_reads_logic_ip`: `Config::get('LOGIC')` khớp `/^\d+\.\d+\.\d+\.14$/`.
  - `test_rpcfw_boot_twice`: gọi `Rpcfw::boot()` hai lần, không lỗi.
  - `test_userdao_reads_test_user`: `UserDao::getUserFieldsByUid(20400, array('uid'))['uid'] == 20400`.
  - `test_serverproxy_count`: `is_int((new ServerProxy())->getTotalCount())`.
- [ ] **Step 2:** Chạy `bash admin/tests/run.sh`. Mong đợi: FAIL vì chưa có `Config`.
- [ ] **Step 3:** Viết `Config.php`, `Rpcfw.php`, `TestLib.php`, `lib.sh`, `sync.sh`, `run.sh` theo Interfaces.
- [ ] **Step 4:** Chạy `bash admin/tests/run.sh`. Mong đợi: 4 PASS. Cảnh báo "PHP Startup … module API" của PHP CLI là bình thường; `run.sh` lọc bỏ khi in.
- [ ] **Step 5: Chốt.**

### Task 2: Hạ tầng Docker cho service `admin`

**Files:**
- Modify: `docker/patch-for-split.sh`, `docker/vht-service.sh`, `docker/docker-compose.split.yml`, `docker/Dockerfile`, `docker/Dockerfile.dockerignore`
- Create: `admin/conf/nginx-admin.conf`, `admin/conf/fpm-admin.conf`, `admin/lib/Api.php`, `admin/api/ping.php`, `admin/public/index.html` (tạm), `admin/tests/http/infra_test.sh`

**Interfaces:**
- Produces:
  - `Api::json($data, int $status = 200): void` (in rồi `exit`).
  - `Api::error(string $code, string $message, int $status): void`. Body là `{"error":{"code":..,"message":..}}`.
  - `Api::input(): array`. Body JSON của POST; không phải JSON thì trả `array()`.
  - `Api::method(string $m): void`. Sai method thì trả 405.
  - `Api::boot(): void`. Đặt `set_exception_handler`: ghi lỗi vào `error_log`, trả 500 với thông báo "Lỗi máy chủ". Đặt header `Content-Type: application/json; charset=utf-8`.
  - `GET /api/ping.php` → `{"ok":true}`.
  - `/etc/vht-split.env` có thêm `ADMIN=$N.16`.

- [ ] **Step 1: Viết `infra_test.sh`:**
  - `GET /` → 200;
  - `GET /api/ping.php` → 200 và body `{"ok":true}`;
  - `curl -o /dev/null -w '%{http_code}' http://127.0.0.1/_admincp_v4/` → `404`;
  - `docker exec vht-web bash -c '</dev/tcp/<LOGIC>/5556'` phải thất bại, hoặc FastCGI bị đóng (php-fpm từ chối IP không phải `.16`);
  - `docker port vht-admin 8080` in `127.0.0.1:8080`.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL vì chưa có container.
- [ ] **Step 3: Sửa `patch-for-split.sh`:**
  - Thêm `ADMIN=$N.16` (vào biến và vào `vht-split.env`).
  - Nối `admin/conf/fpm-admin.conf` vào cuối `programs/php/etc/php-fpm.conf` (thay `__ADMIN_IP__`). Pool `[admin]`:
    ```
    listen = 0.0.0.0:5556
    listen.allowed_clients = __ADMIN_IP__
    user = pirate
    group = pirate
    pm = dynamic
    pm.max_children = 4
    pm.start_servers = 1
    pm.min_spare_servers = 1
    pm.max_spare_servers = 2
    php_admin_value[error_log] = /home/pirate/admin/log/php-error.log
    ```
  - Sinh `programs/nginx/conf/admin.conf` từ `admin/conf/nginx-admin.conf` (thay `__LOGIC_IP__`). Nội dung: một server `listen 8080`, `root /home/pirate/admin/public`, `location /api/ { fastcgi_pass __LOGIC_IP__:5556; include fastcgi_params; fastcgi_param SCRIPT_FILENAME /home/pirate/admin$fastcgi_script_name; }`, `location ~ /\. { return 404; }`. Phần `events/http` lấy giống `nginx.conf`, nhưng `worker_processes 1`, `pid logs/admin.pid`, `access_log logs/admin.access.log`.
  - Chèn `location ^~ /_admincp_v4 { return 404; }` vào server `listen 80` của `nginx.conf`. Kiểm bằng `grep -q`.
  - Tạo `/home/pirate/admin/log` (chown 500).
- [ ] **Step 4:** `vht-service.sh`: thêm nhánh `admin)`, chạy `exec $P/programs/nginx/sbin/nginx -c $P/programs/nginx/conf/admin.conf -g 'daemon off;'`. Thêm `admin` vào dòng usage.
- [ ] **Step 5:** `docker-compose.split.yml`: thêm service `admin` (`<<: *vht`, `container_name: vht-admin`, `command: ["admin"]`, IP `.16`, `ports: ["127.0.0.1:${VHT_ADMIN_PORT:-8080}:8080"]`, `depends_on: logic: service_healthy`, healthcheck `</dev/tcp/127.0.0.1/8080`).
- [ ] **Step 6:** `Dockerfile` stage `split`: `COPY --chown=500:500 admin/ /home/pirate/admin/` trước `RUN … patch-for-split.sh`. Thêm `!admin` (và `!admin/**` nếu cú pháp file cần) vào `Dockerfile.dockerignore`.
- [ ] **Step 7:** Build và chạy lại:
  ```
  MSYS_NO_PATHCONV=1 docker compose -f docker/docker-compose.split.yml up -d --build
  ```
  Đợi tất cả healthy (`docker compose … ps`). Build lại `logic` sẽ ngắt phiên của người đang chơi, nên báo người dùng trước khi chạy.
- [ ] **Step 8:** Chạy `bash admin/tests/run.sh`. Mong đợi: các test của Task 1 và 2 đều PASS. Mở `http://localhost/` để chắc game vẫn vào được.
- [ ] **Step 9: Chốt.**

### Task 3: Database `vht_admin` và lệnh quản lý tài khoản

**Files:**
- Create: `admin/lib/Db.php`, `admin/lib/Schema.php`, `admin/bin/admin-user.php`, `admin/tests/php/schema_test.php`

**Interfaces:**
- Produces:
  - `Db::game(): PDO`, `Db::t9(): PDO`, `Db::admin(): PDO`.
    - DSN `mysql:host=<DB>;dbname=...;charset=utf8`, user `root`, mật khẩu rỗng.
    - `ERRMODE_EXCEPTION`, `EMULATE_PREPARES=false`, `FETCH_ASSOC`.
    - Mỗi hàm giữ một kết nối dùng lại.
    - `Db::admin()` gọi `Schema::ensure()` ở lần đầu.
  - `Schema::ensure(): void`. Chạy `CREATE DATABASE IF NOT EXISTS vht_admin DEFAULT CHARSET utf8` rồi tạo ba bảng `ENGINE=InnoDB DEFAULT CHARSET=utf8`:
    - `admin_user(id INT UNSIGNED AUTO_INCREMENT PK, username VARCHAR(32) UNIQUE NOT NULL, password_hash VARCHAR(255) NOT NULL, created_at INT UNSIGNED NOT NULL, last_login_at INT UNSIGNED NULL, failed_count INT UNSIGNED NOT NULL DEFAULT 0, locked_until INT UNSIGNED NOT NULL DEFAULT 0)`
    - `admin_log(id INT UNSIGNED AUTO_INCREMENT PK, created_at INT UNSIGNED NOT NULL, admin_username VARCHAR(32) NOT NULL, ip VARCHAR(45) NOT NULL, target_uid INT UNSIGNED NULL, target_name VARCHAR(64) NULL, action VARCHAR(64) NOT NULL, params TEXT NULL, before_value TEXT NULL, after_value TEXT NULL, result ENUM('ok','error') NOT NULL, message VARCHAR(255) NULL, KEY(target_uid), KEY(created_at))`
    - `admin_session(id VARCHAR(64) PK, data TEXT NOT NULL, updated_at INT UNSIGNED NOT NULL, KEY(updated_at))`
  - CLI `php admin/bin/admin-user.php add <tên>` | `passwd <tên>` | `list`.
    - Đọc mật khẩu hai lần, ẩn ký tự (`stty -echo`). Khi stdin không phải tty thì đọc hai dòng từ stdin (để test dùng được).
    - Tên: `^[a-zA-Z0-9_]{3,32}$`. Mật khẩu: tối thiểu 8 ký tự.
    - `passwd` đồng thời đặt lại `failed_count=0` và `locked_until=0`.

- [ ] **Step 1: Viết `schema_test.php`:**
  - `test_schema_creates_tables`: sau `Schema::ensure()`, `SHOW TABLES FROM vht_admin` có đủ 3 bảng.
  - `test_cli_add_and_verify`: chạy `printf 'matkhau123\nmatkhau123\n' | php admin-user.php add t_test_admin`, exit 0, `password_verify('matkhau123', <hash>)` đúng.
  - `test_cli_rejects_short_password`: mật khẩu 5 ký tự thì exit khác 0.
  - `test_cli_rejects_duplicate`.
  - Cuối test: `DELETE FROM admin_user WHERE username LIKE 't_test_%'`.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết `Db.php`, `Schema.php`, `admin-user.php`.
- [ ] **Step 4:** Chạy `bash admin/tests/run.sh`. Mong đợi: PASS.
- [ ] **Step 5: Chốt.**

### Task 4: Phiên đăng nhập, đăng nhập/đăng xuất, CSRF, nhật ký

**Files:**
- Create: `admin/lib/Session.php`, `admin/lib/Auth.php`, `admin/lib/Csrf.php`, `admin/lib/Audit.php`, `admin/api/login.php`, `admin/api/logout.php`, `admin/api/me.php`, `admin/api/password.php`, `admin/tests/http/auth_test.sh`, `admin/tests/php/audit_test.php`

**Interfaces:**
- Consumes: `Db::admin()`, `Api::*`.
- Produces:
  - `Session::start(): void`.
    - Handler `SessionHandlerInterface` lưu vào `admin_session`.
    - Tên cookie `VHTADMIN`.
    - Tự gửi header `Set-Cookie` có `HttpOnly; SameSite=Strict; Path=/`.
    - Phiên không dùng quá 28800 s thì huỷ.
    - Gọi `session_regenerate_id(true)` khi đăng nhập.
  - `Auth::login(string $username, string $password, string $ip): array`. Trả `array('ok'=>true)`, hoặc `array('ok'=>false, 'code'=>'bad_credentials'|'locked', 'until'=>int)`.
    - Sai thì `failed_count++`. Tới 5 thì `locked_until = now+900` và đặt lại `failed_count = 0`.
    - Tên không tồn tại cũng trả `bad_credentials`.
    - Mỗi lần đăng nhập, thành công hay không, ghi `Audit::log` với action `login`.
  - `Auth::user(): ?string`. `Auth::requireUser(): string`: chưa đăng nhập thì `Api::error('unauthorized', 'Phiên đăng nhập đã hết, hãy đăng nhập lại', 401)`.
  - `Auth::logout(): void`. `Auth::changePassword(string $user, string $old, string $new): bool`.
  - `Csrf::token(): string`: 32 byte từ `openssl_random_pseudo_bytes`, hex, lưu trong phiên. `Csrf::require(): void`: so header `X-CSRF-Token` bằng so sánh hằng thời gian (tự viết, PHP 5.5 chưa có `hash_equals`). Sai thì 403, code `csrf`.
  - `Audit::log(array $e): void` với các khoá: `admin`, `ip`, `uid`, `name`, `action`, `params` (mảng, lưu bằng `json_encode(…, JSON_UNESCAPED_UNICODE)`), `before`, `after`, `result`, `message`.
  - `Audit::query(array $f, int $page, int $perPage = 50): array('rows'=>[], 'total'=>int)`. Bộ lọc: `uid`, `action`, `admin`, `from`, `to` (timestamp). Sắp mới nhất trước.
  - API:
    - `POST /api/login.php {username,password}` → `{"user":..,"csrf":..}`, 401 `bad_credentials`, 423 `locked` (kèm `until`).
    - `POST /api/logout.php`.
    - `GET /api/me.php` → `{"user":..,"csrf":..}` hoặc 401.
    - `POST /api/password.php {old,new}`.
    - Mọi API ghi từ đây về sau gọi `Auth::requireUser()` rồi `Csrf::require()`.

- [ ] **Step 1: Viết `auth_test.sh`.** Tạo trước tài khoản `t_test_admin` bằng CLI, xoá khi test xong.
  - `me` khi chưa đăng nhập → 401;
  - login sai → 401;
  - login đúng → 200, có `csrf`;
  - `me` → 200;
  - `POST /api/logout.php` thiếu CSRF → 403, có CSRF → 200;
  - sai 5 lần liền → lần thứ 5 trả 423, lần 6 với mật khẩu **đúng** vẫn 423;
  - `passwd` qua CLI mở khoá được;
  - header `Set-Cookie` chứa `HttpOnly` và `SameSite=Strict`.
- [ ] **Step 2: Viết `audit_test.php`:** `test_audit_roundtrip` (ghi một dòng có `params` chứa chữ "Bạc", đọc lại đúng chữ đó); `test_audit_filter_uid`.
- [ ] **Step 3:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 4:** Viết các lib và API theo Interfaces.
- [ ] **Step 5:** Chạy `bash admin/tests/run.sh`. Mong đợi: PASS.
- [ ] **Step 6: Chốt.**

### Task 5: Danh sách và chi tiết người chơi

**Files:**
- Create: `admin/lib/Players.php`, `admin/api/players.php`, `admin/api/player.php`, `admin/tests/php/players_test.php`

**Interfaces:**
- Consumes: `Db::game()`, `Db::t9()`, `Rpcfw::boot()`.
- Produces:
  - `Players::search(string $q, int $page, int $perPage, string $sort): array('rows'=>[], 'total'=>int)`.
    - `$perPage` tối đa 100.
    - `$sort` thuộc `uid|uname|level|vip|belly_num|gold_num|last_login_time`, có thể thêm `-` ở đầu để sắp giảm dần. Giá trị lạ thì dùng `uid`.
    - Lọc `t_user.dtime = 0`.
    - `$q` là số thì khớp đúng `uid`, **hoặc** khớp `uname`/`account.name` theo `LIKE`.
    - Phải escape `\`, `%`, `_` trong `$q` trước khi bọc `%…%`.
    - Tên tài khoản lấy từ `t9-rxhzw-web.account` theo `id = t_user.pid`: chạy truy vấn thứ hai theo danh sách pid, rồi ghép trong PHP (hai database khác nhau).
    - Cột trả về: `uid, uname, account, level, vip, belly_num, gold_num, last_login_time`. Cấp lấy từ tướng chính: `t_hero.level` với `hid = t_user.master_hid`; nếu trang cũ lấy cấp theo cách khác thì làm theo trang cũ.
  - `Players::online(array $uids): array(uid=>bool)`. Gọi `ServerProxy::checkUser($uid, false)` cho từng uid, tối đa 100 uid.
  - `Players::detail(int $uid): ?array`. Gồm: các cột chính ở trên, `online`, `heroes` (htid, tên lấy từ `Catalog`, cấp; gọi `Catalog` khi Task 6 xong, trước đó trả htid), `secondary` (= `Readers::secondary($uid)`, thêm ở Task 9).
  - API (cần đăng nhập):
    - `GET /api/players.php?q=&page=&per_page=&sort=`: trả cả `online` cho các dòng của trang.
    - `GET /api/player.php?uid=`: 404 `not_found` nếu không có.

- [ ] **Step 1: Viết `players_test.php`:**
  - `test_search_by_uid_exact`: `search('20400', …)` có dòng uid 20400 đứng đầu;
  - `test_search_percent_is_literal`: `search('%', …)['total'] == 0`, trừ khi có tên chứa `%`;
  - `test_search_quote_safe`: `search("a'b\"c", …)` không ném lỗi;
  - `test_search_vietnamese`: lấy `uname` có ký tự ngoài ASCII trong DB (nếu có), tìm bằng chuỗi con và thấy;
  - `test_sort_whitelist`: `search('', 1, 10, 'uid; DROP')` vẫn chạy và trả rows;
  - `test_detail_unknown_uid_null`: `detail(999999999) === null`;
  - `test_online_returns_bool`.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết `Players.php` và hai API.
- [ ] **Step 4:** Chạy test. Mong đợi: PASS.
- [ ] **Step 5: Chốt.**

### Task 6: Danh mục vật phẩm và tướng

**Files:**
- Create: `admin/tools/build_catalog.py`, `admin/data/items.json`, `admin/data/heroes.json` (sinh ra), `admin/lib/Catalog.php`, `admin/api/catalog.php`, `admin/tests/php/catalog_test.php`
- Modify: `docker/Dockerfile` (stage split: `RUN python /home/pirate/admin/tools/build_catalog.py`, chạy sau COPY), `admin/tests/run.sh` (chạy `build_catalog.py` trong `vht-logic` trước test PHP)

**Interfaces:**
- Produces:
  - `build_catalog.py`: Python 2.7, chỉ dùng thư viện chuẩn.
    - Đọc `/home/pirate/www/_admincp_v4/config/heroes.xml` (thẻ `heroes`, thuộc tính `htid`, `name`) và `itemconfig.xml` (xem cấu trúc `properties` ở đầu file để biết cột `id`, `name`).
    - Ghi `admin/data/heroes.json` = `[{"htid":int,"name":str}]` và `items.json` = `[{"id":int,"name":str}]`, UTF-8, sắp theo id.
  - `Catalog::items(): array`, `Catalog::heroes(): array`, `Catalog::itemName(int $id): ?string`, `Catalog::heroName(int $htid): ?string`.
  - `Catalog::search(string $kind /* items|heroes */, string $q, int $limit = 30): array`. Khớp id đúng, hoặc tên chứa `$q` không phân biệt hoa/thường (`mb_stripos`).
  - `GET /api/catalog.php?kind=items|heroes&q=` (cần đăng nhập).

- [ ] **Step 1: Viết `catalog_test.php`:**
  - `test_item_120015_exists`: `Catalog::itemName(120015) !== null` (Kim cương cổ đại mà trang cũ dùng);
  - `test_hero_10001_is_usopp`: `stripos(Catalog::heroName(10001), 'Usopp') !== false`;
  - `test_search_by_name`: `Catalog::search('heroes', 'usopp')` có htid 10001;
  - `test_search_limit`.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết `build_catalog.py`, `Catalog.php`, API. Sửa `run.sh` và `Dockerfile`. Gắn tên tướng vào `Players::detail`.
- [ ] **Step 4:** Chạy test. Mong đợi: PASS.
- [ ] **Step 5: Chốt.**

### Task 7: Khung thao tác và đường ghi 1 (tài nguyên chính, VIP)

**Files:**
- Create: `admin/lib/GameWrite.php`, `admin/lib/Readers.php`, `admin/lib/Actions.php`, `admin/api/actions.php`, `admin/api/action.php`, `admin/tests/php/route1_test.php`, `admin/tests/http/action_test.sh`

**Interfaces:**
- Consumes: `Rpcfw::boot()`, `Audit::log`, `Players::detail`.
- Produces:
  - `GameWrite::modifyUser(int $uid, string $field, int $delta): void`. Gọi `(new ServerProxy())->asyncExecuteRequest($uid, 'user.modifyUserByOther', array($uid, array($field => $delta)))`. `$field` phải thuộc `belly_num|gold_num|experience_num|prestige_num|vip`.
  - `GameWrite::callAdmin(int $uid, string $method, array $args): void`. Gọi `asyncExecuteRequest($uid, 'vhtadmin.'.$method, array_merge(array($uid), $args))`. Dùng từ Task 9.
  - `GameWrite::waitFor(callable $check, float $timeout = 5.0, float $interval = 0.3): bool`.
  - `Readers::user(int $uid, string $field): int`. Đọc qua `UserDao::getUserFieldsByUid` (đi qua dataproxy).
  - `Actions::all(): array`. Mỗi phần tử: `key, group, label, route (1|2|3), kind (delta|set|level|reset|mail|hero|pack), min, max, note`. Đây là bảng định nghĩa duy nhất; giao diện lấy về để vẽ form.
  - `Actions::run(int $uid, string $key, array $params, string $admin, string $ip): array`. Trả `array('ok'=>bool, 'before'=>mixed, 'after'=>mixed, 'message'=>string, 'clamped'=>bool)`. Mỗi lần chạy, thành công hay lỗi, đều ghi `Audit::log` đúng một dòng.
  - Thao tác của task này:

    | key | Nhãn | Trường | kind | max |
    |---|---|---|---|---|
    | `belly` | Bạc | `belly_num` | delta | 2000000000 |
    | `gold` | Vàng | `gold_num` | delta | 214748364 |
    | `experience` | Kinh nghiệm | `experience_num` | delta | 2000000000 |
    | `prestige` | Danh vọng | `prestige_num` | delta | 2000000000 |
    | `vip` | VIP | `vip` | set (server tính delta = N − hiện tại) | 12 |

  - Cắt giá trị (delta): `target = min(max(before + delta, 0), max)`, `delta' = target − before`. Nếu `delta' != delta` thì `clamped = true`, và thêm vào message "Đã cắt về giới hạn X". Nếu `delta' == 0` thì không gọi lcserver, trả `ok` với message "Không có gì thay đổi".
  - Sau khi gọi: `waitFor(Readers::user(...) == target)`. Hết giờ thì `ok=false`, message "Máy chủ game không phản hồi, chưa xác nhận được thay đổi".
  - API (cần đăng nhập):
    - `GET /api/actions.php` → `Actions::all()`.
    - `POST /api/action.php {uid, action, value, …}` (cần CSRF) → kết quả `run`. uid không tồn tại thì 404. `value` không phải số nguyên thì 422, message "Số lượng phải là số nguyên".

- [ ] **Step 1: Viết `route1_test.php`.** Mỗi test đọc giá trị gốc và trả lại ở cuối, kể cả khi assert hỏng (dùng `try/finally` qua hàm bọc trong TestLib).
  - `test_belly_minus_then_plus`: `run(20400,'belly',['value'=>-1000])` → `ok`, `after == before-1000`; `Readers::user` và `SELECT belly_num` qua PDO cùng bằng `after`; chạy +1000 để trả lại.
  - `test_clamp_upper`: cộng `PHP_INT_MAX`-ish (`2000000000`) vào `belly` → `after == 2000000000`, `clamped == true`.
  - `test_clamp_lower`: `gold` trừ `before+5` → `after == 0`, `clamped`.
  - `test_vip_set`: đặt VIP = (gốc+1) rồi trả về gốc. Nếu gốc = 12 thì đặt 11 rồi trả về.
  - `test_zero_change_no_call`.
  - `test_unknown_uid_times_out`: `run(999999999,'belly',['value'=>1])` → `ok == false`, xong trong 7 s. Lỗi ở mức API (uid không tồn tại → 404) test trong `action_test.sh`.
  - `test_audit_written`: sau `test_belly_minus_then_plus` có hai dòng `admin_log` với `action='belly'`, `target_uid=20400`, `result='ok'`.
- [ ] **Step 2: Viết `action_test.sh`:**
  - POST thiếu CSRF → 403;
  - `value:"abc"` → 422;
  - uid `999999999` → 404;
  - `GET actions.php` có key `belly`.
- [ ] **Step 3:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 4:** Viết `GameWrite`, `Readers`, `Actions`, hai API.
- [ ] **Step 5:** Chạy `bash admin/tests/run.sh`. Mong đợi: PASS.
- [ ] **Step 6: Chốt.**

### Task 8: Đường ghi 2 – gửi thư kèm vật phẩm

**Files:**
- Create: `admin/lib/MailSender.php`, `admin/tests/php/mail_test.php`
- Modify: `admin/lib/Actions.php`

**Interfaces:**
- Consumes: `Rpcfw::boot()`, `Catalog::itemName`.
- Produces:
  - `MailSender::send(int $uid, string $subject, string $content, array $items /* template_id => qty */): array('mails'=>int, 'item_ids'=>int[])`.
    - Mọi `template_id` phải có trong `Catalog`, mọi qty ≥ 1.
    - Tạo vật phẩm bằng `ItemManager::getInstance()->addItem($tpl, $qty)`, rồi `ItemManager::getInstance()->update()`.
    - Gom id, tối đa 50 id; quá thì ném lỗi "Quá 50 vật phẩm trong một lần gửi" **trước khi** tạo vật phẩm. Ước lượng số id bằng `ceil(qty / ItemAttr::getItemAttr($tpl, ItemDef::ITEM_ATTR_NAME_STACKABLE))`.
    - Chia id thành nhóm 5, mỗi nhóm gọi `MailLogic::sendSysItemMail($uid, MailConf::DEFAULT_TEMPLATE_ID, $subject, $content, $chunk)`.
    - Tiêu đề rỗng thì dùng "Quà từ quản trị viên".
  - Thao tác mới trong `Actions`:
    - `send_items`: kind `mail`, params `{items:[{id,qty}], subject, content}`.
    - Ba gói của trang cũ, kind `pack`, params `{stacks:int}` (mặc định 1, tối đa 10): mỗi vật phẩm `qty = stackable × stacks`, mỗi nhóm của gói là một lần `send`.
      - `pack_ancient_crystal`: `[120015]`, mặc định `stacks=5`.
      - `pack_all_blue`: 10 nhóm id liệt kê trong `addItemNumberAllBlue` (`DatabaseManager.php:429-472`).
      - `pack_gem_lv8`: `[40071..40075]` và `[40076, 40077]`.
  - `before`/`after` của các thao tác này: số thư chưa đọc của người chơi trong `t_mail`, đọc qua PDO (bảng thư chỉ thêm dòng, đọc từ MySQL là đúng).

- [ ] **Step 1: Viết `mail_test.php`:**
  - `test_send_one_item`: gửi 1 × 120015 cho 20400 → `mails == 1`; trong `t_mail` có thêm 1 dòng cho uid 20400 với tiêu đề vừa gửi.
  - `test_split_into_mails`: gửi 7 vật phẩm khác nhau (lấy 7 id hợp lệ từ `Catalog`), mỗi loại qty 1 → `mails == 2`.
  - `test_over_limit_rejected_before_create`: qty quá 50 id → ném lỗi; số dòng `t_item` không đổi.
  - `test_unknown_template_rejected`.

  Test để lại thư trong hộp thư người chơi thử. Ghi rõ điều này trong test, không xoá thẳng `t_mail`.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết `MailSender`. Thêm 4 thao tác vào `Actions`.
- [ ] **Step 4:** Chạy test. Mong đợi: PASS.
- [ ] **Step 5: Chốt.**

### Task 9: Module `vhtadmin` và tài nguyên phụ

**Files:**
- Create: `admin/rpcfw/module/vhtadmin/VhtAdmin.class.php`, `admin/tools/patch-rpcfw.sh`, `admin/tests/php/vhtadmin_secondary_test.php`, `admin/tests/http/vhtadmin_private_test.sh`
- Modify: `docker/patch-for-split.sh` (gọi `patch-rpcfw.sh`), `admin/tools/sync.sh` (sau khi chép vào `vht-logic`, chạy `patch-rpcfw.sh` trong đó), `admin/lib/Actions.php`, `admin/lib/Readers.php`, `admin/lib/Players.php` (`secondary`)

**Interfaces:**
- Consumes: `GameWrite::callAdmin`, `GameWrite::waitFor`.
- Produces:
  - `patch-rpcfw.sh` (chạy được nhiều lần, giữ `*.orig`):
    - chép `admin/rpcfw/module/vhtadmin/` vào `/home/pirate/rpcfw/module/vhtadmin/`;
    - thêm `'vhtadmin' => 'module/vhtadmin/VhtAdmin.class.php',` sau dòng `'user' => …` trong `def/Classes.def.php`;
    - thêm `'vhtadmin' => array('addSecondary' => true, 'addStars' => true, 'addHero' => true, 'reset' => true, 'setLevel' => true),` vào đầu `$ARR_PRIVATE_METHOD` trong `conf/Framework.cfg.php`;
    - sau khi vá, `php -l` cả hai file phải qua.
  - `class VhtAdmin`. Mọi hàm public nhận `$uid` đầu tiên và chạy bước bảo vệ giống `User::modifyUserByOther` (`module/user/User.class.php:597-617`); uid lệch phiên thì ném `Exception('fake')`. Mọi hàm trả `'ok'`, hoặc trả `'not_open'` khi người chơi chưa có dữ liệu của tính năng đó.
  - `VhtAdmin::addSecondary(int $uid, string $key, int $delta): string`. `$key` và chỗ ghi ứng với hàm cũ trong `www/_admincp_v4/function/DatabaseManager.php`:

    | key | Nhãn | Hàm cũ (bảng.cột) |
    |---|---|---|
    | `soul_blue` / `soul_purple` / `soul_green` | Linh hồn xanh/tím/lục | `addSoulBlue/Purple/Green` (`t_soul.blue/purple/green`) |
    | `honour_point` | Điểm vinh dự | `addHonourPoint` (`t_honourshop.honour_point`) |
    | `element_score` | Điểm nguyên tố | `addElementScore` (`t_element_sys.element_score`) |
    | `carved_stone` | Đá khắc | `addCarvedStone` (`t_cruise.carved_stone`; **chỉ** cộng đá, không đặt lại lượt xúc xắc như hàm cũ) |
    | `seasoul_num` | Hải hồn | `addSeaSoulNum` (`t_seasoul.seasoul_num`) |
    | `jewelry_element` / `jewelry_energy` | Nguyên tố / Năng lượng trang sức | `addJewelryElement/Energy` (`t_jewelry.element/energy`) |
    | `demon_kernel` / `apple_experience` | Hạt quỷ / Kinh nghiệm táo | `addAppleFactory…` (`t_apple_factory.*`) |
    | `haki` | Haki | `addHakiNumber` (qua `HakiLogic::updateHakiInfo`) |
    | `astrolabe_stone` | Đá chiêm tinh | `addAstrolabeStoneNumber` (`t_astrolabe_stone.stone_num`) |
    | `gem_exp` | Kinh nghiệm đá quý | `addGemExp` (`t_user.gem_exp`; ghi qua `EnUser::getUserObj()` của phiên) |

    Ghi qua đối tượng hoặc Dao của module (`module/soul`, `honourshop`, `elementsys`, `cruise`, `seasoul`, `jewelry`, `applefactory`, `haki`, `astrolabe`), dùng hàm module có sẵn nếu có. Không dùng PDO. Cắt về `[0, 2000000000]` ngay trong hàm.
  - `Readers::secondary(int $uid): array(key => int|null)`. Đọc qua Dao (đi qua dataproxy); `null` nghĩa là chưa mở tính năng. Thêm vào `Players::detail()['secondary']`.
  - 16 thao tác `secondary_<key>` trong `Actions` (route 3, kind delta).
    - Trình tự: đọc `before`; nếu `null` thì trả lỗi "Người chơi chưa mở tính năng này" và không gọi lcserver; nếu không thì tính delta đã cắt, gọi `callAdmin`, rồi `waitFor(Readers::secondary(...)[key] == target)`.
    - `note`: "Nếu người chơi đang mở màn hình này trong game, giá trị mới hiện ra khi mở lại màn hình."

- [ ] **Step 1: Viết `vhtadmin_secondary_test.php`:**
  - Với **mỗi** key ở bảng trên mà uid 20400 đã mở: `run(20400, 'secondary_<key>', ['value'=>-1])` (nếu before ≥ 1, nếu không thì +1) → `ok`, và `after` đúng; sau đó trả lại.
  - `test_not_open_feature`: tìm một uid trong DB không có dòng `t_soul` (`SELECT uid FROM t_user WHERE uid NOT IN (SELECT uid FROM t_soul) LIMIT 1`) → `ok == false`, message "Người chơi chưa mở tính năng này", nhật ký `result='error'`.
  - `test_patch_idempotent`: chạy `patch-rpcfw.sh` lần hai, mỗi file vá chỉ có đúng một chuỗi `vhtadmin`.
- [ ] **Step 2: Viết `vhtadmin_private_test.sh`:** chứng minh client của người chơi không gọi được. Gửi một yêu cầu AMF giả lập tới cổng public của lcserver thì phức tạp; thay vào đó, kiểm bằng PHP trong `vht-logic` rằng `FrameworkConfig::$ARR_PRIVATE_METHOD['vhtadmin']` có đủ 5 hàm, và `vhtadmin` **không** có trong `$ARR_PUBLIC_METHOD`, `$ARR_EXCLUDE_LOGIN_METHOD`, `$ARR_EXCLUDE_CONNECT_METHOD`.
- [ ] **Step 3:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 4:** Viết `patch-rpcfw.sh`, `VhtAdmin::addSecondary`, `Readers::secondary`, các thao tác. Sửa `sync.sh` và `patch-for-split.sh`.
- [ ] **Step 5:** Chạy test. Mong đợi: PASS. Đăng nhập game, đi một vòng (vào thành, đánh một trận) để chắc bản vá không làm hỏng gì; xem `rpcfw/log/rpc.log.wf` không có FATAL mới.
- [ ] **Step 6: Chốt.**

### Task 10: `vhtadmin` – tướng, đặt lại, nâng cấp, điểm sao

**Files:**
- Modify: `admin/rpcfw/module/vhtadmin/VhtAdmin.class.php`, `admin/lib/Actions.php`, `admin/lib/Readers.php`
- Create: `admin/tests/php/vhtadmin_more_test.php`

**Interfaces:**
- Produces (các hàm đã khai báo private ở Task 9):
  - `VhtAdmin::addHero(int $uid, int $htid): string`. Thêm vào `va_user['heroes']` của người chơi qua `EnUser::getUserObj()` của phiên, làm như `rpcfw/test/AddHeroTest.php` (đọc file đó để biết cấu trúc). Đã có thì trả `'exists'`. `$htid` phải có trong `Catalog::heroes()`; admin kiểm trước khi gọi.
  - `VhtAdmin::reset(int $uid, string $kind): string`. Giá trị đặt lại lấy từ hàm cũ:
    - `smelting`: `resetSmelting`, dòng 634;
    - `treasure`: `resetTreasure`, dòng 649 (`hunt_aviable_num` lấy từ `value` của config cũ: 9999);
    - `element`: `resetElement`, dòng 667;
    - `haki`: `resetGetHaki`, dòng 688.
  - `VhtAdmin::setLevel(int $uid, string $kind, int $level, int $rebirth = 0): string`. Kind:
    - `astrolabe` (dòng 578; tính `all_levlup_exp` như hàm cũ);
    - `ship_tech` (dòng 607);
    - `main_hero` (dòng 707; tính `all_exp` theo `level_up_exp.xml` như hàm cũ);
    - `partner_hero` (dòng 727; cấp và `rebirthNum`).

    Giới hạn `$level` lấy từ dữ liệu game; admin kiểm trước khi gọi.
  - `VhtAdmin::addStars(int $uid, string $kind /* treasure|smelting */, int $delta): string`. Cộng `red_score` và `purple_score` (treasure, trong `va_treasure`) hoặc trường tương ứng trong `va_smelt_info` (smelting, dòng 558), như hàm cũ.
  - Thao tác trong `Actions`:
    - `hero_add` (kind `hero`, params `{htid}`);
    - `reset_smelting|reset_treasure|reset_element|reset_haki` (kind `reset`);
    - `level_astrolabe|level_ship_tech|level_main_hero|level_partner_hero` (kind `level`, params `{level, rebirth?}`);
    - `stars_treasure|stars_smelting` (kind `delta`).

    `Readers` đọc tương ứng để làm `before`/`after` và để `waitFor`.

- [ ] **Step 1: Viết `vhtadmin_more_test.php`.** Mỗi test ghi lại giá trị gốc và trả lại.
  - `test_hero_add_and_exists`: chọn htid uid 20400 chưa có → `ok`, `va_user['heroes']` có htid đó; gọi lần hai → message "Người chơi đã có tướng này". Không trả lại được, vì không có hàm gỡ tướng và cũng không được tạo hàm như vậy. Test chọn một htid rẻ mà tài khoản chưa có, và ghi rõ trong test rằng tướng đó để lại trên tài khoản thử.
  - `test_reset_each_kind`: mỗi kind → `ok`, cột liên quan bằng giá trị đặt lại.
  - `test_level_main_hero`: đặt cấp = cấp gốc (không đổi) → `ok`; đặt cấp gốc+1 rồi trả về gốc, `t_hero` của tướng chính phản ánh đúng.
  - `test_stars_treasure`: +1 rồi −1.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết các hàm, thao tác, reader.
- [ ] **Step 4:** Chạy `bash admin/tests/run.sh`. Mong đợi: PASS. Xem `rpc.log.wf` không có FATAL mới.
- [ ] **Step 5: Chốt.**

### Task 11: API nhật ký và tổng quan

**Files:**
- Create: `admin/api/log.php`, `admin/api/overview.php`, `admin/tests/http/log_test.sh`

**Interfaces:**
- Consumes: `Audit::query`, `ServerProxy::getTotalCount`, `Db::game()`.
- Produces:
  - `GET /api/log.php?uid=&action=&admin=&from=&to=&page=`. `from`/`to` dạng `YYYY-MM-DD`, đổi sang timestamp theo múi giờ `Asia/Shanghai` của PHP.
  - `GET /api/overview.php` → `{"online":int,"characters":int,"recent":[10 dòng nhật ký mới nhất]}`. `online` lấy từ `getTotalCount()`; nếu gọi lỗi thì trả `null` kèm `"online_error":"Không lấy được số người online"`.

- [ ] **Step 1: Viết `log_test.sh`:**
  - chưa đăng nhập → 401;
  - đăng nhập, chạy một thao tác `belly` +0 (không đổi gì nhưng vẫn ghi nhật ký), `log.php?uid=20400` có dòng mới nhất `action=belly`;
  - `overview.php` có đủ 3 khoá.
- [ ] **Step 2:** Chạy test. Mong đợi: FAIL.
- [ ] **Step 3:** Viết hai API.
- [ ] **Step 4:** Chạy test. Mong đợi: PASS.
- [ ] **Step 5: Chốt.**

### Task 12: Giao diện

**Files:**
- Create: `admin/public/index.html`, `admin/public/app.js`, `admin/public/app.css`, `admin/public/vendor/tabler/` (CSS/JS dựng sẵn và file LICENSE), `admin/tests/http/ui_test.sh`

**Interfaces:**
- Consumes: mọi API ở Task 4–11.
- Produces: ứng dụng một trang, định tuyến bằng hash:
  - `#/login`;
  - `#/` (tổng quan);
  - `#/players`;
  - `#/player/<uid>`;
  - `#/log`;
  - `#/account`.

- [ ] **Step 1: Hỏi người dùng trước khi tải Tabler.**
  - Tên gói: `@tabler/core`, bản ổn định mới nhất có `dist/css/tabler.min.css` và `dist/js/tabler.min.js`.
  - Nguồn: registry npm (`https://registry.npmjs.org/@tabler/core/-/core-<ver>.tgz`).
  - Kích thước: kiểm bằng `npm view @tabler/core dist.unpackedSize` hoặc header HTTP.
  - Chỉ tải khi người dùng đồng ý. Giải nén vào thư mục tạm trống, chỉ chép `dist/css/tabler.min.css`, `dist/js/tabler.min.js` và `LICENSE` vào `admin/public/vendor/tabler/`.
- [ ] **Step 2: Viết `ui_test.sh`:**
  - `GET /` có `vendor/tabler/tabler.min.css`;
  - không có chuỗi `http://` hoặc `https://` nào trỏ ra ngoài trong `index.html`/`app.js` (`grep -E 'https?://' | grep -v localhost` rỗng);
  - mọi file trong `vendor/` trả 200.
- [ ] **Step 3: Viết `index.html`, `app.js`, `app.css`** theo bản phác ở §6.6 của tài liệu thiết kế.
  - Menu: Tổng quan, Người chơi, Nhật ký, nhóm "Vận hành (sắp có)" bị mờ, Tài khoản.
  - `app.js` gọi `me.php` lúc mở trang. Mọi `fetch` đi qua một hàm `api(method, path, body)` gửi `X-CSRF-Token`. Gặp 401 thì lưu hash hiện tại rồi chuyển `#/login`; đăng nhập xong quay lại hash cũ. Form đang nhập dở **không bị xoá**, vì trang không tải lại.
  - Trang chi tiết lấy form từ `GET /api/actions.php`, gom theo `group` thành các tab: Tài nguyên, Tài nguyên phụ, Vật phẩm & thư, Tướng, Đặt lại, Nâng cấp, Chi tiết tài khoản.
    - Mỗi thao tác có ô số, hiện `min`/`max` và `note`.
    - Có hộp xác nhận ghi rõ "<nhãn>: <trước> → <dự kiến sau>".
    - Chạy xong hiện kết quả, giá trị mới, và báo khi đã bị cắt.
  - Ô tìm vật phẩm/tướng gọi `catalog.php` khi gõ (chờ 250 ms sau phím cuối).
  - Số hiển thị theo kiểu Việt Nam (`toLocaleString('vi-VN')`). Thời gian hiển thị theo giờ máy người dùng.
- [ ] **Step 4:** Chạy `bash admin/tests/run.sh`. Mong đợi: PASS.
- [ ] **Step 5: Kiểm bằng trình duyệt** (`http://localhost:8080/`):
  - đăng nhập;
  - tìm "20400" và một tên có dấu;
  - mở chi tiết;
  - cộng bạc −1 rồi +1;
  - xem nhật ký;
  - xoá cookie `VHTADMIN`, bấm một thao tác → về trang đăng nhập, đăng nhập lại → quay về đúng trang chi tiết, ô số vẫn còn giá trị;
  - giao diện không có lỗi console.
- [ ] **Step 6: Chốt.**

### Task 13: Thử khi người chơi online, build sạch, tài liệu

**Files:**
- Modify: `docker/README.md`, `INVESTIGATION.md` (thêm một mục ngắn), `admin/CHANGELOG.md`

- [ ] **Step 1: Build lại image và chạy toàn bộ test trên image mới.** Chạy `MSYS_NO_PATHCONV=1 docker compose -f docker/docker-compose.split.yml up -d --build`. Sau đó chạy `NO_SYNC=1 bash admin/tests/run.sh` (không đẩy code bằng `sync.sh`), để chắc image tự đủ. Mong đợi: tất cả PASS.
- [ ] **Step 2: Hẹn người dùng đăng nhập vào game bằng uid 20400.** Mình không tự nhập mật khẩu game. Trong lúc họ đang ở trong thành, chạy trên giao diện admin:
  - Bạc +1000: số bạc trong game đổi ngay, không bị đá ra.
  - Linh hồn xanh +1 (đường 3): không bị đá ra; mở lại màn hình linh hồn thấy số mới.
  - Gửi 1 × 120015 qua thư: hộp thư trong game có thư mới.
  - Người dùng tiếp tục chơi khoảng 1 phút rồi thoát game và đăng nhập lại: các giá trị mới vẫn còn.
  - Trả lại các giá trị.

  Nếu một trong các bước hỏng, dừng lại và báo người dùng kèm log `rpc.log.wf` và `game20002.log.wf`. Không tự đổi sang cách đá người chơi ra.
- [ ] **Step 3: `docker/README.md`.** Thêm mục "Trang quản trị (service `admin`)":
  - bảng service thêm dòng `admin | vht-admin | .16 | nginx giao diện quản trị; PHP chạy ở pool [admin] :5556 của logic | 127.0.0.1:8080`;
  - lệnh tạo tài khoản (`docker exec -it -u pirate vht-logic /home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /home/pirate/admin/bin/admin-user.php add <tên>`);
  - đổi cổng bằng `VHT_ADMIN_PORT`;
  - `/_admincp_v4` đã bị chặn;
  - ba đường ghi, và lý do không sửa thẳng MySQL;
  - danh sách file lõi game được thêm/vá (`module/vhtadmin`, `Classes.def.php`, `Framework.cfg.php`).
- [ ] **Step 4: `INVESTIGATION.md`.** Thêm một đoạn ngắn: kết quả kiểm chứng về bản đệm dataproxy, cùng ba lỗ hổng ngoài phạm vi ở §9 của tài liệu thiết kế.
- [ ] **Step 5: Chốt lần cuối.**
