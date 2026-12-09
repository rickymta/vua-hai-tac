# Cống hiến công hội: 3 lần vàng/ngày, hạn mức Beri x10 (2026-12-09)

Yêu cầu: "Chức năng cống hiến cho công hội mỗi ngày được 3 lần và tăng hạn mức lên gấp 10, reset luôn số lượt của ngày hôm nay trên toàn server localhost".

## Gốc
- Cống hiến vàng (`guild.contributeGold`): 1 lần/ngày, chặn bằng cột `t_guild_member.last_gold_time` (ngày tính từ 4:00). Client (`UnionModule`, `MyUnionView.setGoldDonate`) cũng làm xám nút theo đúng cột này, và sau mỗi lần cống hiến thì đọc lại thông tin thành viên.
- Cống hiến Beri (`guild.contributeBelly`): tối đa `cấp × 250` Beri/ngày (`GuildLogic::getMaxBellyPerDay`), client dùng `Environment.MEMBER_GUILD_DAY_DEVELOP_BASEVALUE = 250`.

## Sửa
- Server `rpcfw/module/guild/GuildLogic.class.php` (bản gốc `_backups/guild-donate-20261209/`):
  - `VHT_GOLD_TIMES_PER_DAY = 3`. Số lần trong ngày lưu ở `va_info` của thành viên (`vht_gold_num`, `vht_gold_time`); `last_gold_time` chỉ được ghi khi đã dùng hết 3 lần, nên client tự hiện lại nút sau lần 1 và 2. Ai đã cống hiến hôm nay trước khi sửa được tính là đã dùng 1 lần.
  - `getMaxBellyPerDay` = `cấp × 2500`.
- Client: `ruffle/patches/game/Environment.as` `MEMBER_GUILD_DAY_DEVELOP_BASEVALUE = 2500`, Main.swf build lại.
- Reset hôm nay: qua CData (dataproxy) đặt `day_belly_num = 0`, `last_belly_time = 0`, `last_gold_time = 0` và xoá đếm `vht_gold_*` cho cả 26 dòng `t_guild_member`.

## Chưa kiểm
Chưa cống hiến thử trong game (tài khoản thử không ở công hội). Kiểm: cống hiến vàng 3 lần liên tiếp được, lần 4 báo đã hết lượt; ô Beri cho nhập tới cấp × 2500.
