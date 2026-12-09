# Triển khai lên vht-server (Ubuntu 24.04, 180.93.113.48) — 2026-12-09

SSH: `ssh vht-server` (key `~/.ssh/vht_server`, mục `vht-server` trong `~/.ssh/config`). Thư mục trên server: `/opt/vht`.

## Đã làm
- Swap 4 GB (`/swapfile`, swappiness 10). ufw chỉ mở 22, 80, 443.
- Image `vht-split:latest` build trên máy dev rồi chuyển lên: `docker save vht-split:latest | gzip -1 | ssh vht-server 'gunzip | docker load'` (~6 phút).
- DB: dump `pirate20002`, `t9-rxhzw-web`, `vht_admin` từ máy dev (`mysqldump --lock-all-tables --hex-blob`), nạp vào `vht-db` trên server trước khi bật các service khác. `vht-sync-ids` tự nâng bộ đếm id khi dataproxy khởi động.
- `docker-compose.yml` (bản trong thư mục này): như `docker/docker-compose.split.yml` nhưng bỏ phần `build`, cổng chỉ nghe loopback (`127.0.0.1:8081` web, `127.0.0.1:8003` cầu nối WebSocket, `127.0.0.1:8080` admin), và mount đè `nginx.conf` (chặn `/phpMyAdmin`, `/core/`, `/app/dh/`) cùng `T9NuoYa_ruffle.html` (wss qua `/vht-ws/`) cho tới lần đưa image mới.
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

## Cập nhật sau này
Build image mới trên máy dev, chuyển lên như trên, rồi `cd /opt/vht && docker compose up -d`. Bỏ mount `nginx.conf`/`T9NuoYa_ruffle.html` khi image đã có các thay đổi đó (`docker/patch-for-split.sh` đã chặn ba đường dẫn; trang game trong repo đã có `/vht-ws/`).
Dữ liệu người chơi trên server từ giờ tách khỏi máy dev: đừng nạp lại dump cũ đè lên.
