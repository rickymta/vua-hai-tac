# Triển khai lên vht-server (Ubuntu 24.04, 180.93.113.48) — 2026-12-09

SSH: `ssh vht-server` (key `~/.ssh/vht_server`, mục `vht-server` trong `~/.ssh/config`). Thư mục trên server: `/opt/vht`.

## Đã làm
- Swap 4 GB (`/swapfile`, swappiness 10). ufw chỉ mở 22, 80, 443.
- Image `vht-split:latest` build trên máy dev rồi chuyển lên: `docker save vht-split:latest | gzip -1 | ssh vht-server 'gunzip | docker load'` (~6 phút).
- DB: dump `pirate20002`, `t9-rxhzw-web`, `vht_admin` từ máy dev (`mysqldump --lock-all-tables --hex-blob`), nạp vào `vht-db` trên server trước khi bật các service khác. `vht-sync-ids` tự nâng bộ đếm id khi dataproxy khởi động.
- `docker-compose.yml` (bản trong thư mục này): như `docker/docker-compose.split.yml` nhưng bỏ phần `build`, cổng chỉ nghe loopback (`127.0.0.1:8081` web, `127.0.0.1:8003` cầu nối WebSocket, `127.0.0.1:8080` admin), không còn mount đè nào (từ 2026-12-10 image đã tự chặn `/phpMyAdmin`, `/core/`, `/app/dh/` và trang game đã dùng wss qua `/vht-ws/`).
- nginx của máy chủ (`/etc/nginx/sites-available/vht`, bản `vht-sites.conf` ở đây) là lối vào công khai duy nhất:
  - `vht.antfarms.cloud` → `127.0.0.1:8081`; `/vht-ws/` → cầu nối `127.0.0.1:8003` (WebSocket, timeout 1 giờ).
  - `vht-admin.antfarms.cloud` → `127.0.0.1:8080` (trang admin có đăng nhập riêng).
  - Truy cập bằng IP hoặc tên khác: `444` (đóng kết nối).
- Trang game: khi chạy qua https, Ruffle nối `wss://<host>/vht-ws/` (cùng cổng 443); qua http (Docker local) vẫn nối `ws://<host>:8003/`.
- Tài khoản thử tportal1, tportal2, tlegacy1 trên server đã đổi sang mật khẩu ngẫu nhiên (ghi trong `docs/portal-test-accounts.md`, không commit).

## Chứng chỉ SSL (Let's Encrypt, tự gia hạn)
Đã cấp ngày 2026-12-09 cho `vht.antfarms.cloud` và `vht-admin.antfarms.cloud` (một chứng chỉ, hết hạn 2027-03-09), không đăng ký email:
```
certbot --nginx -n -d vht.antfarms.cloud -d vht-admin.antfarms.cloud --agree-tos --register-unsafely-without-email --redirect
```
certbot tự sửa `/etc/nginx/sites-available/vht` (thêm `listen 443 ssl` và chuyển http → https; bản hiện tại là `vht-sites.conf` ở đây).
`certbot.timer` (systemd) chạy 2 lần/ngày, gia hạn khi còn dưới 30 ngày và tự nạp lại nginx. `certbot renew --dry-run --no-random-sleep-on-renew` đã chạy thành công.
DNS: Cloudflare, bản ghi A → 180.93.113.48. Nếu bật proxy (đám mây cam), để SSL/TLS ở **Full (strict)**.

## Cập nhật sau này (build ngay trên server, từ 2026-12-10)
Cây build ở `/opt/vht/repo`: phần mã lấy từ GitHub, còn phần nặng không nằm trong git thì chép bằng ssh. Phần nặng gồm `assets/T9NuoYa`, `assets/WebRes`, `source/home/pirate/programs`, `source/home/pirate/www` và `Tool/ruffle` (ruffle.js, wasm, license).

1. Phần nặng có đổi thì chép lại từ máy dev bằng `tar -cf - <các thư mục> | ssh vht-server 'cd /opt/vht/repo && tar -xf -'`.
   **tar từ Windows làm mất bit thực thi.** Sau khi chép phải chmod lại theo danh sách lấy từ image đang chạy:
   `docker exec vht-logic sh -c 'cd /home/pirate && find programs www -type f -perm -u+x'`
   (lần đầu: 3421 file, trong đó có `programs/php/bin/php` và `programs/nginx/sbin/nginx`).
   Nếu không chmod lại, bước `patch-rpcfw` báo `php -l lỗi`.
2. `cd /opt/vht/repo && git pull`.
3. Ổ đĩa 30 GB không chứa nổi hai image cùng lúc với cây build (khoảng 5,2 GB). Làm theo thứ tự:
   - `cd /opt/vht && docker compose down` (volume DB giữ nguyên);
   - `docker rmi vht-split:latest`;
   - trong `repo/`: `docker build -f docker/Dockerfile --target split --build-arg VHT_NET=172.30.0 -t vht-split:latest .` (khoảng 6 phút);
   - `docker builder prune -af` (build cache khoảng 6 GB);
   - `cd /opt/vht && docker compose up -d`.

   Game ngừng khoảng 10 phút. Bản để quay lại là image cũ trên máy dev: `docker save … | ssh vht-server 'gunzip | docker load'`.
4. Bảng mới thì tạo bằng DDL trong `docs/*/t_*.sql`.

Lần 2026-12-10:
- DB game (`pirate20002`, `t9-rxhzw-web`) được thay bằng bản local. `vht_admin` của server giữ nguyên.
- Mật khẩu băm của tportal1/tportal2/tlegacy1 được giữ theo bản server.
- Bản DB cũ của server lưu ở `/opt/vht/db-before-20261210.sql.gz`.
