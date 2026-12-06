# Nhật ký thay đổi

- 2026-12-06: Task 1 - khung test (run.sh, lib.sh, TestLib), nạp thư viện game (Config, Rpcfw), sync.sh.
- 2026-12-06: Task 2 - service admin (vht-admin, nginx :8080 -> php-fpm pool [admin] :5556 trong logic), Api.php, ping.php, infra_test.
- 2026-12-06: Task 3 - database vht_admin (Db.php, Schema.php), CLI bin/admin-user.php (add/passwd/list), schema_test.
- 2026-12-06: Task 4 - phiên đăng nhập (Session/Auth/Csrf/Audit, cookie VHTADMIN SameSite=Strict), api login/logout/me/password, khoá 5 lần/15 phút, auth_test + audit_test.
- 2026-12-06: Task 5 - Players (search/online/detail) + api players.php, player.php; lọc dtime = 1893427200 (DTIME_NOT_DEL), players_test.
- 2026-12-06: Task 6 - danh mục vật phẩm/tướng (tools/build_catalog.py sinh admin/data/*.json, Catalog.php, api catalog.php), tên tướng trong Players::detail; run.sh sinh danh mục sau sync.
- 2026-12-06: Task 7 - khung thao tác (Actions/GameWrite/Readers) + đường ghi 1 (belly/gold/experience/prestige/vip qua lcserver), api actions.php/action.php; Readers dùng CData::noCache (dataproxy bỏ qua cache; không select cột uid); route1_test + action_test.
- 2026-12-06: Task 7 sửa - Actions::clampDelta (cộng không giảm, trừ không tăng; giá trị vượt max giữ nguyên), test sống gold +214748365.
- 2026-12-06: Task 8 - đường ghi 2: MailSender (ItemManager + MailLogic trong tiến trình admin, tối đa 50 vật phẩm, 5/thư) + thao tác send_items/pack_ancient_crystal/pack_all_blue/pack_gem_lv8; t_mail/t_item chia shard _0.._9; mail_test để lại thư trong hộp thư uid 20400.
- 2026-12-06: Task 9 - đường ghi 3: module rpcfw vhtadmin (VhtAdmin::addSecondary, private), tools/patch-rpcfw.sh (chép module + 2 dòng khai báo, giữ *.orig, CRLF), sync.sh/patch-for-split.sh gọi patch; Readers::secondary (CData noCache), Players::detail['secondary'], 14 thao tác secondary_<key>; vhtadmin_secondary_test + vhtadmin_private_test.
- 2026-12-06: Task 10 - vhtadmin: addHero/reset/setLevel/addStars (khoá/kind phải là chuỗi), Readers heroes/resets/levels/stars, 11 thao tác hero_add, reset_*, level_* (giới hạn cấp từ dữ liệu game, từ chối trước khi gọi lcserver), stars_*; action.php 422 cho cấp/chuyển sinh/mã tướng; all_exp tướng chính theo bảng EXP_TBL game dùng (level_up_exp.xml id 2 của trang cũ lệch và tràn cột); vhtadmin_more_test để lại tướng mới và bộ đếm đã đặt lại trên uid 20400.
- 2026-12-06: Task 11 - api log.php (lọc uid/action/admin/from/to, 422 tiếng Việt, to gồm cả ngày Asia/Shanghai, per_page/page) và overview.php (online từ getTotalCount hoặc null + online_error, characters dtime=DTIME_NOT_DEL, recent 10 dòng); log_test.
- 2026-12-06: Task 12 - giao diện một trang (public/index.html, app.js, app.css; Tabler @tabler/core 1.8.1 trong vendor/tabler, không CDN): đăng nhập/tổng quan/người chơi/chi tiết (tab theo nhóm, hộp xác nhận, tìm danh mục 250 ms)/nhật ký/tài khoản, hết phiên thì đăng nhập lại giữ ô đang nhập; ui_test.
- 2026-12-06: Task 13 - tài liệu (docker/README.md mục Trang quản trị, INVESTIGATION.md §8), patch-for-split.sh thêm luật nginx no-cache cho /T9NuoYa/*.html; build sạch + test trên image mới do controller chạy sau.
