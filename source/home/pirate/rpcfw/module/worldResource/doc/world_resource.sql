

CREATE TABLE IF NOT EXISTS `t_world_resource`
(
	`resource_id`			int(10) unsigned not null comment '资源ID',
	`guild_id`				int(10) unsigned not null comment '公会ID',
	`cur_guild_id`			int(10) unsigned not null comment '当前占领公会ID',
	`signup_end_timer_id`	int(10) unsigned not null default 0 comment '报名结算的timer',
	`battle_end_timer_id`	int(10) unsigned not null default 0 comment '世界资源结算timer',
	primary key(`resource_id`)
)default charset utf8 engine = InnoDb;