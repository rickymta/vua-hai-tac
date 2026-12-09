# Quản lý toàn bộ hoạt động và event trên trang quản trị: thiết kế (chờ duyệt)

Ngày: 2026-12-07.

Yêu cầu của người dùng: "Đưa toàn bộ các hoạt động, event vào trang quản trị để quản lý."
Phần A (sửa 6 hoạt động) đã xong, xem `docs/activities-events/README.md`.

Danh mục bên dưới lấy từ ba nguồn:

- **Client:** `SpecialButtonModule.as` và `SpecialButtonMediator.as` trong Main, các XML trong `xmls.txt`, các module SWF.
- **Server:** `rpcfw/module`, `conf/*.cfg.php`, btstore.
- **Server đang chạy:** game20002, mở từ **01/09/2017 10:00**. Mốc so sánh là ngày 07/12/2026.

## 1. Client và server quyết định thời gian thế nào (điều thiết kế phải bám theo)

- **Client không nhận danh sách nút từ server.** Mỗi nút được viết cứng trong `SpecialButtonModule`, và có một hàm `xxxIsShow()` riêng trong `SpecialButtonMediator.getShowButtons()`. Hàm đó đọc XML của chính nút ấy rồi kiểm tra hai điều:
  - `ngày mở server ≤ gate` (gate là `showtime` / `needOpenTime` / `openNeedTime` / `serverTime` / `show_time`);
  - `start < giờ hiện tại < end`.
- **Mỗi file XML dùng tên thuộc tính và cách chọn dòng riêng.**
  - Tên thuộc tính khác nhau: `opentime/endtime`, `starttime/endtime`, `startTime/closeTime`, `beginTime/endTime`, `start_time/end_time`, `time="a,b,c,d"`.
  - Cách chọn dòng khác nhau: chỉ dòng đầu; dòng nào đang chứa giờ hiện tại (`getAciTimeId`); dòng cuối trở về trước; hoặc theo `type`.
  - Định dạng ngày khác nhau: `YmdHis`, `Y-m-d-H-i-s`, `Y|m|d|H|i|s`.
- **Server mỗi module tự kiểm tra thời gian**, lấy từ một trong năm nguồn:
  - btstore (`JIERIHUODONG`, `REWARD_*`, `SPEND_ACCUM`, `DIG_ACTIVE`, `BOSS`…);
  - hằng số trong class (roulette, luckypointer, pachinko);
  - file conf (`DepositPlanConf`, `ArenaActivity`);
  - độ lệch tính từ ngày mở server (charity, achievements, mergeserver);
  - `ActivityMgr` mới, hiện chỉ 4 hoạt động dùng.
- **Hệ quả:** muốn bật, tắt hay đổi lịch một hoạt động thì phải sửa **cùng lúc** XML client (start, end và gate) và nguồn thời gian ở server. Lệch nhau là nút hiện mà bấm báo lỗi, hoặc ngược lại.
- **Không file nào ngoài DB còn lại sau khi build lại.** vht-web, vht-logic và vht-admin không dùng chung thư mục. Chỉ MySQL có volume.

## 2. Danh mục

Cột "Nhóm" là thứ tự làm, giải thích ở mục 4. Chữ viết tắt:

- **HĐ:** đang mở.
- **HẾT:** đã hết hạn.
- **CHẶN:** gate ngày mở server làm nút bị ẩn trên server 2017.
- **STUB:** module server rỗng hoặc thiếu.

### 2a. Event có lịch (nút trên thanh hoạt động)

