# Sửa 6 hoạt động sự kiện (2026-12-07)

Phần A, sửa lỗi: **xong và đã thử trong game** bằng tài khoản thử tportal1 (uid 25601).

Phần B, trang quản trị: **mới có thiết kế, đang chờ duyệt**, xem
`docs/superpowers/specs/2026-12-07-activity-manager-design.md`.

## Tóm tắt

| # | Hoạt động | Nguyên nhân (có bằng chứng) | Cách sửa | Thử trong game |
|---|---|---|---|---|
| 1 | Thương nhân hải tặc | Thiếu cả module server: rpc.log báo `require(module/outlet/Outlet.class.php) failed`. Ở client, `discount_goods.xml` chỉ có 1 món (id 1101), trong khi cần 294 món. Mọi đợt trong `discount_activity.xml` đều có closeTime 2099 nhưng buyTime 86400, nên hàng hết hạn. Module client bị sửa sang trả bằng vật phẩm 700083 "星辰之辉", vật phẩm không tồn tại ở cả client lẫn server. | Viết module `outlet` (getStock/buy/enter/leave). Sinh lại 2 XML: lịch 371 ngày, mỗi ngày từ 10:00 đến 10:00, 7 bộ hàng × 7 mức cấp × 6 món, giới hạn mua theo VIP. Sửa module client cho trả bằng vàng. Dịch tên món 121457 còn tiếng Trung. | Hiện 6 món. Mua 1 "Túi quà random" thì lượt mua giảm 100 → 99, `outlet.buy err:ok`. |
| 2 | Hoạt động ngày lễ | Đợt btstore `JIERIHUODONG` 132 (đợt client hiển thị) đã hết hạn từ 20241210, mọi tỉ lệ thưởng bằng 0, lật thẻ bị tắt, nên `getFestivalUserInfo` trả false. Mô tả và banner `guoqing.png` còn tiếng Trung. | Chép giá trị của đợt 131 sang 132, đặt thời gian 20220924040000 → 20991210040000. Dịch mô tả và chữ thời gian trong `jierihuodong.xml`. Vẽ lại banner thành "Tích điểm lật thẻ". | Banner và "HĐ phúc lợi" đã là tiếng Việt. Tích điểm 0 và Lần lật bài 0 hiện ra. |
| 3 | Thẻ tuần siêu lớn | Module `weekcard` chỉ là khung rỗng, luôn trả `sum_gold 0`, nên client luôn hiện nút "Nạp". Xu chuyển từ cổng vẫn được ghi vào `t_bbpay_gold`. | Viết lại module: tổng nạp lấy bằng `EnUser::getSumGoldByTime` trong thời gian HĐ, sau đó mua (300 vàng) và lĩnh mỗi ngày trong 7 ngày. Bảng `t_weekcard`. | Hiện thẻ đã mua, "Hôm nay đã lĩnh", "Số ngày lĩnh còn 6/7". |
| 4 | Đại tác chiến NV | Module `taskfight` là khung rỗng, `getInfo` trả `array()`, nên mọi nút bị khoá. | Viết module: 30 ngày NV, tiến độ đếm qua hook hành động, lĩnh thưởng, hoàn thành bằng vàng. Bảng `t_taskfight`. | Ngày 1 đã lĩnh. Ngày 2 có nút "Lập tức đi" và "Vàng h.thành". |
| 5 | Bảng Wanted | Thiếu cả module `bounty`. | Viết module: điểm theo thao tác (`bounty_operation.xml`, có trần theo ngày), xếp hạng, đổi 500 điểm lấy vật phẩm 60114, `settle()` gửi thư thưởng xếp hạng. Bảng `t_bounty`. | Bảng xếp hạng có 3 người. tportal1 hạng 3 với 240 điểm. |
| 6 | Phúc lợi Lễ tết | btstore `REWARD_SPRFEST_WELFARE` có end_time 1727193600 (25/09/2024), nên báo "invalid activity time". | Đặt lại thời gian 2023-02-07 10:00 → 2099-12-10 04:00. | Nút "Lĩnh P.lợi" sáng, danh sách 7 ngày hiện ra. Lĩnh ngày 1 được Beri +412500, C.tích +44000. |

