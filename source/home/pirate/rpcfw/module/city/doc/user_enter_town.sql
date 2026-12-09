

CREATE TABLE IF NOT EXISTS `t_user_enter_town`
(
	`town_id`				int(10) unsigned not null comment '城镇ID',
	`uid`					int(10) unsigned not null comment '用户ID',
	primary key(`town_id`, `uid`),
	key(`uid`)
)default charset utf8 engine = InnoDb;