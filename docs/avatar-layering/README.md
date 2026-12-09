# Nhân vật luôn đứng trước pet / linh thú trong thành phố (2026-12-10)

Yêu cầu: "Luôn cho nhân vật đứng trước các loại khác chồng lên". Ảnh của người dùng ở Water 7: pet to (Inuarashi) và
quả cầu lửa (linh thú) đi theo Duyên được vẽ đè lên nhân vật, che gần hết nhân vật.

## Nguyên nhân

Cảnh thành phố nằm trong **TownModule.swf** (không phải Main.swf). `HeroAvatar`/`PetAvatar`/`SpiritAvatar` trong Main.swf
chỉ là vỏ, gọi `train.map.player.HeroRole`/`PetRole`/`SpiritRole` của TownModule.

1. **Pet và các vật khác trong cảnh** (`MapMaster.sortDepth`): mọi `BaseRole` đang hiện (nhân vật, người chơi khác, pet,
   NPC, cổng dịch chuyển, quái…) nằm chung một lớp `s_act` và được sắp theo `inx = ty*100 + showInx`
   (`ty` là ô lưới theo trục dọc; `showInx`: NPC 9, mặc định 10, đang cưỡi thú 11, pet của mình 12, mình 13).
   Pet đi theo nên hay đứng thấp hơn nhân vật 1–2 ô, có `ty` lớn hơn và được vẽ sau, tức đè lên nhân vật.
2. **Linh thú** (quả cầu lửa, `SpiritRole`) không nằm trong `s_act` mà là con của chính nhân vật: `HeroRole.sp`.
   Constructor gốc `addChild(sp)` rồi `addChildAt(bodyPanel, 0)`, nên thứ tự con là
   `[bóng, bodyPanel (thân), headTag (tên), sp (linh thú)]`: linh thú luôn được vẽ trên thân và cả tên nhân vật.

## Sửa (vá TownModule, `ruffle/module-patches/TownModule/`, bản sao ở `patches/`)

- `train/map/player/BaseRole.as` `depthChange()`: nếu là `MyRole` hoặc `OthRole` (mình, người chơi khác, và các quái
  kế thừa `OthRole`) thì cộng thêm `100000000` vào `inx`. Nhân vật luôn nằm trên pet, NPC, cổng…; giữa các nhân vật với
  nhau vẫn sắp theo `ty` như cũ, giữa pet/NPC với nhau cũng vậy.
- `train/map/player/HeroRole.as` constructor: `addChildAt(sp, 0)` rồi `addChildAt(bodyPanel, 1)`, thứ tự con thành
  `[bóng, sp (linh thú), bodyPanel (thân), headTag (tên)]`. Linh thú luôn ở sau thân, tên nhân vật luôn ở trên.

Áp dụng cho cả nhân vật của người chơi khác (họ cũng là `OthRole` có `sp` riêng).

## Build và triển khai

```
sh ruffle/build_module_with_main.sh TownModule     # cần PY trỏ tới python 3 (máy này: wrapper gọi `py -3`)
```
- Gốc: `assets/T9NuoYa/assets/modules/TownModule.swf` md5 `a6eb0bd3…` (sao lưu `_backups/avatar-layering-20261210/`).
- Bản vá: `ruffle/patched/modules/TownModule.swf` md5 `67fd1789d77c08bc2767ca7a3fee1542`, chép vào
  `/home/pirate/www/T9NuoYa/assets/modules/` của vht-web và vht-logic (`rf/assets` là symlink tới đó).
  `curl http://localhost/T9NuoYa/rf/assets/modules/TownModule.swf | md5sum` khớp.
- Main.swf **không đổi** (vẫn `86322e09…`).
- Image Docker chỉ cần build lại nếu muốn có sẵn khi tạo container mới: thay
  `assets/T9NuoYa/assets/modules/TownModule.swf` gốc bằng bản trong `ruffle/patched/modules/`.

Người chơi chỉ cần tải lại trang (F5): trang Ruffle đã ép hỏi lại máy chủ cho `assets/modules/*.swf`.

## Kiểm chứng (2026-12-10)

