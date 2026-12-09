# Cấp bảo thạch tối đa = cấp nhân vật (tối đa 200)

Yêu cầu: trong cửa sổ "Hợp thành bảo thạch", bảo thạch nâng được tới đúng cấp nhân vật, không quá 200.
Trước đây giới hạn là hằng số theo mẫu (`gem_max_level` 20/50/55/80 trong btstore `ITEMS`).

## Giới hạn cũ nằm ở đâu
- Server: `GemItem::getMaxLevel()` đọc `gem_max_level` của mẫu. `getLevel()` tính cấp từ exp tích luỹ của viên
  theo bảng `EXP_TBL[gem_level_table]` và dừng ở `gem_max_level`. `Forge::fuse`, `fuseAll`, `gemLevelUpByExp`
  chặn khi `getLevel() >= getMaxLevel()`.
- Bảng `EXP_TBL` có đủ ô 2..200 nhưng chỉ điền tới cấp 51/60/80, phần sau là 0. Nếu chỉ nâng `gem_max_level`
  thì bảo thạch nhảy thẳng lên 200, nên phải điền tiếp bảng.
- Client: `Template_Gem.maxLevel` (thuộc tính `maxLevel` trong `itemconfig.xml`) và bảng `level_up_exp.xml`
  (`upgradeID` = `gem_level_table`). Module `GemInlayModule` so `gem.level == maxLevel` để chặn dung hợp và nạp exp.
  Bảng 116–118 của client từ cấp 51 trở lên đã lệch với server từ trước (ví dụ cấp 80: client 351.237.209,
  server 15.783.379). Giờ client chép nguyên bảng của server.

## Đã sửa
### Server (`source/home/pirate/rpcfw`, đã chép vào vht-logic)
- `def/Item.def.php`: `ITEM_GEM_LEVEL_CAP = 200`.
- `module/item/GemItem.class.php`: thêm `getLevelCap($userLevel)` = min(`gem_max_level`, cấp nhân vật, 200),
  `getTotalExpForLevel($lv)` và `clampToLevel($cap)` (cắt exp về đúng mức của cấp `$cap`, trả về phần dư).
- `module/forge/Forge.class.php`:
  - `gemLevelUpByExp`: chặn khi cấp ≥ giới hạn. Mỗi lần chỉ nạp vừa đủ lên 1 cấp nên không vượt.
  - `fuse`: chặn khi cấp ≥ giới hạn. Exp dư vượt giới hạn được **hoàn vào kho exp bảo thạch** (`t_user.gem_exp`).
    Cột này là `int(10)` có dấu (tối đa 2.147.483.647). Nếu kho không chứa nổi phần hoàn thì từ chối dung hợp,
    không mất exp (`GEM_EXP_POOL_MAX`).
  - `fuseAll`: dừng ở giới hạn, cắt và hoàn exp dư (tối đa tới trần kho), trả thêm `gem_exp_refund`.
- `module/exchange/Exchange.class.php` (`exchangeGemItem`): viên mới nhận exp của các viên cũ. Phần vượt giới hạn
  được hoàn vào kho, tối đa tới trần kho.
- btstore (`data/btstore/ITEMS`, `EXP_TBL`, ghi bằng `gemcap.php`): 114 mẫu bảo thạch có `gem_max_level` 50/55/80
  được đổi thành 200. Không đổi: mẫu cấp tối đa 1 (viên exp), 40001–40006 (cấp tối đa 20, không có bảng exp,
  không tăng chỉ số), 99999 (viên thử, cấp tối đa 999).
- Đã nạp lại php-fpm một lần (`kill -USR2 10`).

### Công thức mở rộng bảng exp
Với mỗi bảng, B là cấp tối đa cũ cao nhất của các viên dùng bảng đó: 50 cho 101–115 và 201–212, 80 cho 116–118.
Các cấp ≤ B giữ nguyên. Các cấp từ B+1 tới 200:

    exp(L) = exp(B) + (L − B) × max(0, exp(B) − exp(B−1))

Tức là tăng đều đúng bằng bước tăng của cấp cuối cùng còn dùng được.
- 101–115: các ô cấp 51–60 cũ tăng ×1,5 mỗi cấp. Đó chỉ là tường chặn, không viên nào lên được (cấp tối đa 50),
  nên đã ghi đè. Nếu giữ hệ số ×1,5 thì riêng một cấp đã vượt int32 trước cấp 70.
- 201–212: từ khoảng cấp 35–39 mỗi cấp đã là 10.000.000. Bước tăng bằng 0 nên các cấp sau giữ 10.000.000.
- Các vật phẩm khác dùng chung bảng (91012/91013 dùng bảng 201, cấp tối đa 20) không bị ảnh hưởng.

