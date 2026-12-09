-- Vong quay kinh nghiem (module roulette), 2026-12-07. Thay cho t_roulette (khong co cot thoi gian,
-- tinyint unsigned). Chay mot lan tren DB pirate20002.
CREATE TABLE IF NOT EXISTS `t_exp_roulette` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `free_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'so lan mien phi con lai hom nay',
  `gold_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'so lan quay bang vang da dung hom nay',
  `areaid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'o vua quay duoc (1..8), chua linh; 0 = khong co',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lan lam moi so lan gan nhat',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
