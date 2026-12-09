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
- CHƯA thử trong trình duyệt (hết lượt sử dụng).
