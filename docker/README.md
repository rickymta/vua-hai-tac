# Chạy toàn bộ game bằng Docker

Có hai cách chạy, dùng chung một Dockerfile (chỉ khác target). **Không chạy hai cách cùng lúc**, vì cả hai đều dùng cổng 80 và 8003.

| Cách | File compose | Target | Ghi chú |
|---|---|---|---|
| Một container | `docker-compose.yml` | `single` | Đơn giản nhất |
| 7 service | `docker-compose.split.yml` | `split` | Mỗi phần một container, xem mục cuối |

## Một container
Một container chứa đủ stack của VM gốc: MySQL 5.1, memcached, php-fpm, nginx, dataproxy, phpproxy, battle, lcserver.
Kèm theo là client Flash chạy bằng Ruffle và cầu nối WebSocket → TCP.
Nội dung lấy từ `source/home/pirate` (bản sao của VM) và `assets/`. Không chép gì khác từ VM cũ, vì VM đó từng bị nhiễm mã độc.

## Build và chạy (từ thư mục gốc dự án)
```
docker compose -f docker/docker-compose.yml build
docker compose -f docker/docker-compose.yml up -d
```
Trên Windows, chạy từ Git Bash cần thêm `MSYS_NO_PATHCONV=1` vào đầu lệnh.
Sau khoảng 20–30 s, mở `http://localhost/`, đăng nhập rồi vào game.

| Cổng | Vai trò |
|---|---|
| 80 | Portal và trang chơi Ruffle. Đổi cổng ở máy chủ bằng `VHT_HTTP_PORT=8080` |
| 8003 | Cầu nối WebSocket mà trang Ruffle kết nối tới. Phải giữ đúng 8003 |

- Database nằm trong volume `vht_mysql-data`. Lần chạy đầu, volume được lấy dữ liệu từ image; tạo lại container không làm mất dữ liệu.
- Log: `docker exec vht tail -f /home/pirate/lcserver/log/game20002.log.wf` (lcserver), `/home/pirate/ruffle_bridge/bridge.log` (cầu nối).
- Image khoảng 5,7 GB. `assets/T9NuoYa/assets.zip` (1,6 GB, bản nén trùng nội dung) được loại khỏi image qua `Dockerfile.dockerignore`.

## Khác với VM gốc (`patch-for-docker.sh common` + `single`)
1. `game.php` mở trang Ruffle thay cho trang Flash/swfobject.
2. Địa chỉ public của lcserver được xác định lúc khởi động (theo IP của container); `127.0.0.1:8002` vẫn là cổng private.
   `max_request_per_second` nâng từ 40 lên 200 (xem `ruffle/README.md`, mục "Các điểm cần biết", điểm 6).
3. Mọi chỗ trỏ tới IP của VM (`192.168.0.142`) đổi thành `127.0.0.1`.
4. nginx thêm kiểu MIME `application/wasm`.
5. Thư mục `www/T9NuoYa/rf/` chứa `Main.swf` đã sửa cho Ruffle và các symlink về thư mục cha.
6. Build sẽ dừng nếu còn tìm thấy webshell đã biết trong `www/` hoặc `rpcfw/`.
7. Các file `bin/supervisor.*` gốc là binary tĩnh của CentOS 6 và bị segfault trên kernel WSL2 (không có vsyscall).
   Chúng được thay bằng một vòng lặp shell làm cùng việc: chạy lại tiến trình 3 s sau khi nó thoát, và dừng hẳn khi bị `kill -9`.
   Bản gốc vẫn giữ lại dưới tên `*.orig`.
8. **Bộ đếm mã của dataproxy được đồng bộ với DB mỗi lần khởi động** (`vht-sync-ids.py`, chạy cho cả hai cách).
   dataproxy cấp mã mới (uid, hid, item_id, brid, mid…) từ các file `dataproxy/data/pirate20002/<tên>`: mỗi file 4 byte little-endian, ghi mã kế tiếp.
   Các file này nằm trong container, còn DB nằm trong volume. Vì vậy sau khi tạo lại container (ví dụ khi build lại image), bộ đếm quay về giá trị lúc build.
   Khi đó bộ đếm tụt xa sau DB và game báo lỗi `Duplicate entry '…' for key 'PRIMARY'` (đánh phó bản, nhận tướng, vật phẩm, thư…).
   Trước khi dataproxy chạy, script tìm giá trị lớn nhất của mọi cột số nguyên trùng tên bộ đếm trong DB rồi đặt bộ đếm lên giá trị đó + 1.
   Bộ đếm không bao giờ bị hạ. Thông tin kết nối lấy từ `dataproxy/conf/config.xml`.
   - Bản 7 service: nếu không đọc được DB trong 120 s, container dừng để Docker khởi động lại và thử tiếp.
   - Bản một container: script chỉ ghi cảnh báo rồi vẫn chạy tiếp.
   - Xem trước mà không ghi gì: `docker exec vht-dataproxy python /usr/local/bin/vht-sync-ids.py --dry-run`.

