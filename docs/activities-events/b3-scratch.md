# Cào trúng thưởng: `scratchcard` và `lottery` (2026-12-07)

Trước đây client có nút và whitelist (`conf/Framework.cfg.php`) có tên, nhưng máy chủ thiếu cả hai module.
`def/Classes.def.php` có sẵn 4 dòng `lottery*` trỏ tới file chưa tồn tại. Giờ đã có các file đó.

## Files (đường dẫn tính từ `source/home/pirate/rpcfw/`; repo và vht-logic giống nhau)
- `module/scratchcard/`: `IScratchCard`, `ScratchCard`, `ScratchCardDao`, `ScratchCardLogic`
- `module/lottery/`: `ILottery`, `Lottery`, `LotteryDao`, `LotteryLogic`
- `conf/ScratchCard.cfg.php`, `conf/Lottery.cfg.php`, cả hai sinh bằng `docs/activities-events/gen_scratch.py <xmls.txt> <conf>`
- `module/exchangeshop/ExchangeShop.class.php` (CRLF): loại `'scratchcardshop'` được chuyển sang `LotteryLogic::shopInfo/shopExchange`
- `def/Classes.def.php`: thêm `iscratchcard`, `scratchcard`, `scratchcarddao`, `scratchcardlogic`, `scratchcardconf`, `lotteryconf`, chèn riêng vào bản repo và bản container
- Bản gốc nằm ở `_backups/scratch-20261207/`
- Bảng `t_scratchcard` và `t_lottery` có trong `schema.sql`, đã tạo trong `pirate20002`
- Thử bằng CLI: `docs/activities-events/scratch_cli.php` (chép vào `/tmp`, tự từ chối nếu người chơi đang online)

## Thời gian
- `ActivityMgr::window('scratchcard', '20190213100000', '20990227200000')`
- `ActivityMgr::window('lottery', '20200430100000', '20990506235959')`

Phần thưởng và giá lấy từ XML client (conf sinh tự động), **không** lấy từ `ActivityMgr::rewards`.

## H.tặc cào trúng thưởng (`scratchcard`, ScratchCardModule.swf)
- `getInfo()` trả `{refreash_times: số ô còn được cào hôm nay, va_rewardlist: [3 nhóm][5 ô]{rewardId, status}}`
- `roll(kt, ct)`: `kt` là nhóm 0–2, `ct` = 1 (cào 1 ô) hoặc 2 (cào hết). Trả `{baginfo, num, refresh: {va_rewardlist} | []}`.
- Mỗi ô `i` của nhóm `g` lấy một mục `Scratch_reward` có `type = reward[g][i]`, theo trọng số `refresh_weight`.
  Khi cào, ô được chọn theo `drop_weight`.
- Lần cào thứ k của nhóm tốn `item_num[g][k]` thẻ (vật phẩm `item_id` 120043). Thiếu thẻ thì mỗi thẻ đổi bằng `costGold` vàng.
- Mỗi ngày (mốc 04:00) được cào tối đa `ScratchMaxCard` ô. Bảng làm mới vào các giờ `refresh_time`, và một nhóm làm mới ngay khi đã cào hết.
- Cấp tối thiểu: `levelLimit` (50).

## Cào trúng thưởng (`lottery`, Sweepstakes.swf)
- `getInfo` / `reset` trả `{activityId, freeTime, goldTime, pointNum, gameType, gameInfo}`
  - Cách 1: 4 hàng `{num1, num2, num3}`. Chưa cào thì -1 hoặc `[]`. Thắng khi `num1 > num2`.
  - Cách 2: `{lucky: [a, b], card: 6 × {num1, num2}}`. Thắng khi `num1` trùng `a` hoặc `b`.
- `doLotteryOnce(group, index)` trả thông tin chung và thêm `bagInfo` khi trúng. Thưởng phát khi hàng/thẻ đã cào hết.
- `doLotteryAll()` trả `{cur, pMc, bagInfo}`. Nút này bị ẩn ở client.
- `doLotteryTimes(num)` (1–100) trả `{freeTime, goldTime, pointNum, items: {id: số}, bagInfo}`.
  Đã kiểm `amf_encode`: `items` có phần tử thì thành object AMF3 (`0x0a`), nên `items.length` là undefined
  và client mở cửa sổ kết quả. `items` rỗng thì thành mảng dài 0, client báo "không trúng". Đúng ý client.
