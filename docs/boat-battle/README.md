# Tiến công hải quân (module `boatbattle`, công tắc 52)

Tên trong client: AttackOnGenerals ("Tấn công Thủy Đội"); trong mã gốc: 进击の海军, `SwitchDef::BOAT_BATTLE` = 52.

## Nguyên nhân gốc
- Server `rpcfw/module/boatbattle` chỉ là stub (2017): một hàm `boatBattleUserInfo` trả số cố định.
- btstore `SWITCH` gán công tắc 52 cho nhiệm vụ 510001, không có trong `TASKS`, nên icon không bao giờ hiện.
- Phần trận đấu là chiến trường thời gian thực trong lcserver (`CBoatBattleField`, dựa trên `CPlantsVZombies` giống
  Trận chiến phe phái). lcserver có sẵn; chỉ thiếu PHP tạo trận, cấp dữ liệu đánh và nhận callback.
- Các tàu Thủy Đội (TEAM 60501–60510, CREATURES 16050x1–5) đều có hp = 0; chỉ số thật nằm trong
  `boatBattle_customs.xml` của client (phyAtt…/life theo từng cửa).

## Sửa (bản gốc ở `_backups/boatbattle-20261210/`)
| File | Thay đổi |
|---|---|
| `module/boatbattle/BoatBattle.class.php`, `IBoatBattle.class.php` | viết lại đủ 18 hàm client gọi + 4 callback lcserver |
| `module/boatbattle/BoatBattleLogic.class.php` | mới: lượt tuần, đội hình, đội (memcache), tạo trận lcserver, callback, cộng điểm |
| `module/boatbattle/BoatBattleDao.class.php` + bảng `t_boatbattle` (`t_boatbattle.sql`) | mới |
| `module/boatbattle/BoatBattleConfData.php` | sinh từ boatBattle*.xml bằng `gen_boat_conf.py` |
| `module/copy/Copy.class.php` | `groupAttack`: đội 500002 ("進擊3大將" trong lcserver `copy_team.csv`) → `BoatBattleLogic::onTeamStart` |
| `lib/RPCContext.class.php` | thêm `enterBoatBattle`, `leaveBoatBattle` (callback lcserver) |
| `conf/Framework.cfg.php` | `ARR_PRIVATE_METHOD['boatbattle']`: fightWin, fightLose, touchDown, battleEnd |
| `def/Classes.def.php` | `boatbattledao`, `boatbattlelogic` |
| btstore `SWITCH` | công tắc 52: 510001 → nhiệm vụ chính 101004 "Nghênh đón chính diện 3 Đại tướng", khi xong (status 4). `fix_switch_boat.php` |

Sinh lại cấu hình khi đổi xml:

    py -3 -I docs/boat-battle/gen_boat_conf.py assets/T9NuoYa/assets/xmls/xmls.txt \
        source/home/pirate/rpcfw/module/boatbattle/BoatBattleConfData.php

## Luồng
1. Mở cảnh đội: `boatBattleUserInfo` → `team.enter(500002)` → `boatbattle.create` / `boatbattle.join` (lcserver tạo
   đội, giới hạn cùng phe). Biên đội: `formationInfo` / `saveFormation` (5 tiểu đội × 9 ô, mỗi tiểu đội ≤ 5 tướng; tướng
   đã chiêu mộ hoặc tướng ở quán). Chiêu mộ `recruitHero(htid)`: cần `totalPoint` ≥ needScore, thêm tướng vào quán
   (`addNewHeroToPub`), không trừ điểm.
2. Bắt đầu: `jumpRound` trả `passed = 0` → client `team.start` → lcserver `copy.groupAttack($teamList, 500002)` →
   `onTeamStart`: ai chưa có Biên đội thì đẩy chuỗi (client báo "Hãy xem 'Biên đội' trước"); trừ 1 lượt mỗi người (hết
   lượt vẫn đánh nhưng không nhận điểm); tạo trận cửa 1 ở lcserver (`createBoatBattle`) và đẩy `sc.boatbattle.start`
   `{round, teamid = battleId, captainId, userinfo{uid: {uname, level, killNum, point, formation, …}}}`.
