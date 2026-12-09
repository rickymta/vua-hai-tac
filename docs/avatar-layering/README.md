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
- Bản vá: `ruffle/patched/modules/TownModule.swf` md5 `65ea5b57e97a63e97f6d9a91191bd7ea` (gồm cả tên pet tiếng Việt
  ở phần pet phụ bên dưới; bản chỉ có sắp lớp là `67fd1789…`, lưu ở `_backups/avatar-layering-20261210/`), chép vào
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

## Làm pet phụ hiện trong thành phố (2026-12-10, theo yêu cầu "Làm pet phụ")

**lcserver hỗ trợ sẵn.** Đọc mã máy của `CTownCommand::doAddSubPlayer`: mỗi người chơi giữ mảng `arrPid`; hàm duyệt mảng,
chỉ báo "subPlayer:%d for user:%lu already exists" khi trùng đúng pid. Vậy một người chơi có thể có nhiều sub player.

**Máy chủ (rpcfw, vht-logic + `source/`; không cần nạp lại php-fpm):**
- Mới `module/pet/PetFollow.class.php` (+ `petfollow` trong `def/Classes.def.php`) và bảng `t_pet_follow`
  (`t_pet_follow.sql`, đã tạo trong `pirate20002`): cờ `is_show_pet` / `is_show_copet`. Không có dòng = cả hai đều theo.
- Pet phụ là sub player với **pid = 100000 + id pet phụ** (khớp quy ước `pid > 100000` của client).
- `MyCoPet::changeCurPet` gọi `PetFollow::onCoPetChanged`: bỏ con cũ (`delPet`) và thêm con mới (`addPet`) nếu đang bật theo.
  Bao gồm trang bị, tháo, bán, đổi thành trứng.
- `City::enterTown`, `Boss`, `AbyssCopy`, `GuildLogic` (mọi chỗ gọi `RPCContext::enterTown`): gọi thêm
  `PetFollow::addCoPetToTown()` để pet phụ đi theo khi vào thành phố.
- Viết `copet.setFollow(bool)` và `pet.setFollow(bool)` (trước chỉ có tên trong `Framework.cfg`). Chỉ gửi add/del cho
  lcserver khi cờ thật sự đổi. `copet.getUserPetInfo` / `pet.getUserPetInfo` trả thêm `is_show_copet` / `is_show_pet`,
  nên cửa sổ "Cài đặt đem Pet" (Đảo Trân Thú → nút đầu tiên) hiện đúng trạng thái.
- Pet chính: `PetLogic::equip` và `City::userInfoForEnterTown` chỉ gửi pet chính khi `is_show_pet` = 1.
- Sao lưu bản trong container trước khi sửa: `_backups/avatar-layering-20261210/rpcfw/`.

**Client (TownModule, `patches/.../PetRole.as`):** `PetRole.initPet` lấy tên theo `pet.xml` (tiếng Việt) thay cho tên
btstore máy chủ gửi (tiếng Trung, vd. "地狱犬" → "Cerberus"). Áp dụng cho cả pet chính. Client sẵn có phần còn lại
(`TownProxy`: `pid > 100000` → `petDistance = 2`; `MapMaster.addPetRole` dựng `MyPetRole` đi theo).
Lần đầu tôi vá thẳng `TownProxy` thì trong lần thử không thấy nhân vật (có thể chỉ do cửa sổ túi đồ che), nên đổi sang
vá `PetRole` cho chắc. `TownProxy` giữ nguyên bản gốc.

**Kiểm chứng (tportal2, đã hỏi các session khác):** trang bị pet phụ Cerberus (300001) và pet chính King Bam qua CLI khi
offline, vào game:
- `copet-two-pets.jpg`: cả hai pet đi theo, pet phụ đi sau pet chính, tên tiếng Việt, nhân vật đứng trước.
- `copet-follow-window.jpg`: cửa sổ "Cài đặt đem Pet" đọc đúng cờ từ máy chủ.
- Chọn "Ko đem theo" cho pet phụ → `t_pet_follow` (1, 0), log lcserver `delSubPlayer`, pet phụ biến khỏi thành phố
  (`copet-hidden.jpg`). Chọn lại "Đem theo" → pet phụ quay lại.
- Thử xong: thoát game, tháo cả hai pet (tportal2 `cur_pet` = 0 như cũ). Dòng `t_pet_follow` của 25602 = (1, 1).

**Còn lại / lưu ý:**
- `pet.setShowPetID` / `copet.setShowCoPetID`: đã làm sau, xem mục "Phòng pet" bên dưới.
- Người chơi đang online cần tải lại trang (F5) để nhận TownModule mới. Phía máy chủ có hiệu lực ngay, nhưng pet phụ
  chỉ hiện sau lần vào thành phố kế tiếp hoặc khi trang bị lại.