Console trình duyệt không có lỗi nào của game. Lỗi duy nhất là CORS tới zuiyouxi.com, có từ trước.

Trong rpc.log, mọi lệnh `outlet.*`, `weekcard.*`, `taskfight.*`, `bounty.*`, `festival.*` và `reward.*SprFest*` đều trả `err:ok`.

## Cách tính điểm (hook)

Module mới `activitymgr` có `EnActivityMgr::on($action, $num, $uid)`. Hàm này chuyển hành động tới
`TaskFightLogic::onAction` và `BountyLogic::onAction`. Mỗi lời gọi bọc try/catch, có chống gọi lồng nhau, nên lỗi
ở đây không làm hỏng thao tác gốc.

Hook được chèn vào:

- `module/festival/EnFestival.class.php`: dòng đầu 20 hàm `addXxxPoint`, gồm ra khơi, tài nguyên, nấu ăn, đơn hàng,
  NV ngày, lương, nô lệ, tăng viện, PB tinh anh, thám hiểm, đấu trường, cướp, tấn công cảng, quyên góp, nói chuyện,
  kho báu, luyện, tăng tốc, tặng vàng, chiêm tinh.
- `module/user/UserObj.class.php::subGold`: tiêu vàng.
- `module/explore/Explore.class.php`: thám hiểm, tính 1 lần, hoặc 10 lần khi thám hiểm nhanh.
- `module/allblue/AllBlue.class.php::collectAllBule` và `module/impeldown/ImpelDown.class.php::getPrize`.

## File

Mọi file đã có cả trong repo lẫn trong container. Bản PHP trong repo và trong vht-logic trùng md5.

**Mới.** Đường dẫn tính từ `source/home/pirate/rpcfw/`:

- Cấu hình:
  - `conf/ActivityMgr.cfg.php`: lịch và thưởng mặc định của 4 hoạt động.
  - `conf/TaskFight.cfg.php`, `conf/Bounty.cfg.php`: sinh bằng `gen_conf.py`.
  - `conf/Outlet.cfg.php`: sinh bằng `gen_outlet.py`.
- `module/activitymgr/`: `ActivityMgr` (thời gian / chu kỳ / ngày game 04:00), `EnActivityMgr` (hook),
  `ActivityRewardUtil` (cho vật phẩm vào túi, gửi thư).
- `module/bounty/`, `module/outlet/`: mỗi thư mục có I*, lớp chính, Dao, Logic.
- `module/weekcard/`, `module/taskfight/`: viết lại, thêm Dao và Logic.

**Sửa.** Giữ CRLF, bản gốc lưu ở `_backups/activities-20261207/`:

- 5 file có hook kể trên.
- `def/Classes.def.php`: thêm một khối autoload, ở cả bản repo lẫn bản container (hai bản vốn khác nhau, tôi không chép bản này đè bản kia).
- btstore `JIERIHUODONG` và `REWARD_SPRFEST_WELFARE`.

**Client:**

- `assets/T9NuoYa/assets/xmls/xmls.txt`:
  - thay `discount_activity.xml`, `discount_goods.xml`, `jierihuodong.xml`, `itemconfig.xml` (chỉ món 121457);
  - md5 hiện tại `76cfaea0ff0d7516ba984528299f408d`.
- `assets/T9NuoYa/assets/bitmaps/holidayActivity/guoqing.png`.
- `ruffle/patched/modules/DiscountPromotionsModule.swf`:
  - md5 `1f89e87f…`;
  - mã sửa ở `ruffle/module-patches/DiscountPromotionsModule/`;
  - build bằng `MAIN=ruffle/patched/rf/Main.swf sh ruffle/build_module_with_main.sh DiscountPromotionsModule`.

**DB** `pirate20002`: đã tạo các bảng `t_weekcard`, `t_taskfight`, `t_bounty` theo `schema.sql`.

**Công cụ trong thư mục này:**

