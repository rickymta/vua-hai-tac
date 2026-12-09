# Cửa sổ Tấn công liên tiếp bị chồng và không đóng được

Ngày 2026-12-10.

## Triệu chứng
Người chơi (uid 25600, Water 7, phụ bản 32 "Dưới đảo Enies Lobby") dùng **Tấn công liên tiếp** (treo máy phụ bản).
Thỉnh thoảng sau khi bấm **Bắt đầu**, ba cửa sổ nằm chồng lên nhau:
- "Đang T.công liên tiếp…" (`AttackingWindow`): T.gian còn lại để trống, tiến độ đội quân hiện "08/88".
- "Thông tin T.công liên tiếp" (`StartWindow`) vẫn còn, với nút Bắt đầu / Hủy.
- Cửa sổ chọn đội quân "Tấn công liên tiếp" (`CopyOnHookWindow`) vẫn còn ở phía sau.

Sau khi xong (H.thành nhanh), cửa sổ "Đang T.công liên tiếp…" vẫn còn. H.thành nhanh, H.thành 1 lần, Hủy và nút X
đều không làm gì. Người chơi phải tải lại trang (F5).

## Nguyên nhân
1. **`defeatPlan` = null.** `CopyOnHookProxy.getDefeatPlanDic()` (Main.swf) chỉ tạo tiến độ "đã thắng/cần thắng" cho đội quân
   có mục tiêu *số lần thắng* (`prize.xml`, `type="2"`). Có **46/725** đội quân trong `auto_atk.xml` không có mục tiêu này,
   chẳng hạn army 3105 "Quân thực thi tư pháp" ở phụ bản 32, hay 208, 212, 215 ở phụ bản 3. Với các đội này, `defeatPlan` là `null`.
   - `ArmyUI.setArmyPlan(null)` bỏ qua nên nhãn giữ chữ mẫu **"08/88"** (giá trị khởi tạo trong `ArmyUI`). Ảnh chụp có đúng chữ này.
   - `AttackUI.setAttackingInfo(…, 1)` gọi `defeatPlan.split("/")` → **TypeError #1009**, trước khi khởi động bộ đếm
     (nên T.gian còn lại để trống).
   - `SettleMediator.setSettlementInfo()` cũng gọi `defeatPlan.split("/")` → TypeError.
2. **Thứ tự mở trước, đóng sau.**
   - `CopyOnHookMediator.startAttack()` mở `AttackingWindow` rồi mới gọi `doneHookOn()` để đóng `StartWindow` và `CopyOnHookWindow`.
     Lỗi ở (1) dừng hàm giữa chừng, nên hai cửa sổ kia không bao giờ được đóng. Kết quả là ba cửa sổ chồng nhau.
   - `AttackMediator.doneOnHook()` (khi server báo xong) mở cửa sổ kết toán (`SettleWindow`) rồi mới đóng `AttackingWindow`.
     Lỗi ở (1) trong `SettleMediator` làm `AttackingWindow` không bao giờ được đóng.
3. **Server trả `fake` nên client không nhận gì.** Đến lúc này server đã kết thúc treo máy
   (rpc.log: `endAttackByGold err:ok`, rồi `endAttackByGold` / `cancelAutoAtk` `err:fake`,
   "Can not get auto attack info from session!"). `BabelTimeSocket` không gọi callback khi `err != "ok"`,
   nên H.thành nhanh, Hủy và X (X cũng gửi `copy.cancelAutoAtk`) không đóng được cửa sổ.

Vì sao "thỉnh thoảng": lần **đầu** mở module, `ModuleManager` gọi các hàm này qua `dispatchEvent(ModuleEvent.moduleLoaded)`,
và lỗi trong listener bị nuốt (Ruffle chỉ ghi "Error dispatching event … TypeError #1009 at AttackUI/setAttackingInfo()").
Cửa sổ vẫn chạy, chỉ hiện sai. Từ lần **thứ hai** trở đi module đã nạp nên hàm được gọi trực tiếp, lỗi lan ra
và cắt ngang `startAttack()`. Đó là lúc ba cửa sổ chồng nhau.

Lỗi không phụ thuộc Ruffle, chỉ phụ thuộc đội quân được chọn. Lần đầu người chơi đánh Blueno (có mục tiêu 30 lần, "6/30")
nên chạy bình thường; lần sau đánh "Quân thực thi tư pháp" thì bị kẹt.

Log rpc của uid 25600 ngày 2026-12-10 cho thấy đúng chu trình này:
`startAutoAtk ok → endAttackByGold ok → endAttackByGold fake ×2` (06:39), `… → cancelAutoAtk fake` (06:40),
`startAutoAtk ok` (06:41:10, ảnh chụp) `→ startAutoAtk ok` (06:41:55, bấm Bắt đầu lần nữa) `→ endAttackByGold ok → fake ×2`.
Mỗi lần như vậy người chơi phải F5 (`copy.checkWhenLogin` cùng loạt lệnh đăng nhập).