## Đề xuất ban đầu (đã làm theo, giữ để tham khảo)

1. `CoPetLogic::equip/unequip/sell/changeToEgg`: gọi `RPCContext::addPet(100000 + $petID, $tid, $name)` /
   `delPet(100000 + $oldID)` (cộng 100000 để khỏi trùng id với pet chính và khớp quy ước `pid > 100000` của client).
2. `City::enterTown`: sau `RPCContext::enterTown(...)`, nếu có pet phụ đang trang bị (và đang bật theo) thì `addPet` thêm nó.
3. Viết `copet.setFollow($bool)` (và `pet.setFollow`): lưu `is_show_copet`, thêm/bớt pet trong thành phố, trả
   `is_show_copet`/`cur_show_copet` trong `getUserPetInfo`.
4. Client: `MapMaster.addPetRole` gán `SceneVars.mypetId` cho pet nào thêm sau cùng; nên bỏ qua với `pid > 100000`.
5. Rủi ro cần thử trước: lcserver là binary; chưa biết nó có cho hai sub player cho một người chơi hay không,
   và `town.move` có nhận `pid > 100000` không.

## Sửa lỗi nuốt pet phụ đang trang bị (2026-12-10)

`MyCoPet::swallow` / `swallowAll` ở máy chủ không kiểm gì, còn client thì có:
- Nuốt một con (`PetSwallowPane`): client chặn pet đang trang bị ("deputyPet.39") và pet đã khoá.
  Máy chủ không chặn, nên gọi thẳng API sẽ xoá pet phụ đang trang bị mà `cur_pet` vẫn trỏ tới nó.
- Nuốt tất cả (`PetSwallMediator`): client chỉ tính pet **cấp 1**, không khoá, **không phải pet đang trang bị**,
  phẩm chất thấp hơn. Máy chủ chỉ xét "không khoá + phẩm chất thấp hơn", nên xoá cả pet đang trang bị và pet đã lên cấp
  mà client vẫn hiển thị (tải lại game là mất).

Sửa (`module/copet/MyCoPet.class.php`, vht-logic + `source/`, bản trước: `_backups/avatar-layering-20261210/rpcfw/module/copet/MyCoPet.class.php.before-swallow`):
- `swallow($petID, $swallowed)`: báo lỗi (`fake`) nếu một trong hai pet không tồn tại, nếu hai id trùng nhau,
  hoặc nếu pet bị nuốt đang trang bị hay đã khoá.
- `swallowAll($petID)`: báo lỗi nếu `$petID` không tồn tại; chỉ nuốt pet khác chính nó, không trang bị, cấp 1,
  không khoá, phẩm chất thấp hơn (đúng điều kiện client).

Dữ liệu hiện có: quét `t_copet` (21 dòng) không có `cur_pet` nào trỏ tới pet đã mất, nên không cần sửa dữ liệu.

Kiểm chứng bằng CLI trên tportal2 (offline, chỉ trong bộ nhớ, không gọi `save`; DB sau đó vẫn `cur=0`, pet 1,2,3):
- Trang bị pet 3: `swallow(1,3)`, `swallow(1,1)`, `swallow(1,99)` đều bị từ chối. `swallowAll(2)` bỏ qua pet 3
  (phẩm chất 6 < 7, cấp 1, nhưng đang trang bị).
- Tháo pet: `swallowAll(2)` nuốt pet 3, pet 2 lên cấp 3, như trước.

## Phòng pet: bộ sưu tập và "hiển thị hình tượng" (2026-12-10)

Phòng pet trên thuyền (PetRoomModule) có ba nút dùng máy chủ, và ở bản gốc cả ba đều là hàm rỗng trả về `null`:
- `pet/copet.getUserPetCollectionInfo`: cho biết đã sưu tầm những pet nào.
- `pet.setShowPetID` / `copet.setShowCoPetID`: nút "Tiến hành hiển thị hình tượng Pet đã chọn" ở mỗi ô.
- `getPrize`: lĩnh thưởng sưu tầm.

Nút hình tượng chỉ bật với pet có trong bộ sưu tập (`PetBtnUI`: `hasPetIndex != -1`), nên phải làm bộ sưu tập trước.
Ngoài phòng pet, client không dùng `cur_show_pet` / `cur_show_copet` ở đâu khác. Vậy "hình tượng" chỉ có tác dụng ở
phía máy chủ: đó là tid gửi cho lcserver, tức hình dạng của pet đi theo trong thành phố.