Image dùng CentOS 7, vì glibc của CentOS 6 bị lỗi trên kernel của WSL2/Docker Desktop.
Các binary CentOS 6 vẫn chạy được trên CentOS 7. Riêng `libevent-1.4` (cho memcached) và `pcre-7` (cho nginx) được lấy từ RPM chính thức của CentOS 6, có kiểm tra chữ ký GPG.

## 7 service (`docker-compose.split.yml`)
```
docker compose -f docker/docker-compose.split.yml up -d --build
docker compose -f docker/docker-compose.split.yml ps
docker compose -f docker/docker-compose.split.yml stop      # dừng, giữ dữ liệu
```
Trước khi bật bản này, hãy dừng bản một container: `docker compose -f docker/docker-compose.yml stop`.

| Service | Container | IP | Gồm | Cổng |
|---|---|---|---|---|
| `db` | `vht-db` | .10 | MySQL 5.1 có sẵn trong bản gốc | 3306 (nội bộ) |
| `cache` | `vht-cache` | .11 | memcached | 11211 (nội bộ) |
| `dataproxy` | `vht-dataproxy` | .12 | dataproxy | 3300 (nội bộ) |
| `battle` | `vht-battle` | .13 | battle | 1234 (nội bộ) |
| `logic` | `vht-logic` | .14 | lcserver + php-fpm + phpproxy | 8002, 5555 (nội bộ) |
| `web` | `vht-web` | .15 | nginx (portal, trang Ruffle, file client, API :10001) + cầu nối WebSocket | **80, 8003 ra máy chủ** |
| `admin` | `vht-admin` | .16 | nginx giao diện quản trị; PHP chạy ở pool [admin] :5556 của logic | 127.0.0.1:8080 |

- Cả 7 service dùng chung image `vht-split:latest`; mỗi service chỉ khác lệnh chạy (`docker/vht-service.sh db|cache|…`).
- Các chương trình server cũ cấu hình bằng IP, nên mỗi service có IP cố định trong mạng `172.30.0.0/24`.
  Nếu dải này trùng với mạng của bạn, đặt `VHT_NET=10.77.0` (chỉ 3 số đầu) rồi build lại; IP được ghi vào image lúc build.
- Thứ tự khởi động: `db`, `cache`, `battle` → `dataproxy` → `logic` → `web`. Mỗi bước chờ bước trước healthy.
  Một tiến trình bị chết thì Docker tự khởi động lại container của nó (`restart: unless-stopped`).
- `logic` gộp lcserver, php-fpm và phpproxy, vì ba thành phần này dùng chung unix socket `phpproxy.sock`,
  chung đường dẫn file PHP và chung cổng private `127.0.0.1:8002` của lcserver.
- PHP của portal cũng chạy trong `logic`: nginx ở `web` chuyển file `.php` sang `logic:5555` (hai container có cùng đường dẫn file).
  Vì vậy file mà PHP ghi xuống đĩa nằm trong `logic`, nginx của `web` không thấy.
- Database nằm trong volume riêng `vht-split_mysql-data`, tách khỏi `vht_mysql-data` của bản một container.
  Lần đầu, volume này được copy từ image (bản chụp DB của VM). Hai MySQL không bao giờ dùng chung một thư mục dữ liệu.
- Log: `docker logs vht-<service>`; log riêng của từng chương trình vẫn nằm ở thư mục `log/` của nó trong container,
  ví dụ `docker exec vht-logic tail -f /home/pirate/lcserver/log/game20002.log.wf`.
- phpMyAdmin trong `www/` (chưa thử) không có file cấu hình, nên mặc định kết nối `localhost`. Ở bản này `logic` không có MySQL;
  muốn dùng thì đăng nhập với server `172.30.0.10`, hoặc thêm `config.inc.php` trỏ tới IP đó.

Thay đổi so với bản một container (`patch-for-split.sh`):
1. lcserver nghe người chơi trên IP của `logic`; cổng private vẫn là `127.0.0.1`.
2. **dataproxy:** binary đọc khoá `db.mdb_address`/`mdb_port`, `db.sdb_address`/`sdb_port`, `memcache.lc_address`/`lc_port`
   và `memcache.db_address`/`db_port`, không đọc `<address>` như trong file mẫu.
   Khi thiếu các khoá này, nó luôn dùng `127.0.0.1`, nên script vá khai báo rõ chúng. Dải `allowed_hosts` thêm `172.30.0.1-172.30.0.254`.
3. phpproxy: module `stat`/`data` trỏ tới `dataproxy`, `battle` trỏ tới `battle`; `lcserver` giữ `127.0.0.1`.
4. PHP: MySQL là `db`; `Server.cfg.php` trỏ dataproxy và lcserver đúng chỗ;
   `WhiteList.cfg.php` cho phép IP của `logic` và `web`; API nạp tiền gọi tới `web:10001`.
