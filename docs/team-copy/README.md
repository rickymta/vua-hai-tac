# Phụ bản tổ đội: cho phép đánh một mình

Yêu cầu: trong "Danh sách tổ đội" (ví dụ "Quân chiến dịch thị trấn Shells", P.bản 20), một người tạo đội là bấm
khai chiến được ngay. Đội đông người (tới số tối đa hiện có) vẫn chạy như cũ.

## Số người tối thiểu nằm ở ba nơi

| Nơi | File | Trước | Vai trò |
|---|---|---|---|
| Client | `copy_team.xml` trong `assets/T9NuoYa/assets/xmls/xmls.txt` | `minPlayerNum` 3 (11 + 10 đội quân), 2 (129), 1 (23) | `TeamMediator.onStart()` (TeamModule.swf): nếu số thành viên < `minPlayerNum` thì hiện tip `teamModule.33` và **không gửi** `team.start`. Đây là lý do đội 2/3 ở "Shells" (3~3) không khai chiến được. Khung "Số tổ đội" hiện `min～max`. |
| lcserver | `lcserver/data/copy_team.csv` (cột `minPlayerNum`) | đã là 1 cho cả 173 đội quân | `team.start` báo `lack_member` nếu thiếu người. **Không sửa.** |
| Server PHP | btstore `rpcfw/data/btstore/GROUP_ARMY` (`least_join_num`) | 2 (132), 3 (18), 1 (23) | `GroupBattleBase::doAttack` ném `fake` nếu `count(teamList)` < `least_join_num` hoặc > `max_join_num`. |

## Ràng buộc thứ hai: số trận thắng liên tiếp (maxWin)

Trận tổ đội là chuỗi đấu lần lượt (`BattleManager`, 3 sàn đấu chung một hàng đợi). Mỗi người chơi thắng liên tiếp
`max_win_times` trận thì rút khỏi trận. Bên tấn công chỉ thắng khi hàng đợi quái hết trước. Đi một mình với maxWin 3
gặp 5–6 tiểu đội quái thì luôn thua, dù mạnh đến đâu. Vì vậy với mỗi đội quân, nếu `max(1, maxWin)` nhỏ hơn số tiểu đội
quái thì nâng maxWin lên bằng số tiểu đội. Giá trị rỗng `''` được PHP tính là 1 trận, nên các đội quân chỉ có một tiểu
đội giữ nguyên. Đội nhiều người không bị ảnh hưởng gì, chỉ là mỗi người được đánh nhiều trận hơn trước khi rút.

## Thay đổi

- `GROUP_ARMY`: `least_join_num` = `"1"` (150 đội quân đổi), `max_win_times` nâng ở 147 đội quân (thường 3 → 5/6/7,
  đội quân hoạt động 4 → 10). Script: `solo_group_army.php` (unserialize, kiểm tra serialize round-trip, ghi file tạm
  rồi rename). Kiểu dữ liệu (chuỗi) giữ nguyên.
- `xmls.txt`: chỉ ghi lại entry `copy_team.xml`, `minPlayerNum="1"` (150 đổi), `maxWin` nâng theo cùng quy tắc
  (149 đổi). Mọi entry khác giữ nguyên từng byte (script tự kiểm tra). Script: `solo_copy_team_xml.py`.
- Đối chiếu client và server sau khi sửa: 173/173 đội quân có `min` = 1. maxWin khớp ở 172 đội quân. Riêng 10000038 có
  server `max_win_times` 12 (từ trước), client hiện 6. Đây chỉ là số hiển thị, không sửa.
- Nạp lại php-fpm đúng 1 lần (`kill -USR2 10`, khoảng 12:19 giờ container, 2026-12-07).

| File | md5 trước | md5 sau |
|---|---|---|
| `GROUP_ARMY` | `dfb237ded636658e5b483e52cd343155` | `ad82cd0f6d0757ecfbbce9948ea1f307` |
| `xmls.txt` | `7107e09c1b98561d3ddbd7f627e28bc5` | `200834a2771964dc374852cc34f753b6` |

Sao lưu: `_backups/team-copy-20261207/GROUP_ARMY.orig`, `_backups/team-copy-20261207/xmls.txt.orig`.
Đã chép vào vht-logic (`rpcfw/data/btstore`, `www/T9NuoYa/...`), vht-web (`www/T9NuoYa/...`), `source/` và `assets/`.

Sinh lại từ bản gốc:

```
python docs/team-copy/solo_copy_team_xml.py _backups/team-copy-20261207/xmls.txt.orig assets/T9NuoYa/assets/xmls/xmls.txt
php docs/team-copy/solo_group_army.php <GROUP_ARMY gốc> <GROUP_ARMY ra>   # chạy trong vht-logic bằng user pirate
```

## Kiểm thử

- **Trong game (uid 25600, người dùng tự bấm sau khi cài):** log lcserver lúc 12:20:48–12:20:50 ghi lần lượt
  `copy.createTeam` → `team.start` (đội 1 người, lcserver cho qua) → `copy.groupAttack err:ok` →
  `copy.addGroupEnemyDefeatInfo err:ok` → `sendMsg` thưởng → `battle.getRecord`. `t_group_battle.normal_times` của
  25600 giảm 20 → 19. Lượt chỉ bị trừ ở nhánh thắng, nên trận một người đã thắng, nhận thưởng và trừ lượt đúng.
