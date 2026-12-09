# Trứng thú cưng "sử dụng thất bại" và đổi tên Cat Viper → Nekomamushi (2026-12-09)

## Triệu chứng

Nhân vật Duyên (uid 25600, cấp 81–82) bấm Dùng 3 vật phẩm **Công tước Inuarashi**, **Vua Bam**, **Cat Viper**
ở túi đồ, game báo "sử dụng thất bại".

## Các vật phẩm

| id | tên client | loại server | cho thú cưng |
|---|---|---|---|
| 110228 | Công tước Inuarashi | 11 (trứng thú cưng, petEggType 1) | 200006 |
| 110229 | Vua Bam | 11 | 200007 |
| 110230 | Cat Viper → **Nekomamushi** | 11 | 200008 |
| 900011 / 900012 / 900013 | mảnh tương ứng (100 mảnh ghép 1 trứng) | 13 | — |

Tên lấy từ `itemconfig.xml` và `pet.xml` trong `xmls.txt`. Btstore `ITEMS` và `PET` ở server có đủ các id này.

## Nguyên nhân gốc

`rpc.log.wf` (vht-logic):

```
[20261209 23:39:57][WARNING][uid:25600][module/bag/Bag.class.php:483]invalid user level:81 not in [85, 201)!
```

Trong btstore `ITEMS`, 9 trứng thú cưng 110222–110230 có `use_info.use_req_user_level = [85, 201]`.
`Bag::useItem` (module/bag/Bag.class.php, dòng ~475) từ chối khi cấp người chơi < 85, trả `use_success=false`
mà không có lỗi RPC, nên client chỉ hiện "sử dụng thất bại". Client Việt hoá ghi `lvLimit="0"` cho cả 9 trứng này,
nên tooltip không cho biết có giới hạn cấp. 55 trứng khác có cấp 85 ở server thì client cũng ghi `lvLimit="85"`,
nên không đụng tới.

Chín trứng bị lệch: 110222 Ace, 110223 Chim hồng hạc, 110224 Rebecca, 110225 Dragon of the End, 110226 Vua hổ,
110227 Galot chân dài, 110228 Công tước Inuarashi, 110229 Vua Bam, 110230 Nekomamushi.

## Sửa

1. **btstore ITEMS**: đặt `use_req_user_level` của 9 trứng trên thành `[0, 201]` cho khớp client.
   Script chạy lại được: `fix_pet_egg_level.php` (chỉ đổi mục còn đúng `[85,201]`).
   md5 `3ac1ad9978c905b0a1a61533b8157454` → `2e338367259a6a35c58a502b31a0c5c2`, đã chép về
   `source/home/pirate/rpcfw/data/btstore/ITEMS`. Đã nạp lại php-fpm một lần (`kill -USR2 10`, 15:44 UTC).
2. **xmls.txt** (client): đổi tên bằng `rename_nekomamushi.py` (chỉ viết lại 2 mục zip, các mục khác giữ nguyên từng byte):
   - `itemconfig.xml` 110230: `name` "Cat Viper" → "Nekomamushi"; mô tả "Sau khi Dùng nhận được Cat Viper, …" → "… Nekomamushi, …"
   - `itemconfig.xml` 900013: "Mảnh Mèo Viper" → "Mảnh Nekomamushi"; mô tả → "Thu thập 100 mảnh Nekomamushi để tổng hợp thú cưng Nekomamushi"
   - `pet.xml` 200008: `name` "Cat Viper" → "Nekomamushi"

   md5 `1147769f6f9e6410f0918900bf914566` → `126e72c3740a1623abdd8547f5a72c41`, giống nhau ở repo
   (`assets/T9NuoYa/assets/xmls/xmls.txt`), vht-web và vht-logic (`/home/pirate/www/T9NuoYa/assets/xmls/xmls.txt`,
   chủ `pirate:pirate`, 755). Danh mục admin tự sinh lại (`admin/data/meta.json` client_md5 = md5 mới).

Bản gốc: `_backups/items-use-fail-20261209/` (`ITEMS.orig`, `xmls.txt.orig`).

## Kiểm chứng

