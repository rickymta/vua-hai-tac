# Thẻ nạp và số dư xu trên trang quản trị — Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Admin tạo và quản lý mã thẻ nạp xu cho portal mới, xem/cộng/trừ số dư xu của người chơi.

**Architecture:** Thêm vào service `admin` có sẵn (PHP 5.5 trong pool `[admin]` của `vht-logic`, giao diện `admin/public`). Đọc/ghi DB web `t9-rxhzw-web` bằng PDO qua `Db::t9()` (không phải DB game, nên PDO được phép). Hai bảng `portal_card`, `portal_ledger` dùng chung với portal (phiên khác làm).

**Tech Stack:** PHP 5.5 (PDO), MySQL 5.1, JS thuần + Tabler 1.8.1, bash + curl để test.

**Spec:** `docs/superpowers/specs/2026-12-06-portal-design.md` (mục "Đơn vị", "Bảng mới", "Trang quản trị"); trang quản trị gốc: `docs/superpowers/specs/2026-12-06-admin-dashboard-design.md`.

## Global Constraints

- Mọi ràng buộc ở `.superpowers/sdd/2026-12-06-admin-dashboard/global-constraints.md` vẫn áp dụng (PHP 5.5, không CDN, chữ tiếng Việt có dấu, CSRF `Csrf::requireToken()`, POST cần `Content-Type: application/json`, mỗi thao tác ghi đúng một dòng `admin_log`).
- DDL hai bảng chép **nguyên văn** từ mục "Bảng mới" của spec portal, chạy `CREATE TABLE IF NOT EXISTS` (bảng đã có sẵn; không ALTER).
- `code`: 16 ký tự lấy bằng `openssl_random_pseudo_bytes`, bảng chữ `ABCDEFGHJKLMNPQRSTUVWXYZ23456789` (32 chữ, `byte & 31` không lệch); lưu không gạch, hiển thị `XXXX-XXXX-XXXX-XXXX`; trùng `uk_code` thì sinh lại.
- Cột `account.dj` là VARCHAR: cộng/trừ bằng một câu `UPDATE account SET dj = CAST(dj AS UNSIGNED) ± ? WHERE id = ? [AND CAST(dj AS UNSIGNED) >= ?]` giống `portal/www/portal/lib/wallet.php`; ghi `portal_ledger` (kind `admin`, `balance_after` đọc lại, `note` = tên admin + ghi chú) trong cùng giao dịch.
- Liên kết người chơi ↔ tài khoản portal: `pirate20002.t_user.pid = account.id`.
- Không sửa `portal/`, `.gitignore`, `docker/Dockerfile`, `docker/Dockerfile.dockerignore`, `docker/patch-for-docker.sh`, `docker/patch-for-split.sh` (phiên khác sở hữu). Không build image, không tạo lại container.
- Mã thẻ là bí mật: không ghi mã vào `admin_log` hay log lỗi; chỉ ghi lô, mệnh giá, số lượng, id.

## Review Focus

- Hai admin bấm "Khoá" cùng lúc với lúc người chơi nạp đúng thẻ đó: chỉ một bên thắng, không thẻ nào vừa "đã dùng" vừa "đã khoá" sai lệch.
- Trừ xu nhiều hơn số dư: từ chối, số dư không âm, không ghi sổ.
- Tạo 500 thẻ một lần: một giao dịch, không trùng mã, không quá chậm.
- Xuất CSV một lô có ghi chú chứa dấu phẩy/ngoặc kép/chữ có dấu: mở đúng trong Excel (UTF-8 BOM, escape chuẩn).
- Người chơi chưa có tài khoản portal (pid không khớp `account`): trang chi tiết hiện "Không có tài khoản portal", thao tác xu bị khoá.

---

### Task 1: API thẻ nạp và số dư xu

**Files:**
- Create: `admin/lib/Cards.php`, `admin/lib/Wallet.php`, `admin/api/cards.php`, `admin/api/card_batch.php`, `admin/api/card_disable.php`, `admin/api/card_export.php`, `admin/tests/php/cards_test.php`, `admin/tests/http/cards_test.sh`
- Modify: `admin/lib/Schema.php` (hoặc nơi tạo bảng phù hợp) cho DDL; `admin/lib/Players.php` (`detail()` thêm `portal`); `admin/lib/Actions.php` (thao tác `xu`)

