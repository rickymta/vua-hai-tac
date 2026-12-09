# Huyết chiến đến cùng (module `blood`)

## Nguyên nhân gốc
- Server `rpcfw/module/blood` chỉ là stub (2017): `create` tạo đội ở lcserver, `start()` rỗng, không có các hàm khác.
- Khi đội bấm Bắt đầu, lcserver gọi `copy_team_method` = `copy.groupAttack($teamList, 500001)`. 500001 không có trong
  GROUP_ARMY nên PHP lỗi `Undefined index:0 in BtstoreElement` (GroupBattleBase.class.php:130). Client không nhận gì.
- Thêm nữa: cả 1771 quái Huyết chiến trong CREATURES có hp = 0 nên battle server từ chối (`originHp is zero`).

## Sửa (bản gốc ở `_backups/blood-20261209/`)
- `Copy::groupAttack`: id 500001 chuyển sang `BloodLogic::onTeamStart` → đẩy `sc.blood.start`.
- Viết lại `Blood`/`IBlood`/`BloodLogic`, thêm `BloodDao` + bảng `t_blood` (`t_blood.sql`), cấu hình
  `BloodConfData.php` sinh từ blood*.xml của client (`gen_blood_conf.py`).
- Đủ các hàm client dùng: getInfo, create, join, autoReceiveScore, buyReceiveCount, ready, cancelReady, formation,
  changeFormation, change, enter, leave, getEnterInfo, serverRank, start, notify, enhanceAttr, enhanceAttrAll,
  buyFailCount, reChallenge, endBlood, receiveScore. Trạng thái đội ở memcache (`blood.team.<leader>`).
  Lưu ý: memcache trả `null` thành `false`, nên phải kiểm tra bằng `empty()`.
- Sao mỗi cửa = levelStars[độ khó] × judgeStars[đánh giá] + addStars. Máu quái = max(1000, công×25) × (1/1.3/1.6).
- Nhiệm vụ: `TaskNotify::operate(51)` một lần mỗi lượt cho mỗi thành viên (trong `blood.notify`).

## Kiểm thử
- CLI (uid 25602): onTeamStart → ready → formation → enter → getEnterInfo → start ×4 (thắng, 31 sao), enhanceAttr
  ở cửa 3, endBlood. Thành tích ghi vào t_blood.
- Trình duyệt (tportal2, localhost, 2026-12-10): Tạo đội → Khởi chiến → Trận hình (5 tướng) → Bố trận →
  Bắt đầu huyết chiến → cửa 1 độ khó Đơn giản: THẮNG, đánh giá S, sang "Thứ 2 cửa". Log: blood.create, ready,
  formation, enter, getEnterInfo, serverRank, start, notify đều `err:ok`, rpc.log.wf không có lỗi. Đã thoát game.

## Mất icon Huyết chiến (uid 25600)
- Client chỉ hiện icon khi công tắc `step50` đã mở (SpecialButtonMediator). Patch sắp xếp icon
  (`ruffle/patches/.../SpecialButtonModule.as`) vẫn có `bloodyBattleEnterBTN`, không phải nguyên nhân.
- btstore `SWITCH` gán type 50 cho nhiệm vụ 380001, nhiệm vụ này không tồn tại nên công tắc không bao giờ mở.
  Đã chuyển sang nhiệm vụ phụ 38106 "[Phụ]Huyết chiến đến cùng", trạng thái ACCEPT (3), bằng `fix_switch_blood.php`.
  md5 0e45eaa1… → ce505005…; sao lưu `_backups/blood-20261209/SWITCH.orig`; nạp lại php-fpm (USR2) một lần.
- Người chơi đã nhận 38106 sẽ được `fixSwitch()` mở công tắc khi đăng nhập lại (F5). Không cần build lại Main.swf.
- Các công tắc khác trỏ vào nhiệm vụ không tồn tại (52, 60, 62, 63): xem `docs/feature-switches/README.md`.

## Dữ liệu tài khoản thử tportal2 đã chỉnh để thử được
- Không có bến cảng (port 0): ngày mới `KitchenLogic::sellAll` gọi `Port::getPortExtendAttr(0)` → `user.userLogin`
  lỗi `config`, không vào được game. Đã gán cảng trung lập 7 bằng `Port::moveIntoPort` qua CLI.
  Lỗi gốc đã sửa (2026-12-10): `KitchenLogic::_sellBelly` khi cảng 0 dùng `PortDef::$PORT_ATTRS_DEFAULT` và hệ số
  `KitchenConf::LITTLE_WHITE_PERCENT`, giống `CaptainLogic::getSailBelly`. Bản gốc ở `_backups/kitchen-port0-20261210/`.
  Thử CLI: uid 25601 (cảng 0) tính được 6912 bạc, bằng uid 25600 (cảng 34) cùng món.
- Chưa chọn phe (group 0): blood.xml có `Group="2"` (chỉ "cùng phe") nên combobox Hạn chế rỗng và nút Tạo không làm gì.
  Đã gán phe 1 bằng `User::setGroup` qua CLI khi tài khoản offline.
