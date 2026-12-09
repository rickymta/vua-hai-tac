-- Cờ "Theo / Không theo" của pet chính và pet phụ (copet) trong thành phố (docs/avatar-layering/README.md).
-- DB: pirate20002. Không có dòng = cả hai đều theo.
CREATE TABLE IF NOT EXISTS `t_pet_follow` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `is_show_pet` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1: pet chính đi theo trong thành phố',
  `is_show_copet` tinyint(3) unsigned NOT NULL DEFAULT '1' COMMENT '1: pet phụ đi theo trong thành phố',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