| # | Hoạt động | Nút → SWF | Server (module.method) | Thời gian: client / server | Hiện trạng | Thưởng nằm ở | Nhóm |
|---|---|---|---|---|---|---|---|
| 1 | Thẻ tuần siêu lớn | WeekCardModule | weekcard.* | `week_rewards.xml` / ActivityMgr | HĐ (đã sửa ở Phần A) | ActivityMgr `day_reward` + XML | 1 |
| 2 | Đại tác chiến NV | TaskActivityModule | taskfight.* | `task_activity.xml` / ActivityMgr | HĐ (Phần A) | `task_activity_info.xml` + `TaskFight.cfg` | 1 |
| 3 | Bảng Wanted | WantedWinModule | bounty.* | `bounty.xml` / ActivityMgr | HĐ (Phần A) | `bounty_reward.xml` + `Bounty.cfg` | 1 |
| 4 | Thương nhân hải tặc (giảm giá) | DiscountPromotionsModule | outlet.* | `discount_activity.xml` / ActivityMgr + `Outlet.cfg` | HĐ (Phần A) | `discount_goods.xml` + `Outlet.cfg` | 1 |
| 5 | H.động lễ tết (lật thẻ) | HolidayModule | festival.getFestivalUserInfo/flopCards | `jierihuodong.xml` / btstore JIERIHUODONG | HĐ (Phần A) | btstore JIERIHUODONG(_JIANGLI) | 1 |
| 6 | Phúc lợi Lễ tết (7 ngày) | SignActivityModule | reward.*SprFestWelfare | `festival_reward.xml` / btstore REWARD_SPRFEST_WELFARE | HĐ (Phần A) | btstore → REWARD_ONLINE_LIB | 1 |
| 7 | HĐ Thương thành (đổi điểm lễ) | ChangeGoods | festival.getExchangePoint/exchangeItem | `jieri_shop.xml` / btstore FESTIVALMALL | **Lỗi:** client hiện nút, nhưng server đóng vì gate `festival_server_opendate` 2017-01-25 < ngày mở server | FESTIVALMALL | 1 |
| 8 | Vòng quay may mắn (pachinko) | LuckyLotteryModule | pachinko.* | `ernie.xml` / hằng số class | HĐ | hằng số `$REWARDS` (từ `ernie_reward.xml`) | 2 |
| 9 | Quay số may mắn (lucky pointer) | RouletteWheelModule | luckypointer.* | `LuckyPointer.xml` dòng 0 / hằng số class | HĐ | `$REWARDS` trong class | 2 |
| 10 | Vòng quay Danh vọng | RollPrestige | rollprestige.* | `prestige_roulette.xml` dòng 0 / *server không kiểm tra giờ* | HĐ. Session "vòng quay danh vọng" vừa sửa xong | `$prestige` trong class | 2 |
| 11 | Vòng quay K.nghiệm | ExperiencePlate | roulette.* | `roulette.xml` **chỉ dòng 0** (hết 2018) / hằng số class | HẾT. **Session ExperiencePlate đang sửa**, không đụng | hằng số `EXP_*` | 2 |
| 12 | HĐ Đào vàng | DigTreasureModule | digactivity.* | `dig_active.xml` (dạng `Y-m-d-H-i-s`) / btstore DIG_ACTIVE | HĐ. Session vòng quay vừa sửa | DIG_DROP | 2 |
| 13 | Quỹ hải tặc | DepositPlanModule | depositPlan.* | `layIn.xml` / `DepositPlanConf::BUY_*` | HĐ | btstore FOUNDATION | 2 |
| 14 | Lễ bao thời hạn (nạp lần 2) | SecondRechargeModule | user.getSecondPay* | `payAgainreward.xml` / (cần kiểm tra) | HĐ | `payAgainreward.xml` + server | 2 |
| 15 | Phản hồi nạp thẻ | ChargeModule | charity.fetchCharity | `charging_reward.xml` (dạng `Y\|m\|d…`) / btstore CHARGING_REWARD + 30 ngày | **Lệch:** client 2099 nên luôn hiện; server game20002 dùng mốc 2017-09-01 nên đã HẾT | CHARGING_REWARD → REWARD_ONLINE_LIB | 2 |
| 16 | Vui vẻ Online (thưởng cuối tuần) | SummerHolidayOnlineModule | reward.*Holidays* | `summer_online_prize.xml` / btstore REWARD_SUMMER | CHẶN (client), HẾT 2024 (server) | REWARD_SUMMER | 2 |
| 17 | Quà online theo thời gian | GetGiftInfo (Main) | reward.getGift* | `online_gift.xml` / btstore REWARD_GIFT | HẾT 2024 | REWARD_GIFT → REWARD_ONLINE_LIB | 2 |
| 18 | Tích lũy tiêu phí | ConsumptionTotalModule | spend.* | `xiaofei_leiji.xml` (dạng `Y-m-d…`) / btstore SPEND_ACCUM | HẾT 2020 / 2024 | SPEND_ACCUM | 2 |
| 19 | Kế hoạch trưởng thành | GrowPlanModule | growupplan.* | `growReward.xml` + cờ server | Chỉ hiện khi đã kích hoạt | GROW_REWARD | 2 |
| 20 | Điểm danh hằng ngày / 7 bước / điểm danh bổ sung | DailySignModule | reward.*Sign* | `sign.xml`, `signDay.xml` / btstore REWARD_SIGNDAY, REWARD_SIGN | HĐ. **Session "điểm danh" đang sửa**, không đụng | REWARD_SIGNDAY, REWARD_SIGN | 2 (sau cùng) |
| 21 | Cào trúng thưởng (Scratch) | ScratchCardModule | scratchcard.* | `Scratch.xml` / — | STUB (thiếu module) | `Scratch.xml` | 3 |
| 22 | Cào trúng thưởng (guaguale) | Sweepstakes | lottery.* | `guaguale.xml` / — | STUB | `guaguale.xml` | 3 |
| 23 | Thế giới tầm bảo / Quay thưởng vui vẻ | NewHappyBigWheel / HappyBigWheel | turntable.* | `turntable.xml` / — | STUB | `turntable.xml` | 3 |
| 24 | Thu thập lời chúc | GatherWordActivity | gatherweal.exchange | `collection_words.xml` / — | STUB | XML | 3 |
| 25 | Hoạt động ngày lễ (Giáng sinh) | Christmas2013Module | exactivity.* | `chrismasWelfare.xml` type 1, 2 / — | STUB | XML | 3 |
| 26 | Pháo hoa vui vẻ | ModuleHorseFire | exactivity.* | `chrismasWelfare.xml` type 3 | STUB | XML | 3 |
| 27 | Năm mới đại cát (hộp ngẫu nhiên) | RondomBoxModule | exactivity.exchange | `chrismasWelfare.xml` type 4 | STUB | XML | 3 |
| 28 | Quà sinh nhật | ValentinesDay2014Module | exactivity.exchange | `chrismasWelfare.xml` type 5 | STUB | XML | 3 |
| 29 | Thu thập thẻ bài | CardActivityModule | festival.buyCard/sellCards/getAreadyBuyInfo | `card_activity.xml` / — | STUB (các hàm trả `array()`) | XML | 3 |
| 30 | Vui đoán thẻ bài | ModuleCardLucky | cardguess.* | `cardguess_activity.xml` (**ngày ghi sai, 13 chữ số**) | STUB | XML | 3 |
| 31 | 红包 Lì xì (chưa dịch) | RedPaperModule | bonusGrap.* | `redpaper.xml` | CHẶN + STUB | XML | 3 |
| 32 | 黑杰克 Blackjack (chưa dịch) | BlackjackModule | twentyOneScores.* | `twentyone_lucky.xml` | HẾT 2024 + STUB | XML | 3 |
| 33 | Thương thành ưu đãi | PreferenceShopModule | tehuishop.* | `tehuishop.xml` | HẾT 2014 + STUB | XML | 3 |
| 34 | Sàn đấu giá ngầm | UndergroundAuctionModule | salesroom.* | `sale.xml` | HẾT 2016 + STUB | XML | 3 |
| 35 | Quay về VHT / Quà tinh anh | PlayerReturnModule | festival.*Feedback* | `oldPlayerReturn.xml` | Client lỗi (đọc thiếu `@`), nên không bao giờ hiện. Server STUB | XML | 3 |
| 36 | HĐ hỏi đáp (cửa vào nhanh) / Đại chiến vượt ải / Phản hồi siêu lớn | ModuleObtActivity / PushTower / RechargeIncentive | answer.*, —, charity.*AfterOpenServer | `obtActivity.xml`, `tuitu.xml`, `valuereturn.xml` | HẾT 2014–2019, phần lớn STUB | XML | 3 (cuối) |

