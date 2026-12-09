-- Bảng lưu thành tích và kho sao Huyết chiến đến cùng (module blood). Bản gốc không có bảng này.
CREATE TABLE IF NOT EXISTS `t_blood` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `max_lv` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số cửa cao nhất đã qua',
  `max_star` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số sao cao nhất trong một lượt',
  `max_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'thời điểm lập thành tích',
  `cur_star` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'sao đang có (đổi ở Trung tâm đổi)',
  `receive_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần lĩnh sao còn lại',
  `buy_receive_count` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần lĩnh đã mua trong tuần',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần làm mới tuần gần nhất (4:00 thứ 7)',
  `va_blood` blob NOT NULL COMMENT 'hids_single, hids_mutil',
  PRIMARY KEY (`uid`),
  KEY `idx_rank` (`max_lv`, `max_star`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
