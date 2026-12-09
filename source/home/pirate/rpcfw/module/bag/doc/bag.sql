

CREATE TABLE IF NOT EXISTS `t_bag` 
(
	`uid`		int(10) unsigned not null default 0 comment '用户ID',
	`gid`		int(10) unsigned not null default 0 comment '背包格子ID',
	`item_id`	int(10) unsigned not null default 0 comment '物品ID',
	primary key(`uid`, `gid`)
)default charset utf8 engine = InnoDb;



CREATE TABLE IF NOT EXISTS `t_bag_0` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_1` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_2` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_3` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_4` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_5` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_6` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_7` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_8` LIKE `t_bag`;



CREATE TABLE IF NOT EXISTS `t_bag_9` LIKE `t_bag`;