## Sửa
### Client: module `ModuleCopyHookOn.swf` (`ruffle/module-patches/ModuleCopyHookOn/`)
| Lớp | Sửa gì |
|---|---|
| `copyHookOn.view.ui.AttackUI` | `setAttackingInfo`: chỉ `split` khi `defeatPlan != null`. |
| `copyHookOn.mediator.SettleMediator` | `setSettlementInfo`: chỉ `split` khi `defeatPlan != null`. |
| `copyHookOn.view.ui.ArmyUI` | `setArmyPlan(null)`: xoá chữ của nhãn (`text = ""`), không để "08/88" hay tiến độ của đội trước (ô danh sách dùng lại). Không đổi `visible`: thử `armyPlan.visible = param1 != null` thì dưới Ruffle nhãn của đội có mục tiêu cũng bị ẩn. |
| `copyHookOn.mediator.CopyOnHookMediator` | `startAttack`: đóng `StartWindow` và `CopyOnHookWindow` **trước**, rồi mới mở `AttackingWindow`. |
| `copyHookOn.mediator.AttackMediator` | `doneOnHook`: đóng `AttackingWindow` **trước**, rồi mới mở cửa sổ kết toán. `cancelOnHook` dùng chung `closeAttackingWindow()` (chỉ đóng khi cửa sổ còn trong `PopUpCenter`). |
| `copyHookOn.view.AttackingWindow` | Khi vào lại game đang treo máy: `Timer.delay` tối thiểu 1000 ms (số âm hoặc 0 gây RangeError #2066). |

Các vá cũ của module (lực hành động/vàng kiểu `Number` trong `AttackMediator`, `CopyOnHookMediator`, `StartUI`) vẫn giữ nguyên.
Main.swf không đổi.

Build (không dùng `build_modules.sh`, vì các lớp kế thừa lớp trong Main.swf):
```sh
sh ruffle/build_module_with_main.sh ModuleCopyHookOn      # → ruffle/patched/modules/ModuleCopyHookOn.swf
```

### Server: `rpcfw/module/copy/AutoAtk.class.php`
`AutoAtk::cancelAutoAtk()`: khi không còn treo máy (đã xong hoặc đã kết toán), trả
`va_auto_atk_info` rỗng (err ok) thay vì ném `fake`. Huỷ trở thành idempotent, nên nút Hủy/X luôn đóng được cửa sổ
kể cả khi trạng thái client và server lệch nhau. Sửa .php nên không cần nạp lại php-fpm.
Bản gốc: `_backups/auto-attack-window-20261210/AutoAtk.class.php.orig`.

## Triển khai
| Thành phần | Nơi | md5 |
|---|---|---|
| `ModuleCopyHookOn.swf` | `ruffle/patched/modules/`, vht-web và vht-logic `/home/pirate/www/T9NuoYa/assets/modules/` (`rf/assets/modules/…` là symlink tới đây) | `696f96949b2c7ca20fe3d4b50123b18a` |
| `AutoAtk.class.php` | vht-logic `/home/pirate/rpcfw/module/copy/`, bản sao ở `source/home/pirate/rpcfw/module/copy/` | `5c2a2ebac6bcfa9c3734f4e5fcb1e487` |

Bản cũ để quay lại: `_backups/auto-attack-window-20261210/` (`ModuleCopyHookOn.swf` md5 `35c4e9a4…`, `module-patches/`,
`AutoAtk.class.php.orig` md5 `956f30fc…`). Kiểm tra: `curl -s http://localhost/T9NuoYa/assets/modules/ModuleCopyHookOn.swf | md5sum`.

Người chơi cần F5 (hoặc Ctrl+F5) để tải module mới.

## Đã thử (Ruffle, localhost, tportal2 / uid 25602, phụ bản 3 "Thị trấn Shells")
Thử module mới **trước khi** triển khai: chép vào `assets/modules/_vhttest/`, rồi trong tab thử bọc `window.fetch`
để đổi URL của module (đã xoá thư mục `_vhttest` sau khi thử).

Với **module cũ** lỗi tái hiện đúng như ảnh: lượt 1 chạy nhưng cửa sổ kết toán hỏng. Lượt 2 ra ba cửa sổ chồng nhau,
và H.thành nhanh xong thì "Đang T.công" kẹt lại. Riêng bản vá server đã thử với client cũ: X → Có → `cancelAutoAtk err:ok`
(kèm warning "no auto attack running"), và cửa sổ kẹt đóng được.

Với **module mới**:
- Lượt 1, đội 208 (không có mục tiêu): Bắt đầu → chỉ còn "Đang T.công". Không có "08/88", bộ đếm chạy. H.thành nhanh → Có
  → "Đang T.công" đóng, cửa sổ kết toán hiện đủ C.tích/Exp → Xác định.
- Lượt 2, đội 212 (lượt từng gây chồng cửa sổ): không chồng. Hủy → Có → `cancelAutoAtk err:ok`, cửa sổ đóng và quay về chọn đội.
- Lượt 3, đội Morgan (có mục tiêu): không chồng. X → Có → cửa sổ đóng.
- Vào lại game khi đang treo máy: "Đang T.công" tự mở lại, không có RangeError.
- Console không có `TypeError` / `RangeError` / "Error dispatching event" của `copyHookOn`.
- Nhãn tiến độ của Helmeppo/Morgan: lúc thử, cả module cũ lẫn mới đều không hiện nhãn ở cửa sổ chọn đội và cửa sổ Bắt đầu
  (cùng dữ liệu), nên đây không phải thay đổi do bản vá.

Dữ liệu thử thêm cho uid 25602 (nhân vật test, ghi khi offline): `t_copy` copy_id 1, 2, 3 (chép từ 25600) và `t_task_2`
kid 9000017 (nhiệm vụ 17, để mở cổng phụ bản). Đã tiêu 3×5 vàng (H.thành nhanh).
Gỡ: `DELETE FROM t_copy WHERE uid=25602; DELETE FROM t_task_2 WHERE kid=9000017 AND uid=25602;`.