### 2b. Event theo cờ server hoặc theo tài khoản (không có cửa sổ ngày trong XML)

| Hoạt động | Cơ chế | Nhóm |
|---|---|---|
| Lương mỗi ngày (VIP, danh vọng, wanted) | Hằng ngày, `charity.fetch*Salary` | chỉ hiển thị |
| Lĩnh vàng | `reward.getRewardGold`, bật/tắt bằng `GameConf::$CLOSE_ADD_GOLD` | 2 (bật/tắt, số vàng) |
| Lần đầu nạp / Khuyến mại nạp | `user.*PayReward`, cờ flashvar | chỉ hiển thị |
| HĐ mở server / Xếp hạng mở server | Tính từ ngày mở server (OPEN_PRIZE, gm rankingReward), đã HẾT | chỉ hiển thị |
| HĐ liên thông / Bồi thường liên thông | Cần `GameConf::MERGE_SERVER_OPEN_DATE`, đang TẮT | chỉ hiển thị |
| Quà toàn server / Bồi thường | `payback.*`, dòng trong DB do hàm private tạo | 2: trang quản trị tạo đợt payback (thưởng cho mọi người) |
| Thưởng đấu trường nhân đôi | `ArenaActivity::BEGIN/END_TIME` (2017–2018, HẾT) | 2 |
| Boss thế giới | btstore BOSS `activity_start/end_time` **HẾT 2024**, khung 15:30 và 21:00 | 2 (quan trọng: boss đang không chạy) |
| Chiến tranh thế giới liên server | WORLDWAR, các đợt năm 2022, HẾT, cần nhiều server | ngoài phạm vi |