`pet_egg_test.php` (CLI, chỉ chạy trên tài khoản offline, từ chối uid 25600) trên tportal2 (uid 25602, cấp 70):

- Gửi thư hệ thống (admin `MailSender`) có 110228, 110229, 110230 → mid 121708; `mail.fetchAllItems` nhận về túi.
- Dùng 110228 → `use_success=true`, có thú cưng 200006; dùng 110229 → có 200007.
- Dùng 110230 khi 2/2 ô thú cưng đã đầy → `use_success=false`, trứng **vẫn còn** trong túi.
  `pet.putInWarehouse(1)` rồi dùng lại → `use_success=true`, có 200008.

Với Duyên: log cho thấy người dùng đã tự dùng cả 3 trứng lúc 23:47 (giờ container) sau khi sửa, không còn cảnh báo cấp;
bảng `t_pet` của uid 25600 có 200006, 200007, 200008.

## Vì sao 3 pet không tiến hoá được (2026-12-10)

Bảng "Thông tin pet" hiện nút Tiến hóa cho mọi pet, nhưng khung Tiến hóa của Inuarashi để trống bên phải.
Log không có lần gọi `pet.evolution` nào, tức client tự chặn. Đây là dữ liệu gốc, không phải lỗi:

- Client `pet.xml`: 200000–200008 đều có `petUpID` = `maxId` = chính id đó (pet tiến hoá được như Hổ chiến 102410
  có `maxId="102435"`), và `pet_growup.xml` không có mục nào cho 2000xx.
- Server: `PET[200006..200008].evolution_id` trỏ về chính nó nhưng `PET_EVOLUTION` không có mục này
  (`PetLogic::evolution` sẽ báo "evolution is max"). 200005 có mục nhưng `after_evolution_id` = 200005.
  Không có template pet nào nối sau 200000–200008.
- Các pet này đã sẵn ở mức "cuối chuỗi": lĩnh ngộ ban đầu 200, tối đa 20 kỹ năng, kỹ năng lv 30, 8 sao,
  cao hơn bậc cuối của chuỗi tiến hoá thường (Hổ chiến bậc 26: lĩnh ngộ 45, 8 ô kỹ năng, 7 sao).

Muốn cho tiến hoá thì phải tạo template pet mới (server `PET`, `PET_EVOLUTION`, ánh xạ kỹ năng; client `pet.xml`,
`pet_growup.xml`), tức thêm nội dung mới chứ không phải sửa lỗi.

### Đã thêm chuỗi tiến hoá (2026-12-10, theo yêu cầu người dùng)

Mỗi pet 200000–200008 có thêm 60 bậc tiến hoá, mô phỏng chuỗi dài nhất của dữ liệu gốc
(pet 82 Cerberus·Ngục Tối → 108201 … 108260):

- id bậc s (1–60) của pet 2000k(k) = `210000 + k×100 + s`. Ví dụ Inuarashi 200006 → 210601 … 210660,
  King Bam 200007 → 210701 … 210760, Nekomamushi 200008 → 210801 … 210860. Bậc 0 là chính pet gốc.
- Bậc s cần điểm trưởng thành và cấp pet như bậc s của chuỗi pet 82: 1.600 / cấp 50 → 40.300 / cấp 195
  (tổng 1.257.000). Bảng đầy đủ: `pet_evolution_plan.json`.
- Mỗi lần tiến hoá: `grow_up_lv` +1 nên trần tư chất tăng 260 × hệ số (Inuarashi: +286 mỗi chỉ số,
  22.000 → 39.160 ở bậc 60); lĩnh ngộ ban đầu tăng theo chuỗi pet 82 (200 → 243, server cộng phần chênh
  vào điểm lĩnh ngộ còn lại). Tên, hình, kỹ năng, số ô kỹ năng, phẩm chất giữ như pet gốc.
- Server: `add_pet_evolution.php` thêm 540 template vào btstore `PET` và 549 dòng vào `PET_EVOLUTION`
  (bậc cuối có dòng với `after_evolution_id` 0). PET `5978a9b7…` → `b9053ed3…`,
  PET_EVOLUTION `b8de08e7…` → `9f05ef9c…`; chép về `source/`; nạp lại php-fpm lúc 22:11 UTC.
  Chỉ vht-logic chạy PHP nên chỉ sửa ở đó (các container khác mang bản btstore cũ, không dùng tới).
