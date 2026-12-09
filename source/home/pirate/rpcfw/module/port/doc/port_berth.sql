

CREATE TABLE IF NOT EXISTS `t_port_berth`
(
	`port_id`				int(10) unsigned not null comment '港口ID',
	`uid`					int(10) unsigned not null comment '用户ID',
	`move_cd`				int(10) unsigned not null comment '搬迁CD',
	`deleted`				int(10) unsigned not null comment '是否删除',
	`plunder_cd`			int(10) unsigned not null comment '掠夺冷却时间',
	`last_plunder_time`		int(10) unsigned not null comment '上次掠夺时间',
	`plunder_time`			int(10) unsigned not null comment '掠夺次数',
	primary key(`uid`),
	key(`port_id`)
)default charset utf8 engine = InnoDb;