| File | Làm gì |
|---|---|
| `schema.sql` | tạo bảng |
| `fix_btstore.php` | sửa 2 khoá btstore |
| `viet_banner.py` | vẽ lại banner |
| `viet_jieri.py` | dịch `jierihuodong.xml` |
| `gen_conf.py <xmls.txt> <conf dir>` | sinh `conf/TaskFight.cfg.php` và `conf/Bounty.cfg.php` từ XML client |
| `gen_outlet.py` | sinh `conf/Outlet.cfg.php` và 2 XML của Thương nhân |
| `xmls_replace.py in out name.xml=file ...` | thay mục trong `xmls.txt`, giữ nguyên byte nén của mọi mục khác |

## Triển khai đã làm

- PHP: chép vào vht-logic, `chown 500:500`, đã `php -l`. Có hiệu lực ngay.
- btstore: xoá `data/btscache/JIERIHUODONG.php` và `REWARD_SPRFEST_WELFARE.php`, rồi `kill -USR2 10` đúng một lần, lúc khoảng 20:05 giờ container.
- `xmls.txt`, `guoqing.png`, `DiscountPromotionsModule.swf`: chép vào vht-web và vht-logic, vào `/home/pirate/www/T9NuoYa/assets/...`.
- Không restart hay build lại container nào. **Session cha cần build lại image** để thay đổi còn sau khi tạo lại container. Dockerfile chép `ruffle/patched/modules`, `assets` và `source`.

## Còn lại / lưu ý

- Logo nhỏ "热血海贼王" trên banner ngày lễ vẫn giữ nguyên.
- Lịch của Thương nhân hiện chỉ dựng sẵn tới 13/12/2027. Phần B sẽ cho lịch tự cuốn tới. Nếu chưa làm Phần B thì phải chạy lại `gen_outlet.py` trước ngày đó.
- Đại tác chiến hiện tính từ 09/04/2020, như XML gốc, nên cả 30 ngày NV đều đã mở và đi lần lượt. Ô "Thời gian NV" vì thế hiện ngày của năm 2020. Phần B, với chu kỳ, sẽ đặt mốc mới.
- Thưởng xếp hạng Wanted chỉ gửi khi gọi `BountyLogic::settle($aid)`. Kỳ hiện tại kéo dài tới 2099, nên chưa cần. Phần B có bước tự chốt kỳ.
- NV loại 14 (`dailyWorship`) không có module ở server, nhưng danh sách NV hiện tại không dùng loại này.
- Người chơi đang online phải tải lại trang mới nhận `xmls.txt` mới.

# Phần B: quản lý lịch mọi hoạt động trong trang admin (đã làm B1, B2)

Thiết kế đã duyệt: `docs/superpowers/specs/2026-12-07-activity-manager-design.md`.
Trang admin: `#/activities` (menu "Vận hành > Hoạt động"). Mọi thời gian theo giờ máy chủ (UTC+8).

## Thành phần

- `rpcfw/conf/ActivityRegistry.cfg.php`: danh mục khoảng 49 hoạt động (nhóm 1–3 và lịch cố định), có mốc mặc định, cách vá XML client và các trường thưởng.
- `rpcfw/module/activitymgr/ActivityMgr.class.php`: `window($key, $defStart, $defEnd, $now)` trả về kỳ đang mở hoặc null. Hỗ trợ chu kỳ tuần/tháng (thời lượng, ngày dừng) và chốt kỳ một lần (`t_activity_settle`). `toTime` nhận cả timestamp lẫn YmdHis, kể cả số nguyên 14 chữ số của btstore.
- `rpcfw/module/activitymgr/ActivityXml.class.php` và `rpcfw/www/activity_xmls.php`: nginx của vht-web chuyển `xmls.txt` sang vht-logic. Script này vá các file XML của hoạt động đã đặt lịch rồi gửi kèm ETag/304. Bản gốc lấy từ `xmls.base.txt`, chỉ cho vht-logic đọc. Thay đổi nginx nằm trong `docker/patch-for-split.sh`.
- DB: `t_activity_cfg` và `t_activity_settle`, xem `docs/activities-events/schema.sql`. "Khôi phục mặc định" ghi cfg rỗng, vì dataproxy không xoá được dòng.
- Admin: `admin/lib/Activities.php`, `admin/api/activities.php` (CSRF, mỗi thao tác một dòng admin_log), `admin/public/activities.js`. Thêm móc trong `app.js` gồm `window.VHT`, menu và route.