### 2c. Lịch cố định hằng ngày hoặc hằng tuần (tính năng thường trực, không phải event)

Gồm:

- Hải chiến phe (groupwar, 19:45);
- Olympic (12:30);
- Tranh tài nguyên thế giới (2 ngày một lần);
- Thuyền kho báu NPC (9:00, 14:00, 19:00);
- Tài nguyên NPC, đào cảng, AllBlue;
- Thanh "hoạt động sắp diễn ra" trong `activity.xml` (Boss Rồng Punk, Kraken, Lôi đài…).

Bước đầu, các mục này **chỉ hiện trong danh mục** (giờ mở, đọc từ cấu hình) và chưa cho sửa. Sửa giờ là việc có thể làm sau.

Đồng thời, các module server STUB không có nút event riêng (twelvemountain, worldpeak, guildwar, burningcrusade…) được ghi lại để biết, nằm ngoài phạm vi.

## 3. Cách quản lý chung

### 3.1 Bảng đăng ký hoạt động (một nguồn sự thật)

`rpcfw/conf/ActivityRegistry.cfg.php` khai báo mỗi hoạt động bằng một mục gồm:

- `name`: tên tiếng Việt.
- `group`: nhóm 1/2/3/hiển thị.
- `client`:
  - file XML;
  - cách chọn dòng: `first` / `aci` / `last` / `type=N`;
  - tên thuộc tính start / end / gate;
  - định dạng ngày.
- `server`: nguồn thời gian mặc định (btstore khoá + trường / hằng số / conf / activitymgr).
- `rewards`: kiểu phần thưởng sửa được và nơi ghi; để trống nghĩa là chỉ sửa thời gian.
- `per_period`: module có tách dữ liệu theo kỳ hay không (cần cho chu kỳ lặp, xem mục 3.4).

Cả game lẫn trang quản trị đọc chung file này. Thêm một hoạt động là thêm một mục, cộng một dòng móc ở server (mục 3.3).

### 3.2 Lưu cấu hình trong DB, ghi qua code rpcfw (route 3)

- Tạo bảng `pirate20002.t_activity_cfg` với các cột:
  - `name` (khoá chính);
  - `cfg` (JSON);
  - `version`;
  - `update_time`;
  - `update_by`.
- Trong `cfg` có:
  - `enabled`;
  - `start`;
  - `end`;
  - `cycle` (`none` / `weekly` / `monthly`);
  - `duration`;
  - `until`;
  - `rewards`.
- Trang quản trị **không dùng PDO vào bảng game.** Nó boot rpcfw (giống `Rpcfw::vhtAdmin()`) rồi gọi `ActivityMgr::save()`, hàm này ghi qua CData. Mỗi lần lưu ghi đúng một dòng `admin_log`.
- Lý do chọn DB: chỉ DB còn lại sau khi build lại. File JSON dự tính trước đây được bỏ.

### 3.3 Server: mọi kiểm tra thời gian đi qua `ActivityMgr`