Máy chủ (vht-logic + `source/`; bản trong container trước khi sửa ở `_backups/avatar-layering-20261210/rpcfw-before-room/`):
- Mới `module/pet/PetRoom.class.php` (+ `petroom` trong `def/Classes.def.php`) và bảng `t_pet_room`
  (`t_pet_room.sql`, đã tạo trong `pirate20002`). Bảng giữ `cur_show_pet`, `cur_show_copet` và `va_room`
  (`pet` / `copet` = các tid đã từng có).
- `getUserPetCollectionInfo` trả `{ids: [tid...], prized: []}`. Danh sách là những gì đã lưu, gộp thêm mọi pet đang có
  (kể cả trong kho) mỗi lần đọc. Pet đã mất trước khi có bảng này thì không còn dấu vết nên không được tính.
- `setShowPetID(tid)` / `setShowCoPetID(tid)`: tid phải có trong bộ sưu tập và đúng loại (> 30000 là pet phụ, như
  client); 0 = bỏ chọn. Pet đang đi theo được gửi lại ngay với hình dạng mới (`delPet` rồi `addPet` cùng pid).
- Mọi chỗ gửi pet cho lcserver đều theo hình tượng đã chọn: `City::userInfoForEnterTown`, `PetLogic::equip`,
  `PetFollow` (bật theo, vào thành phố, đổi pet phụ).
- `getUserPetInfo` trả thêm `cur_show_pet` / `cur_show_copet`, để nút hiện đúng trạng thái khi mở phòng pet.
- `getPrize` trả `'err'` (chưa làm thưởng sưu tầm). Trước đây hàm trả `null` làm client lỗi khi đọc `data.bag`;
  giờ client chỉ bỏ qua.

**Trạng thái phòng pet (06:00, 2026-12-10): đã triển khai, CHƯA kiểm chứng trong game.** tportal2 đang được session khác
dùng; tportal1 chưa có thuyền (thử bằng CLI trên 25601 dừng ở `MyBoat::getCurBoatInfo`). Cần thử: mở phòng pet,
bấm hình tượng cho một pet chính / pet phụ, xem pet đi theo đổi hình dạng trong thành phố.

## Nâng cấp thiên phú pet chính / pet phụ (2026-12-10, dở dang)

Báo lỗi: cả hai cửa sổ "Thiên Phú" bấm Nâng cấp không được (uid 25600).

**Pet phụ: đã sửa phía máy chủ.** `rpc.log.wf` ghi: `key() expects parameter 1 to be array, object given` ở
`CoPetLogic.class.php` dòng 996. Hàm `upTalentSkill` gọi `key()` lên `PET_SKILL_UP[...]['item_need']`, là object
btstore chứ không phải mảng. Bản gốc còn có dấu `;` thừa sau `if (deleteItembyTemplateID(...)==true);`, nên khối
nâng cấp chạy cả khi không trừ được vật phẩm.
- Sửa ở cả `CoPetLogic::upTalentSkill` và `PetLogic::upTalentSkill`:
  - đổi `item_need` sang mảng (`toArray()`);
  - báo lỗi (`fake`) khi không có cấp kế tiếp hoặc không trừ được vật phẩm.
- Tỉ lệ thành công và cách tăng cấp giữ như cũ: `(success + fail × số lần thất bại) / 100`, so với `rand(0,100)`.
- Bản trong container trước khi sửa: `_backups/avatar-layering-20261210/rpcfw-before-talent/`.
- **Chưa thử trong game.**

**Pet chính: chưa sửa, do thiếu dữ liệu.** Pet chính của 25600 là tid `210616`, talent_lv 1. Btstore `PET[210616]`
không có tên, và `PET_SKILL_UP` không có khoá 21xxxx nào: chỉ có 40 tid pet chính gốc (2…83) và pet phụ 300001–300038.
Vì vậy cột "cấp kế tiếp" trống; client có lẽ cũng thiếu bảng tương ứng (chưa kiểm). Có thể tid 21xxxx là pet tiến hoá
mới thêm vào btstore PET/PET_EVOLUTION (session items, 22:19 UTC).
Hướng làm tiếp, chưa quyết:
- lấy bảng thiên phú theo tid gốc của pet tiến hoá (tra `PET_EVOLUTION`);
- hoặc bổ sung `PET_SKILL_UP` cho 21xxxx, cả ở btstore lẫn xml client.

### Thiên phú pet chính theo tid gốc: không có dữ liệu (06:01, 2026-12-10)

Client (`PetNatureSkillWin.setData`) không tra bảng thiên phú theo tid mà theo `pet.xml @modelId`:
`XmlManager.pet_skill_up[petData.petModel]`.
- Pet 210616 là "Inuarashi" ("Nạp tiền tặng thú cưng độc quyền", quality 8). Nó thuộc dòng 200006 và 210601–210660,
  tất cả cùng `modelId="200006"` và cùng thiên phú `140006` "Nhiếp hồn đoạt phách".