tportal1 chưa mở thuyền/phòng pet (switch BOAT chưa bật) nên không ấp được pet: dùng trứng 110228 báo lỗi
`Can not get boat info before get task` (trứng gửi qua thư vẫn nằm trong túi tportal1). Vì vậy thử bằng tportal2
(uid 25602, đã hỏi các session khác): đặt pet 2 (King Bam bậc 10, tid 210710) làm pet đi theo bằng `pet.equip` qua CLI
khi tài khoản offline, vào game trong khung trình duyệt tích hợp, cho nhân vật đi lên để pet bám phía dưới.
`after-tportal2-pet.jpg`: nhân vật đứng trước pet (pet to, tóc tím) và trước NPC Angelika.
Thử xong đã thoát game và `pet.unequip` trả tportal2 về như cũ (`cur_pet` = 0).
Phần linh thú (`sp` dưới thân) chưa thử trên tài khoản thử vì không có tài khoản thử nào có linh thú; đã kiểm bằng FFDec
rằng TownModule mới có đúng thứ tự `addChildAt(sp,0)` / `addChildAt(bodyPanel,1)`.

## Pet phụ (copet, "神秘副宠")

Game **có** pet phụ, nhưng bản máy chủ này **không bao giờ** đưa pet phụ ra thành phố, nên nó không hiển thị.

- Máy chủ: module `rpcfw/module/copet/` (CoPet, CoPetLogic, MyCoPet, EnCoPet, CoPetDao), bảng `t_copet`. Một pet phụ được
  trang bị (`cur_pet`), chỉ số cộng vào nhân vật cùng pet chính (`hero/OtherHeroObj.class.php` ~185). Mở bằng switch
  `SwitchDef::COPET = 55`, cần phòng pet trên thuyền; ấp từ trứng có `petEggType` 0 (`bag/Bag.class.php` ~662).
  Có thêm sinh sản (`born`, `bornTwins`) và nuốt pet (`swallow`).
- Client (Main.swf): `game/data/pet/PetDeputyData.as` có `cur_show_copet`, `is_show_copet`. PetModule có nút
  Theo / Không theo cho cả hai loại pet và gửi `copet.setFollow(bool)` (`DeputyPetProxy`).
- Client (TownModule): `town/mvc/proxys/TownProxy.as` ~711–744 đã sẵn quy ước: một "sub player" có `pid > 100000` là
  pet phụ, đi theo xa hơn một bậc (`petDistance = 2`). `MapMaster.addPetRole` dựng pet đó như pet thường.
  Tức client đã hỗ trợ hai pet đi theo một nhân vật.
- Máy chủ chỉ gửi pet chính:
  - `city/City.class.php` ~144 (`userInfoForEnterTown`) chỉ gắn `petInfo` của pet chính.
  - `pet/PetLogic.class.php` ~305/321: trang bị / tháo pet chính gọi `RPCContext::addPet/delPet`
    (lcserver `addSubPlayer/delSubPlayer`). `copet/CoPetLogic::equip` không gọi gì cả.
  - `copet.setFollow`, `copet.setShowCoPetID`, `pet.setFollow`, `pet.setShowPetID` có trong danh sách cho phép
    (`conf/Framework.cfg.php` 304/363) nhưng không có mã (`ICoPet.class.php` 237–238 chỉ là chú thích): mã máy chủ
    (2013-03) cũ hơn client. Vì vậy nút Theo / Không theo trong bảng pet cũng không có tác dụng ở máy chủ.

**Đề xuất (chưa làm):**
1. `CoPetLogic::equip/unequip/sell/changeToEgg`: gọi `RPCContext::addPet(100000 + $petID, $tid, $name)` /
   `delPet(100000 + $oldID)` (cộng 100000 để khỏi trùng id với pet chính và khớp quy ước `pid > 100000` của client).
2. `City::enterTown`: sau `RPCContext::enterTown(...)`, nếu có pet phụ đang trang bị (và đang bật theo) thì `addPet` thêm nó.
3. Viết `copet.setFollow($bool)` (và `pet.setFollow`): lưu `is_show_copet`, thêm/bớt pet trong thành phố, trả
   `is_show_copet`/`cur_show_copet` trong `getUserPetInfo`.
4. Client: `MapMaster.addPetRole` gán `SceneVars.mypetId` cho pet nào thêm sau cùng; nên bỏ qua với `pid > 100000`.
5. Rủi ro cần thử trước: lcserver là binary; chưa biết nó có cho hai sub player cho một người chơi hay không,
   và `town.move` có nhận `pid > 100000` không.