- Client: `add_pet_evolution_client.py <plan.json> <vào> <ra>` sửa `pet.xml` (maxId của pet gốc = bậc cuối,
  thêm 540 `<pet>` sao chép từ pet gốc với id/petUpID/maxId/base_comprehend mới) và `pet_growup.xml`
  (549 dòng). xmls.txt `126e72c3…` → `dedb50c5a84119b89700561f541a9664` ở repo, vht-web, vht-logic.
- Cả hai script chạy lại được và cho cùng kết quả. Bản gốc: `_backups/pet-evolution-20261210/`.

Lưu ý: dữ liệu gốc vốn lệch giữa client và server (ví dụ bậc 108259 client ghi cần 79.400, server 40.300;
pet gốc 2000xx client ghi 20 ô kỹ năng, kỹ năng lv 30, server `skill_limit` 12, `limit_lv` 13). Chuỗi mới
dùng một bảng cho cả hai bên; các chỗ lệch có sẵn không sửa.

Phát hiện phụ: Onimaru Vệ Hồ (72, 120001–120060) có trong `pet.xml` của client nhưng server `PET` không có.

## Đồng bộ pet 8 sao theo client, thêm Onimaru Vệ Hồ ở server (2026-12-10)

Theo yêu cầu người dùng. `pets_from_client.py <xmls.txt> server_ids_before_sync.json <spec.json>` trích dữ liệu client
(`pets_client_spec.json`), `sync_pets_with_client.php <btstore> <spec.json>` ghi vào btstore. Chạy lại được.

- **Pet 8 sao** (client `quality="8"` mà server có: 610 template = chuỗi Cerberus·Ngục Tối 82/108201–108260,
  9 pet 200000–200008 và 540 bậc tiến hoá thêm ở trên): mọi chỉ số lấy theo client — số ô kỹ năng
  (`skill_limit` 12 → 18–20), cấp kỹ năng tối đa (`limit_lv` 13 → 28–30), ô ban đầu (1 → 2), lĩnh ngộ,
  tư chất cơ bản/tăng trưởng, hệ số tư chất, giá bán, kỹ năng có thể lĩnh ngộ, thức ăn cường hoá… (2455 trường).
  Có chỗ client **thấp hơn** server: Ace/Doflamingo lĩnh ngộ 200 → 180 và tư chất cơ bản 20000 → 18000, Rebecca → 190/19000;
  Cerberus giá bán 25000 → 20000, kỹ năng tối đa 12 → 10, hệ số thể chất 11000 → 9000 (tư chất tăng trưởng 260 → 390).
  Mảng trọng số lĩnh ngộ (`skill_lv_up_weight` theo cấp kỹ năng, `skill_num_plus_weight` theo số ô) nới bằng phần tử cuối
  để đủ cho giới hạn mới (trước đây chỉ có 14 phần tử).
  Giữ của server: `quality` 7 (client hiện 8 sao; server tra `PET_REPRODUCE[tổng phẩm chất 2 pet]`, bảng chỉ tới 14,
  lên 8 thì sinh sản với pet này sẽ lỗi), `evolution_id` (server đánh số dòng tiến hoá riêng), tên.
- **Kỹ năng pet** (`PET_SKILL`, theo `pet_skill.xml`): thêm 4014–4022 (Bất Lão … Ấn Phong, chưa có ở server) và đổi
  1090, 1095, 140000–140004, 140007, 4011–4013 theo client. 4011–4013 là kỹ năng dùng chung nên pet khác có chúng cũng đổi.
- **Onimaru Vệ Hồ**: 61 template (72, 120001–120060) đầy đủ theo client (7 sao, kỹ năng thiên phú 1095 Họa Nhan,
  5 → 20 ô kỹ năng, cấp kỹ năng tối đa 20, hệ số tư chất 35000), 60 dòng `PET_EVOLUTION` theo `pet_growup.xml`
  (72 và 120001 cùng dùng dòng 120001 như client), trứng `ITEMS` 1300005 (trứng pet, cần cấp 85 như client `lvLimit`).
