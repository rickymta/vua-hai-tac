-- Bảng lưu thành tích, điểm và lượt đánh Tiến công hải quân (module boatbattle). Bản gốc không có bảng này.
CREATE TABLE IF NOT EXISTS `t_boatbattle` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `best_passed` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'cửa cao nhất đã qua',
  `best_score` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm cao nhất trong một lượt',
  `total_point` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'tổng điểm tích luỹ (điều kiện chiêu mộ)',
  `left_score` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm còn lại (đổi ở cửa hàng)',
  `left_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lượt còn lại',
  `buy_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lượt đã mua trong tuần',
  `week_score` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm trong tuần (bảng xếp hạng)',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần làm mới tuần gần nhất (4:00 thứ 7)',
  `va_boat` blob NOT NULL COMMENT 'formation: 1..5 => 9 htid',
  PRIMARY KEY (`uid`),
  KEY `idx_week` (`week_score`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