5. nginx: `fastcgi_pass` tới `logic:5555`. Image mới cũng có sẵn luật no-cache cho `/T9NuoYa/*.html` (trình duyệt không giữ bản cũ của trang portal).
6. Trang quản trị: xem mục dưới.

## Trang quản trị (service `admin`)
Giao diện quản trị người chơi: `http://127.0.0.1:8080` (đổi cổng bằng biến `VHT_ADMIN_PORT`; luôn chỉ nghe `127.0.0.1`).
Mã nguồn ở `admin/`; PHP chạy trong `logic` ở pool php-fpm `[admin]` (`:5556`, chỉ IP của `admin` được kết nối). Trang cũ `/_admincp_v4` ở web công khai `:80` đã bị chặn (trả 404).

Tạo tài khoản đăng nhập (mật khẩu nhập tại chỗ, lưu bcrypt; sai 5 lần khoá 15 phút, phiên hết hạn sau 8 giờ):
```
docker exec -it -u pirate vht-logic /home/pirate/programs/php/bin/php -c /home/pirate/programs/php/lib/php.ini /home/pirate/admin/bin/admin-user.php add <tên>
```

**Danh mục tên** (vật phẩm, tướng, thú cưỡi, trang trí thú cưỡi, pet chính/phụ, danh hiệu) do `admin/tools/build_catalog.py` sinh vào `admin/data/*.json`.
Tên lấy từ `xmls.txt` của client trong `vht-logic` (`/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`; các file `itemconfig.xml`, `heroes.xml`, `pet.xml`, `mountsRiding.xml`, `HorseDecorationItem.xml`, `title.xml`), tức là đúng tên người chơi thấy.
btstore chỉ dùng để lấy id hợp lệ. Mục máy chủ có mà client không có vẫn được giữ và hiện nhãn "không có ở client".
Ô tìm khớp cả khi gõ không dấu và khi gõ id. Danh mục được sinh lúc build image và khi chạy `admin/tools/sync.sh`.
Khi `xmls.txt` hoặc btstore trong `vht-logic` đổi, lần gọi API kế tiếp sẽ tự sinh lại danh mục ở nền (so với `admin/data/meta.json`, xem `/api/catalog.php?kind=meta`), không cần build lại.
Vì vậy khi sửa `xmls.txt`, hãy chép bản mới vào cả `vht-web` lẫn `vht-logic`.

**Ba đường ghi dữ liệu game** (không bao giờ ghi thẳng MySQL game):
1. `user.modifyUserByOther` qua `ServerProxy::asyncExecuteRequest`, chạy trong luồng lcserver của chính người chơi: bạc, vàng, kinh nghiệm, uy danh, VIP.
2. Thư kèm vật phẩm: `ItemManager::addItem` + `MailLogic::sendSysItemMail` chạy ngay trong tiến trình PHP của admin (tối đa 5 vật phẩm/thư, 50 vật phẩm/lần gửi; bảng `t_mail_0..9`, `t_item_0..9` chia shard theo uid).
3. Module rpcfw riêng `vhtadmin` (`addSecondary`, `addStars`, `addHero`, `reset`, `setLevel`), gọi qua `asyncExecuteRequest`.

Vì sao không sửa thẳng MySQL: dataproxy giữ bản đệm hàng trong memcached, và luồng lcserver của người chơi đang online giữ bản sao riêng rồi ghi đè lại khi lưu.
Sửa SQL trực tiếp sẽ bị ghi đè, hoặc để lại dữ liệu cũ/lệch. Phần đọc của admin dùng `CData->noCache()` và không bao giờ select cột `uid`.
`asyncExecuteRequest` luôn trả `"ok"`, nên admin đọc lại giá trị (thử lại 300 ms, tối đa 5 s) để biết có thành công không.
Hết 5 s mà chưa thấy giá trị mới (hoặc lỗi xảy ra sau khi đã gửi lệnh), kết quả là **"chưa xác nhận"** (cảnh báo vàng, nhật ký `unconfirmed`), không phải lỗi: lệnh có thể đã được áp dụng, đừng bấm lại mà hãy tải lại trang và kiểm tra giá trị.

Thao tác đặt cấp chỉ nâng, trừ khi đánh dấu "Cho phép hạ cấp". Ba thao tác cấp tướng chính, cấp và chuyển sinh đồng đội, cấp phòng thuyền và nghiên cứu đang **tạm khoá** (hiện xám) cho tới khi được kiểm chứng ghi thật trên một tài khoản thử; cấp tinh bàn vẫn dùng được.

File lõi game được thêm/vá bởi `admin/tools/patch-rpcfw.sh` (chạy trong `patch-for-split.sh` và `sync.sh`):
- `rpcfw/module/vhtadmin/` (chép vào);
- `rpcfw/def/Classes.def.php` (thêm 1 dòng);
- `rpcfw/conf/Framework.cfg.php` (thêm 1 mục trong `$ARR_PRIVATE_METHOD`).

Script giữ bản `*.orig` của lần chạy đầu, chạy lại không làm gì thêm (idempotent) và giữ nguyên CRLF.
