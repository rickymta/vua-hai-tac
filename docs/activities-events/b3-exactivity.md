# exactivity: 4 hoạt động trong `chrismasWelfare.xml`

| type | Hoạt động | SWF | Tên ActivityMgr | Mốc mặc định |
|---|---|---|---|---|
| 1, 2 | Hoạt động ngày lễ (Quà Noel, Chúc Noel) | Christmas2013Module.swf | `exactivity_xmas` | 20231021100000 – 20991229235959 |
| 3 | Pháo hoa vui vẻ | ModuleHorseFire.swf | `exactivity_fireworks` | 20230108100000 – 20990115235959 |
| 4 | Năm mới đại cát (hộp ngẫu nhiên) | RondomBoxModule.swf | `exactivity_randombox` | 20230701100000 – 20990707235959 |
| 5 | Quà sinh nhật (đơn quà) | ValentinesDay2014Module.swf | `exactivity_gift` | 20230801100000 – 20990807235959 |

## Giao thức

- `exactivity.exchangeInfo(type)` trả về int, là số lần còn lại hôm nay: frequency − số lần đã dùng. Type 2 là số lần chúc phúc còn được thưởng (200/ngày). Type 3 là số pháo hoa còn đổi được (999/ngày). Ngoài giờ trả về 0.
- `exactivity.exchange(type, id, arg)`:
  - type 1, id 1|2: tiêu 1 Tất Noel 120026 hoặc 1 Xe Noel 120027, nhận 1 món từ pool `sock` / `sleigh`. Trả về `{baginfo, reward:[{item_template_id,item_num}]}`, hoặc `'full'` / `'err'`.
  - type 3, id 1..3, arg = số lượng: đổi pháo hoa 60136/60137/60138 bằng phiếu 2500001 (mỗi loại cần 10/15/20 phiếu). Thiếu phiếu thì bù vàng theo đúng công thức FireworksMediator: phiếu lẻ còn thiếu tính 1 vàng/phiếu, mỗi pháo hoa thiếu hẳn tính 10/15/20 vàng. Trả về `{baginfo}` hoặc `'err'`.
  - type 4, id 1..3, arg `[1,count,1]`: mở count rương gỗ/bạc/vàng bằng chìa 2500002/3/4. Thiếu chìa thì bù vàng: giá chìa cấp k = 5 × tích(exchangeItem[0..k−1]). Trả về `{baginfo, reward}`. arg `[2,count,1]` với id 2|3 là ghép chìa bạc/vàng từ 2 chìa cấp dưới. Trả về `{baginfo}`.
  - type 5, id 1, arg = số lượng: mỗi lần tiêu 1 đơn quà 120028, thiếu thì bù 20 vàng/đơn. Nhận 1 món từ pool `gift`.
- `exactivity.exHistory(2)` trả về 50 lời chúc gần nhất, cũ trước: `[{userinfo:{uid,uname}, msg, time, iteminfo}]`.
- Đẩy về client `sc.exactivity.blessing {baginfo, iteminfo}`: khi gửi loa (`chat.sendBroadCast`) thành công trong thời gian HĐ và còn lượt trong ngày.
- Rơi khi thắng trận PB thường (CopyLogic::dropItems), theo `ExActivityConf::$COPY_DROP`, tính bằng phần vạn:
  - Tất Noel 30%, Xe Noel 8%;
  - phiếu pháo hoa 50% (1–3 cái);
  - chìa gỗ 30% (1–2 cái);
  - đơn quà 30%.

## File

- Mới:
  - `module/exactivity/`: IExActivity, ExActivity, ExActivityLogic, ExActivityDao, EnExActivity;
  - `conf/ExActivity.cfg.php`, gồm tham số của từng type, các pool thưởng và tỉ lệ rơi;
  - `docs/activities-events/exactivity_test.php` (thử bằng CLI).
- Sửa. File giữ CRLF, bản gốc ở `_backups/exactivity-20261207/`:
  - `module/chat/Chat.class.php`;
  - `module/copy/CopyLogic.class.php`;
  - `def/Classes.def.php`: sửa cả bản repo lẫn container;
  - btstore `ITEMS`: thêm 2500001..2500004, type 12.
- Client, trong `xmls.txt`:
  - `itemconfig.xml`: disTime của 2500001..4 đổi thành 20991231235959. Trước đây là 2018, nên client coi là hết hạn và ẩn khỏi túi.
  - `chrismasWelfare.xml`: sửa mô tả và timeinfo của type 1/2.
  - md5 mới là `5aa2171f5d0e0f55e7e10588f9b7c38f`.

## Bảng

`t_exactivity`, khoá (uid, type), lưu aid, day_time, day_num, total_num. `t_exactivity_blessing`, khoá (uid, time), lưu aid, uname, msg, va_items. Cả hai đã có trong `schema.sql` và đã tạo trong pirate20002.