- md5: PET `b9053ed3…` → `27cd0dbd2c1da3000ac9d2e422ded8cc`, PET_EVOLUTION `9f05ef9c…` → `1958f9693e688573f2343222b1d672d5`,
  PET_SKILL `7c71a28e…` → `3d7adefc490eda38a623d7d62d939bd3`, ITEMS `2e338367…` → `68418f79d7fe44cfafda5b77ded1f33a`.
  Đã chép về `source/`, nạp lại php-fpm 22:19 UTC. Bản gốc: `_backups/pets-sync-client-20261210/`. Client không đổi.
- Kiểm chứng (`pet_egg_test.php` trên tportal2, cấp 70, offline):
  - `boost` + `evolve` King Bam: 200007 → 210701 … 210710 (10 lần), trần tư chất 22.000 → 24.860, lĩnh ngộ +9 ở bậc 10,
    lần thứ 11 bị chặn (bậc cần cấp 75).
  - `understand` 200 lần trên pet đó: 16 kỹ năng, cấp kỹ năng tới 19 (vượt mức 12 ô / cấp 13 cũ), không lỗi.
  - Trứng 1300005 gửi thư, nhận về túi, dùng ở cấp 70 → bị từ chối (cần cấp 85 như client).
    Nở trực tiếp 72 → được; tiến hoá 72 → 120002 … 120011 (10 lần), trần tư chất +910 mỗi bậc (0 × … + 260 × 3,5).
- Không đụng: `PET_SKILL_UP` (nâng thiên phú) chỉ có cho tid gốc, kể cả trong dữ liệu gốc (82 có, 108201 không),
  nên pet đã tiến hoá không nâng thiên phú được.

## Thêm 204 pet chỉ có ở client (2026-12-10)

Cùng hai script; `server_ids_before_sync.json` là danh sách id PET/ITEMS/PET_EVOLUTION server có trước hai lần đồng bộ,
nên pet "mới" (`_new` trong spec) luôn là cùng một tập và script chạy lại cho cùng kết quả (đã thử: chạy từ bản gốc
hay từ bản hiện tại cho cùng nội dung). Pet 8 sao và Onimaru không đổi gì ở lần này.

- **Dực Long Ancalagon** (71, 110001–110060): client 8 sao, server lưu 7; 60 dòng `PET_EVOLUTION` 110001–110060
  theo `pet_growup.xml`; trứng 1300002 (cấp 85).
- **141 "Pet dự bị 56…198"** (79–81, 84–221, 4–5 sao): trứng 110080–110221 server đã có sẵn nhưng 110100–110221
  trỏ tới pet server không có, nên dùng trứng sẽ lỗi; nay có pet. `petUpID` 108000 (79, 80) tiến hoá vào chuỗi
  Mini Franky như client; các `petUpID` khác không có dòng ở `pet_growup.xml` của cả client nên không tiến hoá được
  (giống 78 pet sẵn có của server). Trứng khớp client: 102 trứng không ghi `petEggType` (= 0) nở thành pet phụ.
- **Đại Địa Thiểm Trư** (300040), **Carrot Nguyệt Sư** (300041): pet phụ 7 sao, trứng 1300003/1300004 (`petEggType` 0, cấp 85).
- Kỹ năng: thêm 140015, 140039; 1094 (thiên phú Ancalagon) đổi theo client. Mảng trọng số lĩnh ngộ của pet mới lấy
  của pet cùng phẩm chất đầu tiên của server (7 sao: 200006), cắt/nới đúng giới hạn (ít nhất 14).
- Sau lần này `pet.xml` không còn pet nào server thiếu (server vẫn có 60 pet client không có).
- md5: PET `3189e6aa20485ee137c812d8127a8c37`, PET_EVOLUTION `a799349ddc2e9ef7480e74ff4c2ba5cd`,
  PET_SKILL `d7b908fee2ca6619ace6cd8ef12c8eca`, ITEMS `cc765ecc5a7d5b42690edce8c9f243c2`; nạp lại php-fpm 22:31 UTC.
  Bản trước: `_backups/pets-add-missing-20261210/`.