- Hàm chung `ActivityMgr::window($name, $defStart, $defEnd)`:
  - Không có cấu hình trong bảng: trả đúng mặc định cũ, hành vi không đổi.
  - Có cấu hình: tính kỳ hiện tại theo `cycle`. Bị tắt hoặc ngoài kỳ thì trả `null`.
- Mỗi module chỉ sửa **một chỗ**, là hàm kiểm tra giờ của nó. Ví dụ `RouletteLogic` đang so với `START_TIME`/`END_TIME` sẽ đổi thành `ActivityMgr::window('roulette', START_TIME, END_TIME)`.
- Hoạt động lấy giờ từ btstore được ghi đè **lúc đọc**, không sửa btstore. Vì vậy không phải reload php-fpm.
- Phần thưởng: `ActivityMgr::rewards($name, $default)`, với cùng nguyên tắc ghi đè lúc đọc.

### 3.4 Chu kỳ lặp và chốt kỳ

- `cycle` = `weekly` hoặc `monthly`: kỳ thứ k bắt đầu ở `start` + k tuần (hoặc k tháng, giữ ngày; tháng thiếu ngày thì lấy ngày cuối tháng), kéo dài `duration`, lặp tới `until`.
- `aid` = thời điểm bắt đầu kỳ. Các module có `per_period` (Wanted, Đại tác chiến, Thương nhân, Thẻ tuần, và module mới ở nhóm 3) tự tách dữ liệu theo kỳ.
- Module cũ chưa tách dữ liệu theo kỳ (ví dụ lượt quay dùng cả đời của rollprestige) chỉ được đổi **cửa sổ** thời gian. Trang quản trị sẽ ghi rõ "không reset lượt theo kỳ".
- Xếp hạng (Wanted, sau này thêm loại khác) được chốt **lười**, không cần cron:
  - Lần gọi đầu tiên sau khi kỳ kết thúc sẽ `INSERT` vào `t_activity_settle(name, aid)`, cột này có khoá duy nhất.
  - Request nào insert được thì gửi thư thưởng; nhờ khoá duy nhất, mỗi kỳ chỉ chốt một lần.
  - Trang quản trị có thêm nút "Chốt kỳ ngay".

### 3.5 Client: `xmls.txt` sinh động

- Thêm `rpcfw/lib/api/xmls.php`, chạy trong vht-logic. Script này:
  - Đọc `xmls.txt` gốc.
  - Với mỗi hoạt động có cấu hình, theo mục đăng ký, sửa start / end / gate ở đúng dòng và đúng định dạng của kỳ hiện tại (và kỳ kế tiếp).
  - Đặt gate ≥ ngày mở server. Việc này gỡ luôn các nút bị CHẶN trên server 2017.
  - Sửa XML phần thưởng nếu mục đăng ký có khai báo.
  - Giữ nguyên byte nén của mọi mục khác.
  - Lưu kết quả vào `/tmp`, đặt khoá theo tổng `version` và ngày.
- Ở vht-web chỉ sửa **một dòng nginx**: `location = /T9NuoYa/assets/xmls/xmls.txt` được chuyển `fastcgi_pass` tới script này. Script lỗi thì trả file gốc.
- Thương nhân: lịch được sinh cuốn chiếu (hôm qua đến +60 ngày), không còn lịch 371 ngày dựng sẵn.
- Người chơi đang online thấy lịch mới sau khi tải lại trang. Trang quản trị ghi rõ điều này.

### 3.6 Trang quản trị (theo quy ước của session admin)

- File mới, không đụng file của session khác:
  - `admin/api/activities.php`: GET danh mục kèm trạng thái; POST lưu / chốt kỳ.
  - `admin/lib/Activities.php`.
  - `admin/public/activities.js`.
- Trong file chung chỉ thêm móc: `app.js` thêm route `#/activities` và mục menu "Hoạt động" ở nhóm "Vận hành"; `index.html` thêm một thẻ script. Sẽ báo session admin trước khi sửa và đổi `?v=` sau họ.
- **Danh sách:** lọc theo nhóm. Mỗi dòng có:
  - tên;
  - trạng thái (Đang mở / Đóng / Hết hạn / Bị chặn / Thiếu module);
  - kỳ hiện tại và kỳ kế tiếp;
  - nút bật/tắt.
  Mục 2c chỉ hiện để xem.
