# Hải Hồn (seasoul): hiện trạng và kế hoạch (2026-12-10)

Cẩm nang hải tặc ghi "Lv.102 sẽ mở Hệ thống Hải Hồn". Tài liệu này chuẩn bị cho việc hoàn thiện tính năng.
**Chưa sửa code server ở bước này.**

## Kết luận nhanh
Khác với Huyết chiến (`docs/blood-battle/`), Hải Hồn **không phải stub**:
- Server có đủ 5 lệnh.
- Bảng DB, btstore và xml client đều có.
- Công tắc trỏ vào nhiệm vụ có thật.
- `t_seasoul` đã có 23 dòng.

Tính năng đang chạy được, nhưng còn **lỗi logic** (mục 5) và **thiếu phần cộng thuộc tính vào trận ở server** (mục 6).

## 1. Công tắc
| | |
|---|---|
| Client | `OpenSwitchEnum.step56`. Hiện nút `seaSoulBtn` (`SpecialButtonModule.as:329`, `SpecialButtonMediator.as:1600, 3211`) với tooltip `seaSoul.42` "Hải Hồn". `GuideConst.as:745`. `GroupData.as:811` cộng thuộc tính Hải Hồn vào chỉ số tướng phía client. |
| Server | `SwitchDef::SEA_SOUL = 56` (`def/Switch.def.php:75`). Hàm khởi tạo của `SeaSoul` ném `'fake'` nếu công tắc chưa mở. |
| btstore `SWITCH` | Công tắc 56 thuộc nhiệm vụ **54005 "Ma nhân Oars!"**, trạng thái 4 (xong). |
| `TASKS` | 54005 có thật: nhiệm vụ chính, tiền đề 54004, sau đó là 55001. Đầu chuỗi 54001 cần cấp [102,999], nên mốc thật là **Lv.102**, khớp với `PALACE_BIG[1].level = 102`. |

Không cần đổi công tắc.

## 2. Server `rpcfw/module/seasoul/`
- Danh sách trắng `conf/Framework.cfg.php:385`: `composeSeasoul`, `getInfo`, `openMultiPalace`, `openMultiStarfish`, `openPalaceBig`.
- Tự nạp lớp qua `def/Classes.def.php:486-490`.
- Hằng số trong `def/SeaSoul.def.php`: đá 120031 (bạc), 120032 (lục), 120033 (tím); `NEED_STONE = 3`, `NEED_GOLD = 100`, `TOP = 100`.

| Lệnh | Làm gì |
|---|---|
| `getInfo()` | Trả `seasoul_num` và `va_seasoul` (`curPalaceBigs`, `finishedPalaces`, `finishedStarfishes`). Lần đầu chèn dòng mặc định với **`seasoul_num = 10000`** và `curPalaceBigs = [1]`. |
| `composeSeasoul($times)` | Mỗi lần dùng 3 viên của mỗi loại đá. Thiếu viên nào thì tính 100 vàng một viên. Cộng 100 Hải Hồn mỗi lần, rồi gọi `TaskNotify::operate(SEASOUL_COMPOSE)`. |
| `openMultiStarfish($sid)` | Mở lần lượt các sao biển chưa mở của cung hiện tại cho tới `$sid`, cộng phí `STAR_FISH[id][5]`. Đủ 10 sao biển thì xong cung. Đủ 10 cung thì nhân vật chính học `normalSkill`/`angerSkill`. |
| `openMultiPalace($pid)` | Tương tự, mở tới hết cung `$pid`. |
| `openPalaceBig()` | Sang cung lớn tiếp theo. Nếu cấp nhân vật dưới `PALACE_BIG[next].level` thì tốn vật phẩm 120034. |
| `addStone`/`subStone` (tĩnh) | Dùng vật phẩm có thuộc tính `use_sea_soul` (`def/Bag.class.php:628`, `module/bag/Bag.class.php:639`). |

- DB: `t_seasoul(uid PK, seasoul_num int, va_seasoul blob)` (`t_seasoul.sql`), có trong `pirate20002`.
- btstore: `PALACE` (300), `PALACE_BIG` (30), `STAR_FISH` (3000). Cả ba có sẵn trong `source/` và container, cùng md5.
  Script sinh `scripts/{palace,palaceBig,starfish}.script.php` đọc `palace.csv`, `palaceBig.csv`, `starfish.csv`. Repo **không có** các file csv này, nên muốn chỉnh số liệu thì sửa thẳng file serialize.

## 3. Client
- Mã nguồn ở `Main/scripts/game/modules/seaSoul/` (command, manager, mediator, proxy, view), `game/data/seaSoul/SeaSoulData.as` và `seeObjectInfo/otherData/OtherSeaSoulData.as`.
- Đây là module trong Main.swf (`SeaSoulModule`/`SeaSoulScene`, `StartUpCommand.as:130`), **không có module SWF riêng**.
- Tài nguyên: `assets/moduleUi/swfs/seaSoul.swf` và `assets/swfs/seaSoul/seaSoul.swf`, đều có.
- Lệnh gọi (`net/NetConst.as:3508-3524`): `seasoul.getInfo`, `seasoul.openPalaceBig`, `seasoul.composeSeasoul`, `seasoul.openMultiStarfish`, `seasoul.openMultiPalace`. Khớp đủ với danh sách trắng.
- Trường phản hồi client đọc: `ret`, `addnum`, `item`, `baginfo`, `curSeasoul`, `curPalaceBigs`, `finishedPalaces`, `finishedStarfishes`.
- `zh_CN$Globalization_properties` có 46 khoá `seaSoul.*`, đã Việt hoá.