**Interfaces:**
- `Cards::ensureTables()`; `Cards::newCode(): string`; `Cards::format($code): string`
- `Cards::createBatch(int $value, int $qty, string $note, string $admin): array('batch'=>string, 'ids'=>int[], 'codes'=>string[])` — `value` 1..2000000000, `qty` 1..500, `note` ≤ 255 ký tự; `batch` tự sinh dạng `YYYYMMDD-HHMMSS-xxxx` (xxxx ngẫu nhiên).
- `Cards::search(array $filter, int $page, int $perPage)`; filter `batch`, `status` ∈ `unused|used|disabled`; hàng gồm `id, code (đã format), value, batch, note, created_at, created_by, disabled, used_at, used_by, used_name`; cùng dáng phân trang với `admin/api/players.php`.
- `Cards::disable(int $id): bool` — `UPDATE portal_card SET disabled=1 WHERE id=? AND used_at IS NULL AND disabled=0`; `false` → "Thẻ đã dùng hoặc đã khoá".
- `Cards::batches(): array` — danh sách lô (batch, value, tổng, đã dùng, đã khoá, created_at) cho bộ lọc.
- `Wallet::forUid(int $uid): array|null` — `{account_id, account_name, xu, ledger: 20 dòng mới nhất}` hoặc `null` khi không có tài khoản.
- `Wallet::add(int $accountId, int $amount, string $admin, string $note): array(ok, before, after, message)`.
- API (đều cần đăng nhập; POST cần CSRF + JSON):
  - `GET cards.php?batch=&status=&page=` → danh sách + `batches`.
  - `POST card_batch.php {value, qty, note}` → `{batch, count, codes:[formatted]}`; audit `card_create` (params value/qty/note/batch, không có mã).
  - `POST card_disable.php {id}` → ok/422; audit `card_disable` (target là id thẻ trong params).
  - `GET card_export.php?batch=` → `text/csv; charset=utf-8`, BOM, `Content-Disposition: attachment; filename="the-nap-<batch>.csv"`, cột `ma,menh_gia,trang_thai,lo,ghi_chu,nguoi_dung,thoi_gian_dung`; audit `card_export`.
  - `player.php` có thêm `portal` (kết quả `Wallet::forUid`).
  - Thao tác `xu` trong `Actions` (group `resource`, kind `delta`, nhãn "Xu (portal)", min âm cho phép trừ, max 2000000000 mỗi lần) đi qua `Actions::run` như các thao tác khác (một dòng audit); không gọi lcserver.

- [ ] **Step 1: Viết test trước.** `cards_test.php`: mã đúng 16 ký tự trong bảng chữ, 1000 mã không trùng; `createBatch(1, 3, …)` tạo 3 dòng cùng lô; `qty` 0/501 và `value` 0 bị từ chối; `disable` thẻ chưa dùng → true, lần hai → false; thẻ đã dùng (tạo thẻ rồi giả lập nhận bằng đúng câu UPDATE của portal) → false; `Wallet::add` +5 rồi −5 trên tài khoản thử `tportal1` (số dư về như cũ, 2 dòng ledger kind `admin`), trừ quá số dư → ok=false và không ghi ledger. `cards_test.sh`: chưa đăng nhập → 401; tạo lô qua API (CSRF) → 200 và `count`; thiếu CSRF → 403; danh sách lọc theo lô; khoá; CSV có BOM và đủ dòng; `player.php` của uid có `pid` = `tportal1.id` có `portal.xu`.
- [ ] **Step 2:** Chạy test, thấy FAIL.
- [ ] **Step 3:** Viết `Cards`, `Wallet`, các API, phần `portal` trong `detail()`, thao tác `xu`.
- [ ] **Step 4:** `bash admin/tools/sync.sh` rồi `bash admin/tests/run.sh` → tất cả PASS.
- [ ] **Step 5: Chốt.** Test dọn dẹp thẻ và dòng ledger do chính nó tạo (`created_by` = tài khoản admin thử `t_test_*`), trả số dư về như cũ. CHANGELOG một dòng; commit chỉ file của mình.

### Task 2: Giao diện "Thẻ nạp", xu trên trang chi tiết, sửa cache

**Files:**
- Modify: `admin/public/index.html`, `admin/public/app.js`, `admin/public/app.css`, `admin/conf/nginx-admin.conf`, `admin/tests/http/ui_test.sh`

**Interfaces:**
- Consumes: API của Task 1.
- Menu thêm "Thẻ nạp" (`#/cards`) giữa "Nhật ký" và nhóm "Vận hành (sắp có)".
- Trang `#/cards`:
  - Form tạo lô: mệnh giá xu, số lượng (1–500), ghi chú; hộp xác nhận "Tạo <n> thẻ × <mệnh giá> xu = <tổng> xu".
  - Tạo xong: hiện danh sách mã của lô vừa tạo, nút "Sao chép tất cả" (mỗi mã một dòng) và "Tải CSV".
  - Bộ lọc lô (từ `batches`) và trạng thái; bảng: mã, mệnh giá, lô, ghi chú, trạng thái (badge), người dùng + thời gian dùng, nút "Khoá" (chỉ thẻ chưa dùng, có xác nhận).
- Trang chi tiết người chơi: tab "Chi tiết tài khoản" và thẻ "Xu (portal)" ở tab Tài nguyên hiện số dư xu và 20 dòng sổ (thời gian, loại, số tiền ±, số dư sau, ghi chú); không có tài khoản portal thì hiện "Không có tài khoản portal" và khoá nút.
- Sửa cache: `nginx-admin.conf` thêm `add_header Cache-Control no-cache` cho `/`, `index.html`, `app.js`, `app.css` (giữ vendor được cache); `index.html` gắn `?v=<giá trị đổi mỗi lần sửa>` cho `app.js`/`app.css`. Áp dụng vào container đang chạy bằng `sync.sh` + reload nginx trong `vht-admin` (không tạo lại container).
- Mọi dữ liệu (mã, ghi chú, tên người dùng) render bằng `textContent`.

- [ ] **Step 1:** `ui_test.sh` thêm: `GET /app.js` và `GET /` có `Cache-Control: no-cache`; `index.html` có `app.js?v=`; menu có `#/cards`.
- [ ] **Step 2:** Chạy, thấy FAIL.
- [ ] **Step 3:** Viết giao diện và cấu hình nginx.
- [ ] **Step 4:** `sync.sh`, reload nginx, `bash admin/tests/run.sh` PASS, `node --check admin/public/app.js`.
- [ ] **Step 5: Chốt.** Controller kiểm bằng trình duyệt sau khi implementer báo xong.
