# B3: thẻ bài / lời chúc (gatherweal, cardactivity, cardguess)

Viết ngày 2026-12-08. Cả 3 cửa sổ chạy được trong game. Đã thử bằng CLI có giả giờ và thử trong game bằng tportal1 (uid 25601).

Giờ server là `Asia/Shanghai`. TimeManager của client quy về UTC+8, nên chuỗi `YmdHis` trong XML trùng với giờ của server. `ActivityMgr::window(name, START, END)` lấy lịch từ trang quản trị nếu có, không thì lấy START/END mặc định trong conf. `conf/ActivityRegistry.cfg.php` **không** sửa trong việc này.

Nhóm này không cần reload php-fpm vì không đổi btstore. Whitelist method trong `conf/Framework.cfg.php` đã có sẵn từ trước: `gatherweal.exchange`, `cardguess.*`, `festival.*`.

## Tệp

| Loại | Đường dẫn (trong `source/home/pirate/rpcfw/`, giống container `/home/pirate/rpcfw/`) |
|---|---|
| mới | `conf/GatherWeal.cfg.php`, `module/gatherweal/{IGatherWeal,GatherWeal,GatherWealLogic}.class.php` |
| mới | `conf/CardActivity.cfg.php`, `module/festival/FestivalCardLogic.class.php` |
| mới | `conf/CardGuess.cfg.php`, `module/cardguess/{ICardGuess,CardGuess,CardGuessDao,CardGuessLogic}.class.php` |
| sửa (CRLF) | `module/festival/Festival.class.php`, `IFestival.class.php`: `getAreadyBuyInfo/buyCard/sellCards` chuyển sang FestivalCardLogic. Hook `EnActivityMgr::on` ở EnFestival giữ nguyên. |
| sửa (CRLF) | `module/copy/CopyLogic.class.php::dropItems`: thêm móc rơi thẻ, có guard `isset(ClassDef::$ARR_CLASS['festivalcardlogic'])`. Ngay sau đó là móc `EnExActivity::copyDrop` của session exactivity, **đừng xoá móc đó**. |
| sửa (CRLF) | `def/Classes.def.php`: thêm khối `// b3-cards` (11 khoá) trước `);` cuối. Bản trong source/ và bản trong container được chèn riêng vì hai bản khác nhau. |
| DB | `docs/activities-events/b3-cards.sql` → pirate20002 (đã tạo) |
| client | `xmls.txt` (3 XML, xem dưới), `ruffle/patched/modules/GatherWordActivity.swf` (vá) |

Bản gốc nằm ở `_backups/b3-cards/`, gồm Classes.def (`.repo`/`.container`), CopyLogic, Festival, IFestival và `xmls.txt.before`.

## 1. Thu thập lời chúc (`gatherweal`)

Client là `GatherWordActivity.swf`. XML: `collection_words.xml` (lịch, cấp, tab), `collection_rewards.xml` (bảng đổi), `collection.xml`.

- `gatherweal.exchange(id, all=0)` trả về `{ret:'ok', num:<số lần đã đổi>, baginfo:<cập nhật túi>}` hoặc `{ret:'fail', num:0, baginfo:[]}`.
  - Server kiểm tra cửa sổ, cấp (`LEVEL` 1) và đủ chữ, rồi trừ chữ bằng `deleteItembyTemplateID` và cộng quà bằng `addItemByTemplateID`.
  - `all=1` đổi hết số bộ đang có, tối đa `MAX_BATCH` = 999.
- Không có bảng DB.
- Lịch mặc định: `20230207100000` → `20990214235959`.
- Bảng đổi nằm ở `GatherWealConf::$REWARDS`, dạng `id => [need => [tpl => n], reward => [tpl => n]]`, chép từ collection_rewards.xml.
  - Chữ cần: 129201–129216. Quà: 50065–50070.
  - Trang quản trị ghi đè qua `ActivityMgr::rewards('gatherweal', …)`.
  - **Đổi bảng này thì phải đổi cả collection_rewards.xml**, vì client tự vẽ danh sách và tự kiểm tra đủ chữ.
