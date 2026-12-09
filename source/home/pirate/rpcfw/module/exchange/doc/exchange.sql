SET NAMES UTF8;



CREATE TABLE IF NOT EXISTS `t_exchange` (
	`uid` INT unsigned NOT NULL comment '用户uid',
	`item_id` INT unsigned NOT NULL comment '物品ID',
	`va_items` BLOB NOT NULL comment '兑换的物品列表',
	primary key(`uid`)
)DEFAULT CHARSET utf8 engine = InnoDb;