## Phần thưởng

- Pool mặc định nằm trong `ExActivityConf::$POOLS`. Pool box1..3 và gift lấy theo `dropitems` của XML; sock, sleigh và blessing là tôi tự chọn.
- Ghi đè bằng khoá `rewards` của hoạt động trong ActivityMgr, dạng `{tên pool: {item_id: trọng số}}`.
- Tỉ lệ rơi ghi đè bằng khoá `copy_drop`.
- Thời gian đọc qua `ActivityMgr::window(tên, START, END)`.

## XML client mà trình quản lý cần sửa

- File: `chrismasWelfare.xml` trong `xmls.txt`. Chọn dòng `<chrismasWelfare type="N">`: N = 1 và 2 cho xmas (sửa cả hai dòng), 3, 4, 5 cho ba hoạt động còn lại.
- Thuộc tính và định dạng:
  - `opentime` / `endtime`: dạng `YmdHis`, giờ máy chủ.
  - `showtime`: gate, cũng dạng `YmdHis`. Nút chỉ hiện khi ngày mở server ≤ showtime.
  - `timeinfo`: chữ tự do để hiển thị.
- Các thuộc tính `item`, `costGold`, `exchangeItem`, `exchangeGetItem`, `frequency` phải khớp với `ExActivityConf::$TYPES`.
- Nếu kéo dài hạn của vé/chìa thì sửa thêm `disTime` của 2500001..4 trong `itemconfig.xml`.

## Đã thử / còn lại

- Đã thử bằng CLI trên uid 25601 (offline) cả 5 loại. Vàng bù khớp công thức client: đơn quà 20, ghép chìa bạc 10, pháo hoa hào hoa 20. Lịch sử chúc phúc và số lượt còn lại (200 → 199, 999 → 996) đều đúng.
- Đã thử trong trình duyệt bằng tportal2 (uid 25602, cấp 51), cả 4 cửa sổ đều mở và chữ đã là tiếng Việt:
  - **Năm mới đại cát** (nút ảnh "马年大吉"): mở rương gỗ bù 5 vàng, nhận "Trái Kinh nghiệm nhỏ*1"; ghép chìa bạc bù 10 vàng, báo "Ghép thành công".
  - **Pháo hoa vui vẻ**: đổi 1 pháo hoa thường bù 10 vàng; số lượt 999 → 998, sang ngày mới về lại 999.
  - **Hoạt Động Ngày Lễ** (nút "Năm mới phát tài", cửa sổ đã đổi sang ảnh Tết): tab Chúc Noel, gửi loa 50 vàng, nhận "Pha lê chất lượng thấp *1". Lời chúc hiện trong "Lịch sử", t_exactivity type 2 day_num = 1. Tab Quà Noel: túi không có Tất/Xe Noel thì client tự báo thiếu và không gửi yêu cầu. Đổi thật đã thử bằng CLI.
  - **Quà sinh nhật** (cửa sổ "Quà Thất Tịch"): mở 1 quà, không có đơn quà nên bù 20 vàng (DB trừ đúng 20), có thông báo nhận quà.
- Lúc thử, túi tportal2 đầy (300/300), nên exchange trả `'full'` và client báo "Ba lô đã đầy" (đúng). Tôi đã chuyển ô 281–300 sang kho bằng `bag.swapBagDepot` (asyncExecuteRequest): 9 món sang kho.
- Không có RPC `console.*` (không khai báo trong Classes.def). Gọi `console.addItem` bằng asyncExecuteRequest làm lcserver đóng kết nối người chơi, rồi giữ phiên "ma" khoảng vài phút (userLogin báo "exceed max retry count"). Đừng dùng cách này.
- **Cửa sổ Pháo hoa**: nhãn tiếng Việt dài nên đè lên số. Đã vá `ruffle/module-patches/ModuleHorseFire/fire/view/mc/FireworksUI.as`: ô số đặt ngay sau nhãn dài nhất. Build bằng `build_module_with_main.sh`, kết quả `ruffle/patched/modules/ModuleHorseFire.swf`, md5 `0d4195b6b0b9273477cc2513bc2581a5`, đã chép vào vht-web và vht-logic. Bản cũ (7d8ff6f9…) để ở `_backups/exactivity-20261207/`.
- Còn lại: ảnh nút trên giao diện chính vẫn có chữ Trung "马年大吉" (ảnh `RandomBoxTopBtn` trong UIAsset.swf; tooltip đã là "Năm mới đại cát"). Nút Giáng sinh trên ảnh ghi "Năm mới phát tài", không khớp tên HĐ nhưng là tiếng Việt.
- Pháo hoa khi dùng rơi theo btstore DROPITEM 770016..18. Danh sách này khác danh sách hiển thị trong FireworksDropWin.
- Chưa có rơi ở PB tổ đội.