3. Cảnh trận: `getEnterInfo(battleId)` → `enterBoatBattle` (lcserver trả `{ret, res}`), `joinBattle(battleId,
   transferId, tiểu đội)` → `joinBoatBattle(uid, battleId, transferId, boatId, battleData)` → trả `outTime` (số).
4. lcserver tự sinh tàu Thủy Đội trên các làn (`defender.npc`: minNpcTime/maxNpcTime = min/max của cửa, đợt tinh nhuệ
   `arrMass = [[eliteTime, eliteUmber]]`, loại tàu theo `monstersquadID`/`monster`), đánh qua battle server, đẩy
   `sc.boatbattle.refresh` / `sc.boatbattle.fightResult` cho client và gọi PHP:
   - `fightWin`: tàu người chơi thắng → +`killIntegral` (5) + `extraintegral` của cửa, đẩy `sc.boatbattle.score` cả đội.
   - `touchDown(battleId, uid, boatId, máu người chơi, máu Thủy Đội)`: tàu người chơi chạm bờ → +`integral` (6).
     Tàu Thủy Đội chạm bờ chỉ trừ máu căn cứ trong lcserver; lcserver chỉ gọi PHP (uid = 5) khi máu đã về 0 → thua cửa ngay.
   - `battleEnd(battleId, {groupId 1, hp, maxHp, killNum}, {groupId 2, …})`: hết giờ (passTime + readyTime giây),
     còn máu → `sc.boatbattle.battleEnd` state 1 (cửa cuối: 3), hết máu → state 2. lcserver tự huỷ trận sau đó.
5. State 1: client `nextRound` → tạo trận cửa kế. State 2: `reload` (buyFailPrice 0) đánh lại hoặc `quit`.
   `quit(2)` (đóng cảnh) và state 3 cộng điểm lượt vào `t_boatbattle`: left_score, total_point, week_score,
   best_score, best_passed. `weekRank` xếp theo week_score của tuần hiện tại.
6. Lượt: `receiveTimes` (2) mỗi tuần, cộng dồn tối đa `maxReceive` (6), làm mới 4:00 thứ 7 (giống Huyết chiến);
   mua thêm `buyRecivePointTimes` tối đa 2 lần/tuần, 100 vàng/lần.

Phe người chơi là attacker (group 1, máu căn cứ = `blood` 6); Thủy Đội là defender (group 2, chỉ có npc, máu 1 000 000,
client vẽ 1 vì `blood` của cửa = 0). Mọi cửa là "kiên trì passTime giây".

## Tham số lcserver đã dò (không có tài liệu, dịch ngược `lcserver` + thử thật)
- `fieldConf.roadLength` là **mảng** (mỗi làn một độ dài); truyền số thì `createBoatBattle` lỗi `inter`
  ("not a array type"). Các khoá đọc: maxWaitQueue, refreshTimeMs, presenceIntervalMs, prepareTime, battleDuration,
  roadNum, speed, collisionRange, battleEndCondition, battleExtra (tuỳ chọn), roadLength, refreshOutMs,
  replayConf{bgId,type,musicId}, touchDownHp, maxGroupSize.
- `attacker/defender`: `{id, hp, npc?}`; `npc`: `{minNpcTime, maxNpcTime, arrMass, arrNpc:[{id, speed, touchDownHp,
  battleData, weight}]}`. `tid` của tàu npc = `id` (= id boatBattle_army, client dùng để vẽ); `tid` tàu người = uid.
- `callMethods` {fightWin, fightLose, touchDown, battleEnd}; `frontCallbacks` {refresh, touchDown, fightResult,
  fightWin, seckill} là tên callback client; `arrTimer` để rỗng.
- Trong một tiến trình PHP, gọi `createBoatBattle` (setDummyReturn) lần thứ hai thì chờ phản hồi bị `timeout` (trận vẫn
  được tạo). Trong game mỗi request chỉ tạo một trận nên không gặp; bài thử CLI phải tách từng bước.