| Bảng | Cấp gốc B | exp(B) | Bước | exp(200) | Tổng exp lên 200 |
|---|---|---|---|---|---|
| 101 / 103 | 50 | 933.436 | 311.145 | 47.605.186 | ≈ 3,67 tỷ |
| 113 / 115 | 50 | 1.612.257 | 537.419 | 82.225.107 | ≈ 6,33 tỷ |
| 116 / 118 | 80 | 15.783.379 | 510.072 | 76.992.019 | ≈ 5,88 tỷ |
| 117 | 80 | 9.333.371 | 302.918 | 45.683.531 | ≈ 3,49 tỷ |
| 201–212 | 50 | 10.000.000 | 0 | 10.000.000 | ≈ 1,6–1,75 tỷ |

Chỉ số mỗi cấp không đổi công thức gốc: `gem_attr + gem_attr_reinforce × (cấp − 1)`. Vậy cấp 200 cho 199 lần
mức cộng mỗi cấp. Không cần ngoại suy thêm.

### Client
- `xmls.txt` (repo `assets/`, vht-web, vht-logic; ghi bằng `xmlpatch.py` + `docs/activities-events/xmls_replace.py`):
  - `level_up_exp.xml`: chép đủ lv_2..lv_200 của 30 bảng 101–118, 201–212 từ server.
  - `itemconfig.xml`: đặt `maxLevel="200"` cho 113 mẫu bảo thạch đã đổi. Mẫu 1770417 chỉ có ở server.
- `ruffle/module-patches/GemInlayModule/` (build bằng `build_module_with_main.sh`, đã chép vào vht-web và vht-logic;
  nguồn sinh bằng `modpatch.py`, trừ phần sửa trong `GemInlayMediator` làm tay):
  - `GemInlayManager`: `levelCap(gem)` = min(maxLevel, cấp nhân vật, 200), `totalExpForLevel`, `capTip`.
  - `BagEquipList`, `EquipedList`, `GemBagPanel`, `PourExpWindow`: chặn dung hợp, dung hợp nhanh và nạp exp khi
    `level >= levelCap`. Thông báo có thêm "(Lv tối đa = cấp nhân vật, tối đa 200: Lv.N)".
  - `GemInlayProxy`: exp dùng `Number`. Dung hợp đơn cắt exp và cộng phần hoàn vào kho giống server.
    Dung hợp nhanh lấy `fuse_item` và `gem_exp_refund` từ server.
  - `GemInlayMediator`: sau khi dung hợp thì làm mới nhãn kho exp.
- `ruffle/patches/game/items/framework/items/Gem.as` (Main.swf, sinh bằng `mainpatch.py`): đổi `_exp`, `_levelExp`,
  `exp` và `levelExp` từ `int` sang `Number`. Exp tích luỹ lên cấp 200 tới khoảng 5,9 tỷ, vượt int32. Bản cũ
  sẽ hiện sai cấp khi exp > 2.147.483.647, tức khoảng cấp 120+ với bảng 116.
  Session túi đồ 20 trang đã gộp vào lần build Main.swf (build từ toàn bộ `ruffle/patches`) và đưa lên vht-web,
  vht-logic (md5 `444331fe…`). Đã dịch ngược bản đang chạy để xác nhận `Gem` dùng `Number`.

## Kiểm chứng
- CLI (uid 25601/25602, cấp 70, bảo thạch 40071 bảng 116):
  - Nạp exp liên tục: dừng đúng ở Lv.70 sau 69 lần, lần sau trả `levelup_success=false`.
  - Dung hợp viên mang exp cấp 150 vào viên Lv.1: lên Lv.70, hoàn đúng 2.507.841.955. Lúc đó cột kho bão hoà ở
    2.147.483.647, nên đã thêm chặn trần kho.
  - Sau khi thêm chặn: khi kho đầy, dung hợp viên lớn bị từ chối, cả hai viên giữ nguyên. Khi kho còn chỗ,
    dung hợp 30 triệu exp vào viên Lv.69 cho Lv.70 và hoàn 19.096.277, đúng như tính.
  - `getLevelCap(250)` = 200. Viên mang exp 5.807.321.578 (> 2^31) lưu và đọc lại đúng: Lv.199.
- Trong game (tportal2 / uid 25602, ngoài Main.swf mới): viên Lv.65 hiện exp 0/9.084.228, khớp server.
  - Nạp exp lên Lv.68, kho 1.398.291, khớp server.
  - Dung hợp 50 triệu exp: lên Lv.70, server hoàn 28.654.016 (kho 30.052.307).
  - Lần thử thứ hai: dung hợp 20 triệu exp vào Lv.69 cho Lv.70, client hiện kho 39.148.584, đúng bằng server.
  - Ở Lv.70, "Dùng K.nghiệm" và "Dung hợp nhanh" đều báo đã max, kèm "Lv.70".

## Ghi chú
- Tài khoản thử 25601/25602 còn vài viên bảo thạch thử (40071, 40011). Kho exp của 25602 là 39.148.584.
- vht-admin, vht-battle, vht-dataproxy, vht-web có bản btstore cũ từ image (vốn đã khác vht-logic từ trước).
  Chỉ vht-logic dùng btstore khi chạy.
- Sao lưu bản gốc: `_backups/gem-level-cap-20261209/` (`rpcfw/`, `web/xmls.before.txt`, `web/GemInlayModule.swf`).
