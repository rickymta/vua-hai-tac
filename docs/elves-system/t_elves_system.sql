-- Bảng lưu Rừng Tinh Linh (module elvessystem, công tắc 63). Bản gốc không có bảng này.
-- Khác bảng t_elves của module elves (hệ tinh linh cũ ở bến cảng).
CREATE TABLE IF NOT EXISTS `t_elves_system` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `forest_slots` int(10) unsigned NOT NULL DEFAULT '1' COMMENT 'số ô rừng đã mở',
  `cave_slots` int(10) unsigned NOT NULL DEFAULT '1' COMMENT 'số ô hang đã mở',
  `normal_feed_date` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần bồi dưỡng thường gần nhất',
  `normal_feed_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lượt bồi dưỡng thường đã dùng trong ngày',
  `gold_feed_date` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần bồi dưỡng vàng gần nhất',
  `gold_feed_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lượt bồi dưỡng vàng đã dùng trong ngày',
  `va_elvesinfo` blob NOT NULL COMMENT 'next_id, collection, elvesInfo',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