- `reset()`: dùng lượt miễn phí (`free_card`/ngày) trước, sau đó trả `card_cost` vàng (tối đa `max_card` lượt/ngày).
- Mỗi vàng tiêu được `gold_point` điểm phúc lợi. Điểm gắn với kỳ hoạt động.
- Ô thưởng rút theo trọng số trong `prize`. Rút trúng vật phẩm 0 nghĩa là trượt: ô hiện một món rút từ `item_show`, và các số được sinh sao cho thua.
- Vật phẩm không có trong btstore `ITEMS` bị bỏ khỏi danh sách, ví dụ 1100823 Mảnh Cerberus.
- Cửa hàng: `exchangeshop.exchangShopInfo('scratchcardshop')` trả `{resource, exiteminfo}`. `exchangeshop.exItem('scratchcardshop', id, num)` trả lưới túi, hoặc một chuỗi lỗi.
- Cấp tối thiểu 70.

## XML client cần sửa khi đổi lịch (trang quản trị)
| HĐ | File trong xmls.txt | Chọn dòng | Thuộc tính |
|---|---|---|---|
| scratchcard | `Scratch.xml`, phần tử `<Scratch>` | dòng đầu tiên có `opentime < now < endtime`; không có dòng nào thì lấy dòng 0 | `opentime`, `endtime` (`YYYYMMDDhhmmss`), `levelLimit`; `endtime` cũng là mốc khoá nút cào |
| lottery | `guaguale.xml`, phần tử `<guaguale>` | như trên, và cần `openDateTime` của server <= `showtime` | `opentime`, `endtime`, `showtime` (`YYYYMMDDhhmmss`), `levelLimit` |

Sửa XML thì phải chạy lại `gen_scratch.py` để conf khớp với XML. Chưa sửa xmls.txt.

## Đã thử
- CLI trên 25601 (offline):
  - Cào đúng số vàng: 10×2, 11×2, (12+13+14)×2, 110×2, 100×2.
  - Nhóm được làm mới sau khi cào hết.
  - Lottery: cả hai cách chơi đều thắng/thua đúng luật; `reset` dùng 3 lượt miễn phí rồi trừ 80 vàng và cộng 80 điểm.
  - Cửa hàng: đổi 2 món id 12 thì trừ 40 điểm; điểm không đủ thì trả `point`.
- Trong game:
  - Trình duyệt đang đăng nhập sẵn tportal2 (uid 25602, cấp 51). Cửa sổ "H.tặc cào trúng thưởng" mở được.
  - Bấm "1 lần" thì hiện hộp xác nhận 20 vàng; đồng ý xong ô được đánh dấu và còn 499 lần.
- **Trong game, Cào trúng thưởng** (2026-12-09, tportal2 uid 25602, đã nâng lên cấp 70 bằng `vhtadmin.setLevel` lúc offline):
  - Cửa sổ mở ra ở cách 2: số trúng 48/38, 6 thẻ, 3 lượt miễn phí, 10000 lượt vàng, 0 điểm.
  - Cào số rồi cào ô thưởng của thẻ 1: ra số 04, không trúng, ô thưởng lật ra vật phẩm.
  - "Cào lượng lớn" 10 lần: client báo 560 vàng / 560 điểm; cửa sổ "Bạn nhận được" hiện danh sách vật phẩm;
    sau đó còn 0 lượt miễn phí, 9993 lượt vàng, 560 điểm.
  - Cửa hàng "Trung tâm đổi" hiện 560 điểm. Đổi 1 "15 Tinh hoa B.thạch" thì điểm còn 450.
  - rpc.log: mọi lệnh `lottery.*` và `exchangeshop.*` đều `err:ok`. Đã thoát game, server báo offline.
  - Chưa bấm "Đổi thẻ" trong game; CLI đã thử phần này.