## 4. Xml cấu hình trong `xmls.txt`
| File | Nội dung |
|---|---|
| `palace.xml` | Cung: `affixId`, `affixValue`, 10 `starfishId`, `next` |
| `palaceBig.xml` | Cung lớn: 10 `seapalaceId`, `level` (cung 1 = 102) |
| `seaSoul.xml` | `item="120031\|3\|100,…" top="100" bottom="100"`, khớp `SeaSoul.def.php` |
| `seaSoulhelp.xml` | Hướng dẫn tiếng Việt |
| `starfish.xml` | Sao biển: `affixId`, `affixValue`, `needNum` |

## 5. Lỗi cần sửa ở server
1. (Đã đúng) `SeaSoul::getInfo` đổi `seasoul_num` thành `curSeasoul` cho client.
   Nhưng `openMultiStarfish`/`openMultiPalace` không trả `curSeasoul` mới, nên cần kiểm client có tự trừ số dư không.
2. **Không kiểm đủ Hải Hồn**: `openMultiStarfish`/`openMultiPalace` không kiểm `seasoul_num >= phí`, nên số dư có thể âm.
   Khi `$sid`/`$pid` không thuộc cung hiện tại, vòng lặp chạy hết mà không lưu và trả `null` thay vì `ret = 0`.
3. **`openPalaceBig`** không kiểm cung lớn hiện tại đã xong đủ 10 cung, cũng không chặn khi vượt cung 30 (`PALACE_BIG[31]` không có).
4. **`composeSeasoul`** xoá đá trước, kiểm vàng sau. Thiếu vàng thì trả `ret = 0`, nhưng đá đã bị xoá trong túi (dù `bag->update()` không được gọi, cần thử để chắc).
   Lúc thiếu đá, hàm gọi `deleteItembyTemplateID` hai lần: lần hai thất bại nên vô hại, nhưng nên viết gọn lại.
5. **`subStone`** dùng `$this` trong hàm tĩnh: lỗi nghiêm trọng nếu có chỗ gọi (hiện chưa có).
   `addStone` bỏ qua số lượng vật phẩm khi dùng nhiều cái một lúc (`Bag.class.php:639` không nhân `$item_num`, khác `Astrolabe::addStone`).
6. **Mặc định 10000 Hải Hồn** cho người mới: có lẽ là chỉnh của bản server lậu. Cần quyết định giữ hay về 0.
7. **Xem người chơi khác**: `User.class.php:800` (`getOtherUserRctHeroes`) gán cứng `seasoul` rỗng. Nên trả `curPalaceBigs`/`finishedPalaces` thật.

## 6. Thiếu: thuộc tính Hải Hồn ở server
Client cộng thuộc tính cung và sao biển (`affixId`/`affixValue`) vào chỉ số tướng (`GroupData` khi `step56` đã mở). Server thì **không** cộng:
- `OtherHeroObj::getInfo_()` chỉ cộng Tinh bàn, hảo cảm, trang bị…
- `getSciAttr` có cộng Tinh linh, nhưng không có Hải Hồn.

Kết quả: lực chiến hiển thị và trận đấu thật lệch nhau. Cần:
- Viết `SeaSoulLogic::getHeroAttr($uid)`: cộng `affixValue` của các cung đã xong và các sao biển đã mở, đọc từ btstore `PALACE`/`STAR_FISH`.
  Phạm vi áp dụng (mọi tướng hay chỉ nhân vật chính) phải đối chiếu `SeaSoulData.as`/`GroupData` phía client.
- Cộng vào `OtherHeroObj`, cùng chỗ với Tinh linh, để cả trận lẫn `getMaxHp` đều tính.
- Đối chiếu bảng `affixId` với id thuộc tính tướng: xem cách Tinh bàn và Tinh linh ánh xạ.

## 7. Ước lượng khối việc
| Việc | Khối lượng |
|---|---|
| Sửa lỗi mục 5 (kiểm số dư, kiểm tham số, trả `ret = 0`, kiểm vàng trước, `subStone`, số lượng) | nhỏ, ~0,5 ngày |
| Thuộc tính vào trận (mục 6), gồm đối chiếu `affixId`, cộng vào `OtherHeroObj`, so lực chiến client và server | vừa, ~1 ngày |
| Xem người chơi khác (mục 5.7) | nhỏ |
| Kiểm thử bằng tportal1/tportal2: cần tài khoản Lv.102, xong 54005, có đá 120031–120034 | ~0,5 ngày |

Không cần build lại Main.swf hay module SWF, không cần đổi xml. Đổi btstore thì phải nạp lại php-fpm (`kill -USR2 10`).