## Kiểm thử
- CLI (uid 25601): saveFormation (5 tướng) → userBattleData; đánh thử bằng `Battle::doHero` với tàu Thủy Đội cửa 1, 5
  và 32 → thắng SSS. Tạo trận thật ở lcserver: tàu Thủy Đội sinh và chạm bờ, `battleEnd` về đúng (máu 100 → 88 sau 12
  lần chạm bờ). Luồng đội: onTeamStart → touchDown + fightWin (12 điểm) → battleEnd thắng → nextRound → thua vì máu
  0 → reload → quit: t_boatbattle bestPassed 1, totalPoint 12, leftTimes 2 → 1; weekRank hạng 1; recruitHero 30241
  bị từ chối (12 < 25000). `rpc.log.wf` không có lỗi boatbattle.

- Tướng ở quán (chưa chiêu mộ, hid 0): `prepareItem` lỗi `fake`. Đã sửa: dựng OtherHeroObj chỉ đọc, cấp bằng nhân vật
  chính, hid tạm `900000000 + htid`; squad 4 tướng ở quán ra maxHp 4750–10450.
- Trình duyệt (tportal1, localhost, 2026-12-10 06:0x): icon "Tấn công Hải quân" hiện ở thanh icon, cảnh đội mở đúng
  (thành tích tốt nhất cửa 1 / 12 điểm, còn 1/6 lượt), Biên đội mở được. Danh sách tướng trong Biên đội trống vì client
  lấy từ `tavernData.recruitHerosList` (chỉ có sau khi mở Quán rượu) cộng đội hình, lọc theo `boatBattle_heroesId`
  và bỏ nhân vật chính 11001–11006. **Chưa đánh trận nào trên trình duyệt**: container bị tạo lại (build image lúc
  06:10) giữa chừng; theo hạn chót thì dừng ở đây.

## Tình trạng khi dừng (2026-12-10 06:15)
- Công tắc 52 trong SWITCH đang **mở** (nhiệm vụ 101004), cả source/ lẫn container. uid 25601 (tportal1) được mở tay
  bằng `SwitchLogic::setValue(52)` để thử. Vì chưa đánh trọn một trận thật trên trình duyệt nên nên **khoá lại**
  (đưa type 52 về 510001) cho tới khi thử xong, nếu không muốn người chơi gặp tính năng chưa kiểm hết.
- source/ mới hơn container ở 2 file (sửa sau lúc build): `BoatBattleLogic.class.php` (saveFormation chỉ nhận tướng
  trong `boatBattle_heroesId`, giống client) và `BoatBattleConfData.php` (thêm khoá `heroes`). Bản trong container
  vẫn chạy được, chỉ kiểm tra lỏng hơn. Build lại lần tới sẽ lấy bản mới.

## Còn thiếu / theo dõi
- Chưa thử trên trình duyệt: vào trận (`getEnterInfo`/`joinBattle`), đánh thật qua battle server, thứ tự tham số
  `fightWin`/`fightLose` (đang ghi `Logger::info 'boatbattle fightWin args'` để đối chiếu), `arrMass` [thời điểm, số].
- Cửa hàng đổi điểm: client gọi `exchangeshop.exchangShopInfo("boatbattleshop")` / `exItem` nhưng
  `ExchangeShopLogic` chưa có loại này (11 món trong `boatBattle_shop.xml`). `left_score` đã được lưu sẵn.
- Nhảy cửa (`jumpRound`/`chooseRound`) không làm: luôn bắt đầu từ cửa 1.
- Bắn hạ tức thì (`secKill`, lệnh lcserver `boatBattleSeckill`) không mở: boatBattle.xml cho SuperNumber/freeSuper = 0,
  nhưng vip.xml có `freeSuper` > 0 từ VIP 2 nên nút có thể hiện với VIP; server trả `err`.
- Bảng xếp hạng (RankPane) đọc `boatBattle@rankingTime` không có trong xml, có thể lỗi phía client khi mở tab xếp hạng.
- Chỉ số tàu Thủy Đội theo cửa áp cho từng con trong đội 5 con; tướng người chơi là tướng thật (boatBattle_hero.xml
  7000xxxx không có trong HEROES nên không dùng).