- Kiểm chứng (tportal2, cấp 70): nở 71 → tiến hoá 110002, 110003 … tới bậc cần cấp 75, lĩnh ngộ 100 lần không lỗi;
  nở 80 → tiến hoá 108001, 108002; nở 100 → tiến hoá bị từ chối (không có dòng tiến hoá), lĩnh ngộ được;
  nở pet phụ 300040, 300041 → được, cùng dạng với pet phụ 300001 sẵn có.

## Thêm 60 pet chỉ có ở server vào client (2026-12-10)

60 pet đó là chuỗi tiến hoá của pet 83: server có 83 (桃红蜂) tiến hoá 108300 → 108301 → … → 108360, còn client có 83
là "Pet dự bị 60" với `petUpID` 108300, `maxId` 108335 nhưng không có pet bậc nào và không có dòng `pet_growup` nào,
nên cửa sổ tiến hoá của nó trống. `add_server_pets_client.py server_pet83_chain.json <xmls.txt> <xmls.txt mới>`
(dữ liệu server lấy từ btstore PET/PET_EVOLUTION, lưu trong `server_pet83_chain.json`; chạy lại được):

- `pet.xml`: pet 83 lấy chỉ số theo server (giá bán 12500 → 15000, lĩnh ngộ 20 → 21, tư chất tăng trưởng 200 → 240,
  hệ số sức/nhanh/trí 10000 → 11000, thức ăn cường hoá…; đây là pet 6 sao duy nhất còn lệch), `maxId` = 108360;
  thêm 108301–108360 (6 sao tới 108314, 7 sao từ 108315; ô kỹ năng 6 → 10; lĩnh ngộ 21 → 64) theo server.
  Tên, hình (xiongmao), mô tả giữ như pet 83 của client: hình `taohongfeng.png` của server chỉ có ở `itemSmall`,
  không có trong `petIcon`.
- Bậc cuối 108360: server ghi `evolution_id` 108360 nhưng không có dòng `PET_EVOLUTION` nên server không cho tiến hoá;
  client ghi `petUpID` 0 để báo không tiến hoá được thay vì mở cửa sổ trống (chỗ lệch duy nhất có chủ đích).
- `pet_growup.xml`: 60 dòng 108300–108359 theo `PET_EVOLUTION` của server.
- `add_pet_evolution_client.py`: tách phần ghi zip thành `rewrite_zip()` để dùng chung; chạy lại trên bản gốc vẫn ra
  đúng dedb50c5….
- xmls.txt `dedb50c5…` → `e07c30a5e954216ca53a2d8938031bba` (repo `assets/`, vht-web, vht-logic; chủ pirate:pirate 755).
  Bản trước: `_backups/pets-server-to-client-20261210/`. Server phát đúng bản mới (chỉ `discount_activity.xml` do PHP
  sinh lúc phát). So khớp lại: client và server giờ có cùng tập pet; ngoài 108360 chỉ còn lệch phẩm chất 8/7 và
  `petUpID` của pet 82 như đã ghi ở trên.

## Đổi tên pet 83 và chuỗi tiến hoá thành "Ong Hồng Đào" (2026-12-10)

- Client (`rename_pet83.py`): `pet.xml` tên của 83 và 108301–108360 ("Pet dự bị 60" → "Ong Hồng Đào");
  `itemconfig.xml` trứng 110083: tên và hai chỗ "Pet dự bị60" trong mô tả.
  xmls.txt `e07c30a5…` → `d6b2cfc4effc1ff9a9443f9b53dc6c46` (repo `assets/`, vht-web, vht-logic).
- Server (`rename_pet83.php`): `PET` t_name/name của 61 pet đó ("桃红蜂" → "Ong Hồng Đào");
  PET `3189e6aa…` → `1a717636b810673a7e03f8a8e833fdfe`, đã chép về `source/`, nạp lại php-fpm 22:43 UTC.