- **Form sửa:**
  - thời gian, chu kỳ, thời lượng, ngày dừng;
  - bảng thưởng sinh theo `rewards` trong mục đăng ký, chọn vật phẩm bằng Catalog có sẵn, kiểm tra id tồn tại;
  - nút "Khôi phục mặc định".
- Kiểm thử trong `admin/tests/php|http`.

## 4. Thứ tự làm

| Đợt | Nội dung | Kết quả |
|---|---|---|
| **B1: nền tảng + nhóm 1** | Bảng đăng ký, `t_activity_cfg`, `ActivityMgr` (window/rewards/save/settle), `xmls.php` + một dòng nginx, trang quản trị (danh sách, bật/tắt, lịch, chu kỳ). Nhóm 1 (#1–7): thời gian + thưởng của Thẻ tuần, Đại tác chiến, Wanted, Thương nhân, Phúc lợi Lễ tết; sửa lỗi HĐ Thương thành (#7). | Quản lý được 7 hoạt động. Mọi hoạt động khác đã hiện trong danh mục ở chế độ chỉ xem. |
| **B2: nhóm 2** (module đã chạy, chỉ cần móc) | Pachinko, Lucky pointer, Quỹ hải tặc, Lễ bao nạp lần 2, Phản hồi nạp thẻ, Vui vẻ Online, Quà online, Tích lũy tiêu phí, Kế hoạch trưởng thành, Lĩnh vàng, Đấu trường nhân đôi, Boss thế giới, Quà toàn server (payback). Sau khi các session đó xong: Vòng quay Danh vọng, Vòng quay K.nghiệm, Đào vàng, Điểm danh. | Bật, tắt, đặt lịch, chu kỳ; thưởng nếu nằm ở btstore hoặc class. Hồi sinh được các event đã HẾT. |
| **B3: nhóm 3** (thiếu module server) | Mỗi hoạt động là một việc riêng, giống Phần A: viết module rồi đưa vào bảng đăng ký. Đề nghị theo giá trị: Thế giới tầm bảo (turntable) → bộ exactivity (4 nút #25–28 dùng chung một module) → Cào trúng thưởng (2 loại) → Thu thập lời chúc → Thu thập / Vui đoán thẻ bài → Lì xì → Blackjack → Thương thành ưu đãi → Đấu giá ngầm → Quay về VHT. | Từng event được hồi sinh, mỗi cái một đợt. |

## 5. Lỗi phát hiện khi kiểm kê (chưa sửa, đưa vào các đợt trên)

- HĐ Thương thành: client hiện nút, nhưng server từ chối vì gate ngày mở server trong FESTIVALMALL (B1).
- Phản hồi nạp thẻ: client luôn hiện nút, nhưng server game20002 đã hết hạn từ 2017 (B2).
- Boss thế giới hết hạn từ 25/09/2024 (B2).
- `cardguess_activity.xml` ghi ngày 13 chữ số, bị đọc sai (B3).
- `oldPlayerReturn` không bao giờ hiện, do client đọc thiếu `@`; cần vá SWF (B3).
- Tooltip "红包活动" và "黑杰克" chưa dịch (B3).

## 6. Kiểm thử

- CLI:
  - `window()` với các chu kỳ: biên kỳ, cuối tháng 29/30/31, mốc 04:00.
  - `xmls.php` cho mọi mục đăng ký: zip hợp lệ, đúng dòng, đúng thuộc tính, đúng định dạng.
  - Chốt kỳ không bị chạy hai lần.
- Trình duyệt (tportal1, uid 25601), với mỗi hoạt động đưa vào quản lý:
  - tắt → nút biến mất và server từ chối;
  - đặt lịch mới → nút hiện đúng giờ;
  - đổi thưởng → cửa sổ và vật phẩm nhận được khớp.

## 7. Xin duyệt

1. Cơ chế chung: bảng đăng ký, cấu hình trong DB ghi qua rpcfw, móc `ActivityMgr` ở từng module, `xmls.txt` sinh động.
2. Sửa một dòng nginx của vht-web. Có cho `nginx -s reload` ngay không, hay chờ lần build lại?
3. Thứ tự B1 → B2 → B3, trong đó mỗi event của nhóm 3 là một việc riêng.