- `pet_skill_up.xml` của client (78 petId) và `PET_SKILL_UP` của máy chủ đều không có 200006 hay 2106xx.
- `pet_skill.xml` chỉ có một id mang tên "Nhiếp hồn đoạt phách" (140006), tức không có skill cấp 2 trở lên.

Kết luận: dòng pet này không có "tid gốc" nào để lấy bảng thiên phú. Thiên phú của nó trong dữ liệu chỉ có cấp 1,
nên không thể sửa bằng cách đổi khoá tra cứu.
- Cột phải trống vì `skillUP` là `undefined`: client lỗi giữa chừng trong `setData`, không phải do E4X dưới Ruffle.
- Máy chủ (sau bản sửa ở trên) báo `fake` khi bấm Nâng cấp vì không có cấp kế tiếp. Trước đó thì lỗi PHP.
- Hai cách làm tiếp, cần người dùng chọn:
  1. vá PetModule cho client hiện "đã đạt cấp tối đa" khi không có bảng thiên phú;
  2. tự tạo bảng thiên phú và skill cấp 2+ cho 140006, phải bịa chỉ số vì dữ liệu gốc không có.

### Tự tạo bảng thiên phú cho dòng Inuarashi (06:05, 2026-12-10, người dùng chọn "Tự tạo bảng")

**Mẫu:** pet 8 sao số 82 (thiên phú 1090), 10 cấp.
- Skill của mẫu: mỗi cấp tăng thêm khoảng 10% giá trị cấp 1; cấp 10 ≈ ×1,9.
- Vật phẩm tiêu và tỉ lệ thành công theo btstore của mẫu:
  - cấp 2: 120021 × 3, tỉ lệ 2500 + 1875 × số lần thất bại;
  - …
  - cấp 9–10: 120025 × 3, tỉ lệ 500 + 475 × số lần thất bại.
- Client của mẫu ghi ×6 vật phẩm nhưng máy chủ chỉ trừ ×3. Bảng mới dùng ×3 ở cả hai phía cho khớp.

**Dữ liệu thêm:**
- Kỹ năng mới `141006, 142006, …, 149006` (cấp 2–10, id = 140006 + (cấp − 1) × 1000, chưa id nào dùng):
  - cùng 17 thuộc tính với 140006, giá trị = cấp 1 × (1 + 0,1 × (cấp − 1));
  - ví dụ VCông 4500 → 4950 (cấp 2) → 8550 (cấp 10).
- Máy chủ, `source/home/pirate/rpcfw/data/btstore/`:
  - `PET_SKILL`: thêm 9 kỹ năng, md5 `23b8ae99…`;
  - `PET_SKILL_UP`: thêm cấp 2–10 cho cả 61 tid `200006, 210601…210660`, md5 `2ddbb042…`.
    Máy chủ tra bảng theo tid, còn client tra theo modelId.
- Client: `assets/T9NuoYa/assets/xmls/xmls.txt` md5 `dd14d18a…`, dựng từ `38f7843a…`.
  - `pet_skill.xml`: thêm 9 dòng sau 140006.
  - `pet_skill_up.xml`: thêm `petId="200006"`, chép dòng của pet 82, giữ nguyên `limit_n` (60…140) và
    `evolutionLevel_n` (6…38), chỉ đổi id kỹ năng và vật phẩm tiêu.
- Bản trước khi sửa: `_backups/avatar-layering-20261210/talent-data/`. Đọc/ghi btstore (PHP serialize) bằng `server/phps.py`.
- Đã triển khai vào vht-logic và vht-web, php-fpm nạp lại một lần (USR2). Đã kiểm tra `PET_SKILL_UP[210616][2]` và
  `PET_SKILL[149006]` đọc đúng; `/T9NuoYa/rf/assets/xmls/xmls.txt` trả về `dd14d18a…`.

**Lưu ý (lỗi sẵn có, chưa sửa):** `MyPet::calculateAllAttr` chỉ dùng `innate_skill_id` × `innate_skill_lv` của btstore
PET, không đọc `talent_lv`. Vậy với mọi pet chính, lên cấp thiên phú chỉ đổi số cấp và phần hiển thị ở client;
chỉ số chiến đấu tính ở máy chủ không đổi theo. Pet phụ chưa kiểm.

**Chưa thử trong game:** chưa thử nâng cấp thật trên tài khoản thử (25600 là tài khoản của người dùng, không dùng để thử).
Người dùng cần F5 để tải xmls.txt mới.