- Bản trước: `_backups/pet83-rename-20261210/`. Cả hai script chạy lại không đổi thêm.
- Mô tả (theo yêu cầu, cùng hai script): thay câu gấu trúc ("Gấu trúc đến từ Phương Đông, tên Panda…") ở `description`
  của 61 pet và trong mô tả trứng 110083 bằng bản dịch mô tả gốc của server ("生活在格林比特的特殊蜂…"):
  "Loài ong đặc biệt sống ở Greenbit, trông giống kiến nhưng biết bay. Cũng là một trong những phương tiện đi lại
  của người dân vương quốc Tontatta." Server `PET` detail cũng ghi câu đó.
  xmls.txt `d6b2cfc4…` → `ef239ce887ffcc938e85e5423944a9d0`; PET `1a717636…` → `9fdcf87b97247507fb0fd183b2b728e6`,
  nạp lại php-fpm 22:47 UTC. Bản trước: `_backups/pet83-desc-20261210/`.
- Nguồn gốc (`petHome`, chỉ có ở client): 61 pet đó "Đến từ vùng núi tuyết xa xôi" → "Đến từ đảo Greenbit"
  (cùng `rename_pet83.py`). xmls.txt `ef239ce8…` → `bc294361fa0b171dda4e92f06ec12833`; server không đổi.
  Bản trước: `_backups/pet83-home-20261210/`.
- Hình (theo yêu cầu): `icon` của 61 pet `xiongmao.png` → `taohongfeng.png` (ảnh ong hồng, đúng `img_1` của server),
  `itemSmall` của trứng 110083 → `itemSmall/taohongfeng.png`. Client chỉ có ảnh này ở `bitmaps/itemSmall/`; đã chép thành
  `bitmaps/petIcon/taohongfeng.png` (48×48, như `onimaru.png`) ở repo `assets/`, vht-web, vht-logic.
  xmls.txt `bc294361…` → `42ab4fb4558a0f6f1d30e166ebedf0a2`. Bản trước: `_backups/pet83-icon-20261210/`.
- Mô hình thân pet (theo yêu cầu): `action_tempID` 5003 (gấu trúc) → 246 cho 61 pet (cùng `rename_pet83.py`).
  Client tải thân pet từ `tz/body/body%04d_{0,1}.tz.txt` (`UrlManager.getBodyUrl`, id đệm 4 chữ số), và đã có sẵn
  `body0246_0/1/4` (con ong hồng). 246 là `act_id` của server; 2865 pet có `action_tempID` client = `act_id` server,
  Cerberus dùng 245 ở cả hai bên. xmls.txt `42ab4fb4…` → `99b2aef42a0be9f8b5922362536cea85`.
  Bản trước: `_backups/pet83-body-20261210/`.
  Đã xem trong game (tportal2, nở pet 83 bằng `pet_egg_test.php hatch 83`): ở Đảo Trân Thú và trong khung
  "Thông tin pet" đều là con ong hồng tên "Ong Hồng Đào". Lần vào đầu có một thông báo "Kết nối bị ngắt" khi mở
  Đảo Trân Thú; log server không có lỗi nào của 25602, tải lại thì không lặp lại.
- Ảnh lớn của trứng 110083 (theo yêu cầu): `itemBig/10006.jpg` (lọ thuốc dùng chung) → `itemBig/taohongfeng.png`.
  Client không có ảnh ong lớn (`swfs/npcHeads/246.swf` là một nhân vật khác), nên ảnh này là ảnh ong 48px phóng lên
  96px (Lanczos) giữa nền trong suốt 100×100; đã thêm ở repo `assets/`, vht-web, vht-logic (md5 `e2e8fe2d…`).
  xmls.txt `99b2aef4…` → `4b87fd681880e2a75e9e9842c4520f9e`. Bản trước: `_backups/pet83-eggbig-20261210/`.

## Lưu ý

- "Sử dụng thất bại" với trứng thú cưng còn xảy ra khi **hết ô thú cưng** (`pet_slots` ≤ số thú cưng ngoài kho):
  cất bớt vào kho thú cưng hoặc mở thêm ô rồi dùng lại. Trứng không mất.
- Tên trong client chỉ đổi sau khi tải lại trang game (F5) để client đọc `xmls.txt` mới.