## Hoạt động đã nối lịch (`hooked`)

| key | Nơi kiểm tra |
|---|---|
| weekcard, taskfight, bounty, outlet, festival, festivalmall, sprfest | B1 (xem spec) |
| pachinko, luckypointer, roulette | `checkOpen()` |
| rollprestige | `getInitInfo()`. Trước đây không có lịch. |
| dig | `DigActivity::getConf()`. `opentime` lấy theo đầu kỳ để reset theo kỳ vẫn đúng. Khi đã đặt lịch thì bỏ điều kiện ngày mở server. |
| depositplan | `buyDepositPlan()`. Chỉ chặn mua, gói đã mua vẫn nhận thưởng. |
| charging | `CharityLogic::isTimeScale()`. Chỉ áp khi đã đặt lịch, không thì giữ cách tính cũ (thực tế luôn mở). |
| holidays, onlinegift | `getValidGiftId()`. holidays vẫn lọc theo thứ trong tuần của btstore. |
| spend | `Spend::getConfig()`. Vàng tiêu tính từ đầu kỳ. |
| arenadouble | `ArenaActivity::current()`, dùng cho `getActiveRate` và `getInfo`/`enterArena`. Có trường hệ số (rate). |
| boss | `BossUtil::activityRange` (getBossTime/getBeforeBossTime). Khung giờ trong ngày vẫn theo btstore. Chuỗi hẹn giờ boss đã dừng từ 2017, và khởi động lại container cũng không chạy lại. Lưu lịch boss ở trang admin sẽ gọi `Boss::rearmTimer` cho từng boss: nếu lần đánh ghi trong `t_boss` đã qua hơn 1 ngày thì đặt trận tới và thêm `boss.bossComing` vào `t_timer`; nếu chuỗi còn chạy thì không làm gì. Đã thử: lịch 7 ngày tạo đúng 2 hẹn giờ (15:25 và 20:55), gọi lại không bị trùng. Đã huỷ hẹn giờ thử. |
| turntable, exactivity_xmas/fireworks/randombox/gift, scratchcard, lottery, gatherweal, cardactivity, cardguess | Module mới của các session B3 (`b3-*.md`). Đã sửa XML client: turntable chỉ dòng cuối (`rows => 'last'`, mới thêm vào ActivityXml), chrismasWelfare chọn theo `type`. Thưởng vẫn sửa trong conf của từng module. cardguess: danh sách betTime trong XML chỉ tới 31/12/2028. |

Chưa mở quản lý (chỉ xem):
- secondpay: server chỉ có stub.
- rewardgold: không có lịch.
- growupplan: theo người chơi.
- dailysign: lịch tháng có sẵn tới 2099.
- Nhóm 3 còn lại: redpaper, blackjack, tehuishop, salesroom, playerreturn, obtactivity. Các hoạt động này chưa có module.

## Giới hạn đã biết

- Chu kỳ chỉ đổi thời gian mở. Với luckypointer, spend, holidays, onlinegift, charging, phần đã nhận/đã tiêu **không** tự làm mới mỗi kỳ.
- spend: vàng tiêu chỉ lưu 15 ngày gần nhất (`UserConf::SPEND_GOLD_DATE_NUM`). Kỳ dài hơn sẽ đếm thiếu.
- Người chơi đang online phải tải lại trang game mới nhận lịch mới ở client.

## Kiểm thử

- `admin/tests/http/activities_test.sh` (39), `admin/tests/php/activitymgr_test.php` (6), `ui_test.sh` có activities.js. `bash admin/tests/run.sh` pass hết (381).
- CLI: cả 11 module nhóm 2 đều đúng với mặc định, tắt thì đóng, bật thì mở, khôi phục thì về như cũ. XML client đổi theo lịch tuần, tắt (mốc 2000) và khôi phục (bản gốc).

## Bản sao lưu

`_backups/activities-b1/`, `_backups/activities-b2/` (bản gốc trước khi sửa).
