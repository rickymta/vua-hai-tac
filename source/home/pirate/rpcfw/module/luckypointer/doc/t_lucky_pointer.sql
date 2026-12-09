CREATE TABLE IF NOT EXISTS `t_lucky_pointer` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `free_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'so lan mien phi con lai hom nay',
  `gold_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'so lan quay bang vang hom nay',
  `multiple` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'he so nhan cho lan quay sau (0 = khong)',
  `reward_id` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'id phan thuong lan quay cuoi',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lan lam moi so lan gan nhat',
  `spend_gold` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'tong vang da tieu o hoat dong',
  `got_only` varchar(255) NOT NULL DEFAULT '' COMMENT 'cac id getonly da nhan, cach nhau dau phay',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
