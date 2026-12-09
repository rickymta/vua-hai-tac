

CREATE TABLE IF NOT EXISTS `t_repurchase` (
	`item_id`	INT unsigned NOT NULL DEFAULT 0 comment '物品ID',
	`uid`		INT unsigned NOT NULL DEFAULT 0 comment '用户ID',
	`sell_time`	INT unsigned NOT NULL DEFAULT 0 comment '出售时间',
	`deleted`	BOOLEAN NOT NULL DEFAULT FALSE comment '是否已经删除',
	primary key(`item_id`),
	key(`uid`)
)engine = InnoDb default charset utf8;



CREATE TABLE IF NOT EXISTS `t_repurchase_0` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_1` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_2` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_3` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_4` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_5` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_6` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_7` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_8` like `t_repurchase`;



CREATE TABLE IF NOT EXISTS `t_repurchase_9` like `t_repurchase`;