- **SWF:**
  - Bản 2022 cần các skin `gatherWordWin1/gatherTab/gatherHot`, mà các skin này không có trong moduleUi (lỗi Ruffle #1065).
  - Vì vậy đổi sang bản 2020 (`GatherWordActivity.swf.20200628`), đọc `@Reward_id`. Bản này chỉ cần vá `GatherWodrProxy.as`: từ `if(param1.error = "ok")` (phép gán) thành `param1.data.ret == "ok"`, thêm nhánh else hiện POP đỏ `GatherWordTxt.7`.
  - Nguồn vá: `ruffle/module-patches/GatherWordActivity/`. Build bằng `ruffle/build_module_with_main.sh`.
  - md5 **40e384ca1f9c52a813079b09af46c5bc**, đã có trong vht-web và vht-logic. md5 cũ trong container là 342dc423….
- **Còn mở:** server không có nguồn nào rơi ra chữ 129201–129216, ví dụ quái, quà hay shop. Hiện chỉ có chữ khi được cho bằng tay. Cần chọn một nguồn: thêm vào bảng rơi PB, quà online/đăng nhập, hoặc shop.

## 2. Thu thập thẻ bài (`festival.*`)

Client là `CardActivityModule.swf`. XML: `card_activity.xml` (lịch, `openLevel` 50, danh sách bộ) và `card_set.xml` (`id, name, max, cardId a|b|…, cardCost x|y|…, prizeId, card_prize`).

- `festival.getAreadyBuyInfo()` trả về `{set_id: {buy_times, time}}` của kỳ hiện tại.
- `festival.buyCard(tpl)`:
  - Cần cấp ≥ 50, thẻ thuộc một bộ đang mở, và `buy_times < max` của bộ trong kỳ.
  - Trừ vàng (giá ở `cardCost`), thêm thẻ, trả về grid túi. Lỗi thì trả `'err'`.
- `festival.sellCards(setId)`: cần đủ 1 thẻ mỗi loại trong bộ. Server xoá các thẻ, gọi `RewardUtil::rewardById(uid, prize)` (gói REWARD_ONLINE_LIB 901–912) và trả về phần thưởng cùng grid.
- **Nguồn thẻ:**
  - Thắng quái PB thường có `DROP_RATE` = 2000/10000 (20%) cơ hội rơi 1 thẻ ngẫu nhiên trong các bộ đang mở, khi cửa sổ mở và cấp ≥ 50.
  - Móc nằm ở `CopyLogic::dropItems` → `FestivalCardLogic::copyDrop()`, có bọc try/catch.
  - Ngoài ra người chơi bổ sung thẻ bằng vàng.
- Bảng `t_card_activity(uid, set_id, aid, buy_times, buy_time)`. `aid` = giờ bắt đầu cửa sổ. Sang cửa sổ mới thì số lần bổ sung về 0.
  - Với lịch mặc định `20230821100000` → `20990822220000`, giới hạn `max` gần như là **suốt đời**. Muốn reset theo đợt thì đặt lịch theo đợt trên trang quản trị.
- Bảng bộ nằm ở `CardActivityConf::$SETS`, chép từ card_set.xml, và `$ACTIVE_SETS` (1..12). Trang quản trị ghi đè qua `ActivityMgr::rewards('cardactivity', …)`. Phần thưởng thật là gói 901–912 trong REWARD_ONLINE_LIB (btstore).
- Đã thử:
  - CLI: giá đúng; lần bổ sung thứ 5 của bộ Noel bị chặn; thiếu thẻ thì không đổi được; đổi bộ 1 → gói 908.
  - Trong game: mua 2 thẻ bộ Thủy Đội (Smoker 50, Jonathan 30 vàng), đổi bộ 5 → `festival.sellCards err:ok`, bộ về 0/3.
  - Có 258 lượt copy.attack err:ok, trong đó 37 lần rơi thẻ.

## 3. Vui đoán thẻ bài (`cardguess.*`)

Client là `ModuleCardLucky.swf`. XML: `cardguess_activity.xml`, `cardguess_series.xml` (2 bộ, 10 thẻ, `prizeid_1..5` = 101..105), `cardguess_reward.xml`.

- **Kỳ:**
  - Mỗi ngày một kỳ: cược `OPEN` 10:00 → `DRAW` 22:00, ngừng cược trước khi mở `BET_END_MIN` = 10 phút (tức 21:50).
  - `aid` = timestamp 10:00 của ngày.
  - Bộ bài luân phiên theo ngày `$SERIES` [1,2], tính từ 2000-01-01, khớp với `seriesId` trong XML.
- **Cược:**
  - Tối đa `ASSEM_NUM` = 3 tổ hợp, mỗi tổ hợp 3 thẻ khác nhau trong 1..10, có thứ tự.
  - Mỗi tổ hợp tối đa `MAX_PER_ASSEM` = 50 lượt. Lượt đầu mỗi kỳ miễn phí (`FREE` 1), sau đó `BET_GOLD` = 20 vàng/lượt.
  - Tổ hợp đã đặt thì không đổi được thẻ.
- **Mở thưởng:**
  - Lười: kỳ chỉ được mở khi có request đầu tiên sau 22:00 (`ensureDrawn`). Server rút 3 thẻ, ghi `t_cardguess_draw` bằng `insertIgnore`, nên chỉ một request thắng nhờ khoá chính. Sau đó server đẩy `cardguess.sendPrizeOver` cho người đã cược.
  - Hạng: 0 = đúng cả thứ tự, 1 = đủ 3 thẻ, 2 = 2 thẻ, 3 = 1 thẻ, 4 = không trúng.
  - `winusers` là tối đa 3 người hạng ≤ 3, tốt nhất trước.
- **Nhận thưởng:** tự động khi người chơi gọi module lần sau (`getInitInfo/getWinCards/...` → `claim`).
  - Server đặt `rewarded=1` trước rồi mới cộng, nên không bao giờ nhận hai lần.
  - Tiền tệ cộng thẳng vào UserObj rồi đẩy `re.user.updateUser`. `item` gửi qua thư.
  - Mỗi tổ hợp nhận `thưởng hạng × số lượt`.
  - **belly và kinh nghiệm nhân thêm cấp nhân vật chính**, vì client (`CardPrizeItem`) hiển thị `level × reward_belly`. Vàng và uy vọng giữ nguyên.
- Bảng thưởng nằm ở `CardGuessConf::$REWARDS` (hạng 0..4), trang quản trị ghi đè qua `ActivityMgr::rewards('cardguess', …)`. Mặc định, theo mỗi lượt:

  | Hạng | Thưởng |
  |---|---|
  | 0 | 1000 vàng, 1.000.000 belly/cấp, 200 uy vọng |
  | 1 | 100 vàng, 300.000 belly/cấp, 50 uy vọng |
  | 2 | 100.000 belly/cấp, 20 uy vọng |
  | 3 | 50.000 belly/cấp |
  | 4 | 20.000 belly/cấp |

  Bảng này trùng với cardguess_reward.xml 101..105. Đổi bảng thì sửa cả XML.
- **RPC:**
  - `getInitInfo()` trả về `{serieid, freecount, betinfo:[[assem,"a,b,c",times]], lastrewardkey:"a,b,c", winusers:[{uid,name,rank}]}`, hoặc `'err'` khi đóng. Trước 10:00, kỳ đang hiện là kỳ hôm qua.
  - `bet(assem, cards[], num, isBet)` trả về `'ok'` hoặc `false`.
  - `getWinCards()` trả về `{cardkey, rank:{assem:rank}}`.
  - `getWinUsers()` trả về `[{uid,name,rank}]`.
  - `sendPrizeOver` chỉ là tin đẩy.
- Bảng `t_cardguess_bet(uid, aid, free_used, va_bets, rewarded, update_time)` và `t_cardguess_draw(aid, cardkey, draw_time, va_winusers)`.
- Lịch mặc định `20261201100000` → `20281231220000`.
- **Định dạng dòng XML client:** một dòng `cardguess_activity` duy nhất, các thuộc tính:
  - `startTime`, `endTime`
  - `openNeedTime` = ngày đầu lúc 04:00
  - `betTime="Ymd100000|Ymd220000,…"`: một cặp cho mỗi ngày
  - `seriesId="2|1|…"`: một số cho mỗi ngày, cùng thứ tự với betTime
  - `betEndTime="10"` (phút), `betGold="20"`

  Bản cũ có ngày 13 chữ số và betTime năm 2014, nên đã sinh lại bằng `CardGuessLogic::clientXml(from, to)` (762 kỳ, 20261201 → 20281231).
  - **Danh sách hết vào 2028-12-31.** Trước ngày đó phải sinh lại XML.
  - Nếu sau này đưa vào ActivityRegistry, `gen` nên gọi `CardGuessLogic::clientXml($start, $end)` để betTime và seriesId luôn khớp với cửa sổ.
- Đã thử:
  - CLI giả giờ:
    - Lượt miễn phí, rồi 20 vàng/lượt.
    - Bị chặn đúng khi: sai thẻ, trùng thẻ, tổ hợp 4, quá 50 lượt, sau 21:50, đổi thẻ của tổ hợp đã đặt.
    - Mở kỳ 07/12 lúc 22:00:05 ra 6,5,10.
    - Nhận thưởng: tổ hợp 4,5,6 hạng 2 ×1 lượt + 2 tổ hợp hạng 4 ×3 lượt = 220.000 belly/cấp × cấp 70 = +15.400.000 belly, +20 uy vọng. Không nhận lần hai.
  - Trong game: cửa sổ mở với bộ Mỹ Nữ, đếm ngược tới 10:00, 3 tổ hợp đã đặt, danh sách người trúng. `cardguess.getInitInfo err:ok`.

## xmls.txt

Sửa bằng `docs/activities-events/xmls_replace.py`, sau khi so md5 ở 3 nơi ngay trước khi ghi.

- Gốc: 5aa2171f…
- **Mới: 0dd606544beb01b189fcec5067989fb7** (repo, vht-web, vht-logic).

Ba file đã thay:
- `cardguess_activity.xml`: sinh lại như trên.
- `cardguess_reward.xml`: điền thưởng 101..105.
- `collection_words.xml`: thêm `Reward_tab/hot/Reward_1/descTitle/descBody/descFooter/timeInfo`. SWF 2020 không cần các thuộc tính này, nhưng chúng vô hại.

## Công cụ thử

`/tmp/b3cli.php` trong vht-logic (chạy bằng `su pirate`), cú pháp `php b3cli.php <uid> <YmdHis|now> <cmd>`. Các lệnh:
- `state`, `gw` (gatherweal)
- `cbuy`, `cinfo`, `csell` (thẻ bài)
- `ginit`, `gbet`, `gwin`, `gusers` (đoán thẻ)
- `give`, `bag`

Script từ chối chạy khi tài khoản đang online. Nó giả giờ bằng cách đổi `requestTime` của RPCFramework qua reflection.