- **CLI `test_doattack.php`:** gọi `GroupBattleBase::doAttack`, tức kiểm tra số người và chạy trận thật qua battle
  server, nhưng không tính thưởng.
  - 100001 (5 tiểu đội, maxWin 5): [20400] một mình **thắng**, [25601, 20400] **thắng**, đội 4 người → `fake` (vượt
    max 3, đúng).
  - 100010 (6 tiểu đội, maxWin 6): [20400] một mình **thắng**.
  - [25601] một mình thua vì nhân vật quá yếu (chiến lực 4.296), không liên quan giới hạn.
- Tài khoản test tportal1 (25601) còn ở đoạn hướng dẫn đầu game: nút Tổ đội chưa mở, chưa có phụ bản nào, nên không
  thử được UI bằng tài khoản này. Các dòng `t_copy` chèn tạm cho 25601 đã xoá lại sau khi thoát game.
- Client vẫn nạp `xmls.txt` mới bình thường, không lỗi phân tích XML. Sau khi F5, khung "Số tổ đội" sẽ hiện `1～3`.

## Lỗi "T.nguyên chiến đấu load thất bại" khi vào trận tổ đội

**Triệu chứng.** Bấm khai chiến thì server đánh xong (log `copy.groupAttack err:ok`, có thưởng, trừ lượt), nhưng
client không phát được trận mà hiện hộp "Nhắc nhở: T.nguyên chiến đấu load thất bại". Lỗi này không liên quan số
người: đội 2–3 người cũng bị y hệt.

**Nguyên nhân.** Trận tổ đội được phát bằng TeamWarModule.
- `PreLoaderOfTW` luôn tải `battle/A001_small.swf`, `battle/A007_small.swf` và `battle/heffect_3_small.swf`.
- `TeamWarBattleLoadSourceAnalyzer` tải thêm `battle/<model>_small.swf` cho từng nhân vật/quái trong trận.
- Bản offline chỉ có 14 file `_small` gốc, lại để ở `teamWar/` chứ không ở `battle/`.
- Thiếu một file là DataLoader báo lỗi. Log nginx lúc 12:20:51 cho thấy `HJ001_small.swf` và `HJ007_small.swf` trả 404
  (quái Shells). Trước đó còn có `A001_small`, `A007_small`, `heffect_3_small`, `S020_small`, `HZ0xx_small`…

**Sửa.** `gen_teamwar_small.py` (dùng `swflib.py`) sinh `battle/<model>_small.swf` cho mọi model có đủ ba lớp
`X_stand`, `X_attacks`, `X_beAttack`:
- Model có bản gốc `teamWar/X_small.swf` (14 model): chép nguyên bản gốc.
- Các model còn lại (827 model):
  - Sao chép ba sprite của bản đầy đủ thành sprite mới, mọi PlaceObject nhân 0,5. Bản gốc HJ007_small có kích thước
    48×68, bản sinh từ HJ007 có kích thước 46×66.
  - Trỏ tên lớp `X_*_small` vào sprite mới; trong bảng chuỗi ABC đổi `X_stand` thành `X_stand_small` (tương tự với
    attacks và beAttack).
  - Bỏ mọi character không còn được dùng.
- `heffect_3_small.swf`: bản `heffect_3` thu 0,5, giữ tên lớp `heffect_3`.
- Không ghi đè file nào đã có.

Kết quả: thêm 841 file, khoảng 405 MB. A602.swf gốc bị hỏng (luồng zlib cụt) nên bỏ qua. Đã kiểm tra bằng FFDec: file
mở được, export được script và render được frame. Đã chép vào `assets/T9NuoYa/assets/battle/` và vào
`/home/pirate/www/T9NuoYa/assets/battle/` trong vht-web và vht-logic; HTTP trả 200.

```
python docs/team-copy/gen_teamwar_small.py assets/T9NuoYa/assets <thư mục ra>   # rồi chép *.swf vào battle/
```

Chưa kiểm chứng được bằng một trận thật trong game: tài khoản test chưa mở được tổ đội. Cách kiểm: người dùng
đánh lại một trận tổ đội, rồi xem `access.log` của nginx (vht-web) không còn dòng 404 `*_small.swf`.

## Trận tổ đội dừng ngay, không có kết quả (bảng rơi 106) — 2026-12-09

Triệu chứng: bắt đầu trận tổ đội thì màn trận đóng ngay, không có bảng kết quả, nhưng lượt tổ đội vẫn bị trừ.
`rpc.log.wf` ghi `invalid drop_template_id:106` và `uncaught exception:invalid drop id! for method:copy.addGroupEnemyDefeatInfo`
(6 lần từ 07/12, uid 25600, mọi trận tổ đội đã đánh).

Nguyên nhân: 124/174 dòng btstore `GROUP_ARMY` có 106 trong `drop_ids`, mà `DROPITEM` không có bảng 106 (bản gốc trước khi lọc
vật phẩm lạ cũng không có, nên đây là lỗi dữ liệu có từ trước). `GroupBattleBase::__dropOneManItem` gọi `dropItem(106)`, hàm này
ném lỗi. Lúc đó lượt đánh và tiến độ phụ bản đã lưu, còn `__executeWin` (thưởng) và `team.reBattleResult` (kết quả gửi client)
thì không chạy. `ARMY` (phụ bản thường) không có tham chiếu hỏng nào.

Sửa: trong vòng lặp `foreach ($dropIDs as $dropID)` của `module/copy/GroupBattleBase.class.php`, bảng rơi không có trong
`DROPITEM` được bỏ qua và ghi warning, các bảng rơi còn lại vẫn phát. Đã đồng bộ container và `source/` (md5 69e8ff6c),
bản gốc ở `_backups/team-copy-drop106/`. Sửa .php nên không cần nạp lại php-fpm. Các lượt đã hỏng không được trả lại.
