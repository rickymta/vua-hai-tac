-- Khiêu chiến cuối cùng (究极挑战, module twelvemountain): tiến độ 12 ải, lượt khiêu chiến/reset, giá trị khiêu chiến.
-- Bản gốc không có bảng này; viết lại cho bản offline (xem docs/twelve-mountain/README.md).
CREATE TABLE IF NOT EXISTS `t_twelvemountain` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `challenge_num_rest` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần khiêu chiến còn lại của lượt hiện tại (trừ khi thua)',
  `challenge_num_bought` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần đã mua thêm trong lượt hiện tại',
  `reset_num_rest` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần reset còn (+1 mỗi 04:00 thứ 2, tối đa 3)',
  `current_star_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'sao của lượt hiện tại (tổng độ khó các ải đã qua)',
  `score` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'giá trị khiêu chiến (tiền của cửa hàng mountainshop)',
  `max_level` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'ải cao nhất từng qua',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần cộng reset theo tuần gần nhất',
  `va_info` blob NOT NULL COMMENT 'checkpoint, starReward, formation, reward chờ nhận, lần đổi shop',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
