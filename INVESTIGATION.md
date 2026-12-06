# Điều tra game "Vua Hải Tặc" web (热血海贼王 – BabelTime, ~2012–2015)

Nguồn: VM VMware `Server/热血海贼王.vmx` (CentOS 6.4 x64, OpenSSH 5.3), IP `192.168.0.142`.
Truy cập: `ssh vht` (key `~/.ssh/vht_rsa`, alias trong `~/.ssh/config`).

> ⚠️ **VM bị nhiễm mã độc** – xem mục [Bảo mật](#bảo-mật--vm-bị-nhiễm-mã-độc) trước khi dùng tiếp.

## 1. Kiến trúc

```
Trình duyệt ── HTTP :80 (nginx) ──> /home/pirate/www          (portal đăng nhập PHP, admin, client Flash)
     │                                └─ T9NuoYa/T9NuoYa.html  -> nhúng Main.swf (SWF v11, AS3)
     │
     └─ TCP :8002 (AMF3 nhị phân, checksum "BabelTime", crossdomain policy)
            │
         lcserver  (C++ – gateway kết nối người chơi, group game20002)
            │ unix socket /home/pirate/phpproxy/var/phpproxy.sock
         phpproxy  (C++) ──> PHP CLI ──> rpcfw  (PHP – toàn bộ logic game, ~108 module)
            │                                   └─ conf/*.cfg.php, data/btstore (dữ liệu cấu hình game)
         dataproxy (C++ – proxy truy vấn DB) ──> MySQL  db `pirate20002` (431 file bảng InnoDB)
         battle    (C++ – server chiến đấu)
         memcached, zookeeper 127.0.0.1:2182 (thư mục zookeeper KHÔNG còn trên VM)
nginx :10001 ──> rpcfw/lib/api (API PHP nội bộ, php-fpm 127.0.0.1:5555)
```

Khởi động (theo `.bash_history`): `cd /home/pirate/lcserver && sh run.sh start game20002`,
`cd /home/pirate/programs/nginx && sh run.sh start`, `service mysqld start`, `zkServer.sh`.
Khi khởi động VM, hiện chỉ có nginx chạy; lcserver/mysql không tự chạy.

Tham số client (`T9NuoYa.html`): `host=192.168.0.142`, `port=8002`, `AMF=3`, `serverID=game20002`,
`assetPath=http://192.168.0.142/T9NuoYa/assets/`.

## 2. Những gì đã chép về

### `assets/` – client (1,6 GB)
| Thư mục | Nội dung |
|---|---|
| `T9NuoYa/Main.swf` | Client chính (Flash Player 11, AS3, nén CWS) – **chứa code client** |
| `T9NuoYa/loading.swf`, `T9NuoYa.html`, `swfobject.js`, `loadingTips.xml` | Trang nhúng + loader |
| `T9NuoYa/assets/battle` (933M) | Hiệu ứng/nhân vật chiến đấu (.swf) |
| `.../bitmaps` (7682 file), `tz` (npc/effect/body), `copy`, `map`, `moduleUi`, `uiHD`, `ui` | Ảnh PNG/JPG, sprite SWF |
| `.../swfs`, `modules` | Module giao diện dạng SWF (train, pet, guild, sail, …) |
| `.../music` (44 mp3), `sounds` | Âm thanh |
| `.../xmls/xmls.txt`, `talk` | Dữ liệu cấu hình/hội thoại client |
| `WebRes/` | Tài nguyên trang web portal |

Tổng client: ~2576 SWF, ~8200 PNG/JPG, 44 MP3, ~7264 TXT, ~500 XML/CXML, 4 file `.fla` (source Flash gốc).

### `source/` – server, web, database (giữ nguyên đường dẫn gốc của VM)
| Đường dẫn | Nội dung |
|---|---|
| `source/home/pirate/rpcfw` | **Source PHP logic game** (module/, lib/, conf/, data/btstore …) |
| `source/home/pirate/lcserver`, `battle`, `dataproxy`, `phpproxy` | Bản build C++ (ELF x86-64, không có source C++), conf XML, run.sh |
| `source/home/pirate/www` | Portal PHP (index.php, member.php), `_admincp_v4` (GM tool), phpMyAdmin |
| `source/home/pirate/programs` | nginx, php, memcached, mysql (đã bỏ mysql-test/sql-bench/docs) |
| `source/home/pirate/programs/mysql/var` | **Dữ liệu MySQL thô** (`pirate20002`, `t9@002drxhzw@002dweb`, ibdata1) |
| `source/etc/rc.local` | Script khởi động (có dòng chạy mã độc `/etc/init.d/samba`, KHÔNG dùng lại) |

Không chép: nội dung các thư mục `*/log/` (~275 MB log), mysql-test/sql-bench/docs. Cấu hình MySQL nằm ở `programs/mysql/etc`.

Đã kiểm chứng: số file và tổng byte khớp tuyệt đối với server (assets 18.803 file / 1.617.310.742 byte; source 5.698 file / 1.616.111.326 byte), md5 `Main.swf` trùng khớp.

## 3. Đổi tên / cách ly
- `assets/battle/A905??.swf` (tên file chứa `?`, không hợp lệ trên Windows; là bản trùng hỏng của `A905索隆.swf`) → đổi thành `A905_broken_name.swf`.
- `T9NuoYa/php.php` là **webshell** (mật khẩu `root`) → đã chuyển khỏi `assets/` sang `_quarantine/php.php.txt`.
- Hai bản sao khác của cùng webshell đó (cùng mã, 87 KB, ngày 2018-09-14), tìm thấy sau khi quét theo chữ ký:
  `www/app/sys/res.php` → `_quarantine/res.php.txt`, `rpcfw/lib/api/hzw_api.php` → `_quarantine/hzw_api.php.txt`.
  Không file nào trong game gọi tới chúng; các `hzw_*.php` còn lại (addhero, mail, recharge) là API quản trị thật, nhỏ, giữ nguyên.

## 4. Bảo mật – VM bị nhiễm mã độc
- `/etc/seconfig/samba postgresql-auto-update`: binary Go, chạy root, **~98% CPU** (rất có thể là trình đào coin), tự khởi động qua `/etc/init.d/samba` và `/etc/rc.local`.
- Tiến trình `/linux-gnu system-update`: file đã bị xoá khỏi đĩa nhưng vẫn đang chạy (kiểu cửa hậu tự ẩn).
- `/lib/libudev.so` (2022) + binary tên ngẫu nhiên trong `/bin` (`gelcud`, `ducleg`, `cjsutkeuyj`…) được tạo lại mỗi lần khởi động kèm script init: đúng dấu hiệu họ botnet **XOR.DDoS**.
- `crontab` bị xoá khỏi hệ thống; `/root/xrig` (dấu vết xmrig).
- Webshell `www/T9NuoYa/php.php`, cùng 2 bản sao `www/app/sys/res.php` và `rpcfw/lib/api/hzw_api.php`; `l.php` (PHP probe), `phpinfo.php`, phpMyAdmin để mở.
- VM nối mạng qua NAT (VMnet8), nên có thể đang đào coin / tham gia DDoS ra Internet.

**Khuyến nghị:** ngắt mạng VM (hoặc chuyển sang Host-only) và không đưa VM này ra Internet.
Khi dựng lại server, dùng OS sạch rồi chỉ chép thư mục game từ `source/`.
Các file trong `source/` không chứa mã độc hệ thống (chỉ lấy `/home/pirate` và 2 file cấu hình), nhưng vẫn nên quét lại.

## 5. Dịch ngược client (`Main.swf`)

Công cụ: JPEXS FFDec 26.6.0 (`Tool/ffdec`), chạy bằng Java 21. Kết quả: `source/client/Main/scripts` (1.829 file `.as`),
`source/client/loading/` (loader), log ở `source/client/ffdec_*.log`.

- Code **không bị làm rối**: tên class/hàm/biến thành viên còn nguyên (chỉ biến cục bộ thành `_loc1_`…). Khoảng 250.000 dòng AS3 (không tính cmodule).
- Toàn bộ class game dịch ngược sạch. 53 file lỗi (`§§goto`) đều nằm trong `cmodule/encrypt`, là mã C biên dịch bằng Alchemy, không ảnh hưởng.
- `Main.swf` **không nhúng hình/âm thanh**: mọi đồ hoạ tải từ `assets/` (UI ở `assets/ui`, `uiHD`, `moduleUi`, module ở `assets/swfs`, `modules`).

### Cấu trúc code
| Package | Số class | Vai trò |
|---|---|---|
| `main.as`, `PirateMain.as`, `ReleaseMain.as` | – | Entry point: đọc flashvars, kết nối socket, nạp XML, khởi động `AppFacade` |
| `game/modules` | 757 | 67 tính năng (MVC kiểu PureMVC: Proxy/Mediator/Command/View) |
| `game/data`, `game/items`, `game/xmlParsers` | 135 / 73 / 76 | Model dữ liệu, item, parser file cấu hình XML |
| `game/net` | 4 | **`BabelTimeSocket`** (giao thức) + `NetConst` (2.345 hằng: tên method RPC và callback) |
| `mmo` | 180 | Framework UI riêng (control, popup, loader…) |
| `com/greensock`, `com/hurlant`, `com/worlize`, `mx`, `org` | – | Thư viện: TweenLite, crypto, giải mã GIF, Flex |
| `cmodule/encrypt` | 263 | Thư viện C (Alchemy) tính checksum MD5 |

### Giao thức mạng (`game/net/BabelTimeSocket.as`)
TCP thô (`flash.net.Socket`), big-endian, thân gói tin là **AMF3**.

**Client → server**
```
uint32  bodyLength
uint8   useEncrypt (0/1)     // true sau khi nạp xong XML (main.as) và khi gọi user.login
uint8   0
uint16  0
[16 byte checksum]           // chỉ khi useEncrypt = 1: MD5("BabelTime" + body), raw 16 byte
body = AMF3 { method:"user.login", args:[...], token:"<token>", type:2|1,
              callback:{ callbackName:"re.user.login", callbackParameID?:uint } }
```
**Server → client**
```
uint32 bodyLength, int8 encrypt, int8 compressed, int8 protocol(0 = cũ), int8 reserved
[16 byte nếu encrypt]  body (zlib nếu compressed) = AMF3 { err:"ok"|"ping"|..., ret, token, time,
                                                         callback:{callbackName, callbackParameID} }
protocol mới: body.ret là mảng nhiều kết quả như trên.
```
- Server trả `token` mới trong mỗi gói; client gửi lại `token` ở request kế tiếp.
- `err:"ping"` là heartbeat (theo cấu hình lcserver là 60 giây).
- Có thêm 4 socket phụ cho tính năng liên server (card, boat challenge, pirate arena, peak king fight), host/port do server gửi về.
- Công thức checksum suy ra từ hàm `lcserver()` trong `cmodule/encrypt` (được xuất ra với tên `encrypty`): chuỗi `"BabelTime"` nối với các byte body, rồi MD5. Khớp với `mess_code` = `BabelTime` trong `lcserver/conf/game20002.xml`. *Chưa kiểm chứng bằng gói tin thật.*
- Đăng nhập: `user.login` với `{pid, ptype, ...}` từ portal → server trả `"ok"`/`"full"`/`"timeout"`, sau đó gọi `user.getUsers`. Phía server tương ứng: `rpcfw/module/user/User.class.php`.

### Các SWF tài nguyên và module
Script hàng loạt chạy FFDec cho từng thư mục trong `assets/T9NuoYa/assets`. Kết quả nằm ở `source/client/assets/<thư mục gốc>/<tên file>.swf/scripts/`
(log: `source/client/ffdec_assets.log`, `source/client/assets_modules_ffdec.log`).

| Thư mục | SWF có code | File `.as` | Nội dung code |
|---|---|---|---|
| `modules` | 143 | 3.147 | **Module tính năng** (BattleModule 205 class, TeamWar, CopyGame, TowerFight, Pet, Town, Blacksmith…) |
| `moduleUi` | 160 | 2.419 | Lớp giao diện của từng module |
| `ui`, `uiHD` | 4 | 870 | Bộ UI chung (`UIAsset.swf` được nạp đầu tiên, cùng `uiHD.swf`) |
| `battle` | 1.114 | 6.454 | Nhân vật/hiệu ứng chiến đấu: mỗi SWF có vài class animation (`A602_attacks`, `_beAttack`, `_block`…) |
| `battleRecord` | 2 | 1.842 | Trình phát lại trận đấu (bản riêng của engine battle + cmodule mã hoá) |
| `copy`, `swfs`, `map`, `teamWar`, khác | 1.116 | 3.700 | Mô hình phó bản, NPC, bản đồ, hiệu ứng |

Tổng cộng 2.539 SWF có code → 18.432 file `.as` (58 MB). Main.swf nạp module qua `UrlManager`/`UIManager`, đường dẫn tương đối với `assetPath`.

Lỗi còn lại không ảnh hưởng tới logic:
- 53 file `§§goto` trong `battleRecord/Battle.swf` đều thuộc `cmodule` (thư viện C).
- `battle/A602.swf` bị hỏng một phần tag font/text (1.258 cảnh báo); 3 class animation dịch thiếu.
- **4 file SWF thực chất là trang "404 Not Found" của nginx** (bản gốc đã thiếu từ bộ cài):
  `modules/BlackMarketModule.swf`, `modules/ScoreChangeGoods.swf`, `modules/TestWorldMap.swf`, `moduleUi/swfs/ChangeGoodsModule.swf`.
  Hai trang `battleRecord/history/history-3.html` và `history-4.html` cũng là trang 404.

## 6. Đã chạy được client gốc bằng Ruffle (2026-12-06)
Chi tiết: [ruffle/README.md](ruffle/README.md). Đã thử trên Chrome: đăng nhập thành công, vào thị trấn, mở được các cửa sổ chức năng, chữ tiếng Việt hiển thị đúng.
Cách khởi động: `ssh vht 'sh /home/pirate/start_all.sh'`, rồi mở `http://192.168.0.142/`.

**Thời gian tải: từ ~3 phút (trang bị treo, Chrome báo "Trang không phản hồi") xuống ~15 giây.** Nguyên nhân và cách sửa:

| Bước khi tải | Bản gốc trong Ruffle | Sau khi sửa |
|---|---|---|
| Dựng XML cho 289 file cấu hình (60 MB) | ~10 s, một khung hình | ~8 s, chia nhiều khung hình |
| `SkillAndBuffXMLManager.iniSkill` | 109 s | < 0,3 s |
| `SkillAndBuffXMLManager.iniBuff` | 41 s | < 0,3 s |
| ~50 hàm khởi tạo khác trong `main.initXML` | ~10 s, một khung hình | như cũ, chia nhiều khung hình |

`iniSkill`/`iniBuff` gọi `xml.children()` ở mỗi vòng lặp, nên mỗi vòng dựng lại toàn bộ danh sách (O(n²)).
Flash Player tối ưu được trường hợp này, Ruffle thì không. Các lớp đã sửa nằm ở `ruffle/patches/`, bản `Main.swf` đã build ở `ruffle/patched/rf/Main.swf`.
Kết quả giống hệt bản gốc, chỉ khác thứ tự thời gian. Lần chạy cuối, lần treo dài nhất là 4,3 s.

**Sau đăng nhập: từ một khối treo khoảng 80 s (và bị ngắt kết nối) xuống các lần treo ngắn, dài nhất khoảng 4 s.**
Sau khi đăng nhập, server gửi một loạt dữ liệu: tướng, thú nuôi, quán rượu… Mỗi callback dựng hàng trăm đối tượng,
và mỗi đối tượng lại tra cấu hình XML bằng bộ lọc E4X hoặc tách chuỗi lặp đi lặp lại. Cách sửa:

| Callback | Trước | Sau | Nguyên nhân chính |
|---|---|---|---|
| `TavernData` (142 tướng) | 32 s | 3,4 s | `ItemManager` lọc E4X; `indexRidePetProperty` tách chuỗi thú cưỡi ~50 lần cho mỗi tướng |
| `GroupData` | 77 s | 2,9–3,7 s | Lọc ấn chương (17.550 nút), thiên phú, chuyển chức, công nghệ |
| `PetGroupData` | 5,6 s | < 0,3 s | `PetManager`/`PetSkillManager` lọc E4X theo `id` |
| `PetDeputyData` | 1,6 s | < 0,3 s | như trên |

- `BabelTimeSocket` giờ xếp các gói trả lời vào hàng đợi và xử lý trong giới hạn 50 ms cho mỗi tác vụ của trình duyệt,
  rồi nhường lại cho trình duyệt. Nhờ vậy các callback không còn gộp thành một khối treo dài (trước đó là một khối khoảng 19 s).
- **Ngắt kết nối sau đăng nhập.** lcserver giới hạn mỗi kết nối 40 yêu cầu/giây (`max_request_per_second`).
  Trong lúc trang bận, Ruffle giữ lại các gói game gửi đi rồi đẩy ra một lượt, nên server đóng kết nối
  (`Connection send 41 requests per second, close now`). Đã nâng ngưỡng lên 200 trên VM và trong Docker.
- Lỗi `TitleListData` #1009, `boatids` và `_all_exp` trong console đã có từ trước khi sửa, do dữ liệu server; không do bản vá.

### Đã gỡ mã độc trên VM
- Trước khi gỡ: đã chụp snapshot VMware `before-malware-cleanup-2026-12-06`.
- Đã dừng các tiến trình, chuyển file vào `/root/quarantine/20261206-151307/` (bỏ quyền chạy, không xoá):
  `/etc/seconfig/samba`, `/lib/libudev.so`, `/bin/ducleg`, `/bin/gelcud(.sh)`, `/bin/nrexbfxgsc`, 23 file rỗng tên ngẫu nhiên trong `/bin`, `/tmp/seconfig`,
  các script `/etc/init.d/{samba,gelcud,nrexbfxgsc}` cùng symlink `rc?.d`; đã bỏ dòng `/etc/init.d/samba &` trong `rc.local` (bản gốc lưu trong thư mục quarantine).
- 3 webshell PHP (`www/T9NuoYa/php.php`, `www/app/sys/res.php`, `rpcfw/lib/api/hzw_api.php`) cũng đã chuyển vào `/root/quarantine/20261206-151307/www/` (chmod 000).
  Quét lại toàn bộ `/home/pirate` theo chữ ký và các mẫu cửa hậu thường gặp (`eval($_POST…)`, `assert($_REQUEST…)`…): không còn.
- Sau khi khởi động lại VM: không còn tiến trình lạ, `/bin` không còn file mới, không có kết nối ra ngoài.
- Vẫn nên đổi mật khẩu root (đang là mật khẩu yếu), vì nhiều khả năng đây là đường mã độc vào máy.

### Lỗ hổng còn lại trong bản game này (chưa sửa)
- `T9NuoYa*.html?sid=<id>`: `sid` chính là ID tài khoản, không có xác thực, nên ai biết ID là vào được tài khoản đó.
- `app/Game/game.php` và các trang PHP khác ghép chuỗi trực tiếp vào câu SQL (SQL injection).
- MySQL `root` không có mật khẩu và nghe trên `0.0.0.0:3306`; phpMyAdmin, `phpinfo.php`, `l.php` mở công khai.
- Chỉ nên chạy trong mạng nội bộ / Host-only, không đưa ra Internet.

## 7. Hướng nâng cấp khỏi Flash
1. **Nhanh nhất – Ruffle** (trình giả lập Flash bằng WebAssembly): nhúng `Main.swf` bằng Ruffle thay cho swfobject.
   Trình duyệt không mở được socket TCP thô, nên cần **websockify** (hoặc proxy WebSocket→TCP) đặt trước lcserver :8002,
   rồi cấu hình `socketProxy` của Ruffle. Cần kiểm tra mức hỗ trợ AS3 của Ruffle với client này.
2. **Lâu dài – viết lại client HTML5** (PixiJS/Phaser + TypeScript):
   - Dịch ngược `Main.swf` và các module SWF bằng JPEXS FFDec để lấy code AS3 (giao thức, UI, logic).
   - Xuất sprite/animation từ SWF ra spritesheet PNG/JSON; MP3 giữ nguyên.
   - Giao tiếp: giữ lcserver, viết thư viện AMF3 + checksum cho JS qua WebSocket gateway; hoặc thay lcserver bằng gateway WebSocket mới gọi thẳng rpcfw.
3. **Server**: rpcfw là PHP 5.x cũ (2013), các binary C++ build cho CentOS 6. Có thể chạy trong container CentOS 6/7 sạch;
   về lâu dài nên port rpcfw lên PHP 8 hoặc viết lại.

## 8. Trang quản trị: kiểm chứng bản đệm dataproxy và việc ngoài phạm vi (2026-12-06)
- **Bản đệm dataproxy:** sửa thẳng MySQL không an toàn. Sau khi luồng lcserver của người chơi ghi dữ liệu, đọc lại qua dataproxy vẫn trả giá trị cũ (stale) cho tới khi dùng `CData->noCache()`.
  `LocalQueryCache` đệm các hàng có cột `uid`, nên phần đọc của admin dùng `noCache()` và không select `uid`.
  Vì vậy admin chỉ ghi qua lcserver/module rpcfw (xem `docker/README.md`), không ghi SQL.
- **Ngoài phạm vi, chưa sửa:**
  1. `rpcfw/lib/api/hzw_addhero.php` (nginx `:10001`) đưa thẳng `htid` vào `passthru(...)` (chạy lệnh shell tuỳ ý) và ghép SQL. Cổng `10001` không mở ra máy chủ nhưng vẫn gọi được từ mạng nội bộ.
  2. Web công khai `:80` vẫn phục vụ `www/phpinfo.php` và `www/phpMyAdmin`.
  3. Pool php-fpm `[pirate]` nghe `0.0.0.0:5555` mà không có `listen.allowed_clients`.
