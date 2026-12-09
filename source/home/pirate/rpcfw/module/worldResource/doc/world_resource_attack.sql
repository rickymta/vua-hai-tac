

CREATE TABLE IF NOT EXISTS `t_world_resource_attack`
(
	`signup_id`				int(10) unsigned not null comment '报名ID',
	`resource_id`			int(10) unsigned not null comment '资源ID',
	`guild_id`				int(10) unsigned not null comment '公会ID',
	`signup_time`			int(10) unsigned not null default 0 comment '报名时间',
	`is_know_defend`		tinyint	unsigned not null default 0 comment '防守方是否已经得到',
	`defend_guild_id`		int(10) unsigned not null default 0 comment '防守方ID',
	`battle_timer`			int(10) unsigned not null default 0 comment '战斗开始timer',
	`battle_replay`			int(10) unsigned not null default 0 comment '战斗录像ID',
	`win`					tinyint	unsigned not null default 0 comment '是否胜利',
	primary key(`resource_id`, `guild_id`, `signup_time`),
	key(`signup_id`),
	key(`signup_time`),
	key(`resource_id`),
	key(`battle_timer`)
)default charset utf8 engine = InnoDb;