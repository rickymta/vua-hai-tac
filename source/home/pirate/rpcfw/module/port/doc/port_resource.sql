

CREATE TABLE IF NOT EXISTS `t_port_resource`
(
	`port_id`						int(10) unsigned not null comment '港口ID',
	`page_id`						int(10) unsigned not null comment '页ID',
	`resource_id`					int(10) unsigned not null comment '资源ID',
	`uid`							int(10) unsigned not null comment '用户ID',
	`occupy_time`					int(10) unsigned not null comment '占领时间',
	`due_timer`						int(10) unsigned not null comment '到期的timer',
	`is_excavate`					int(10) unsigned not null comment '是否开启淘金',
	`plunder_protected_time`		int(10) unsigned not null comment '掠夺保护时间',
	`plunder_time`					int(10) unsigned not null comment '掠夺次数',
	`grade_id`						int(10) unsigned not null comment '用金币延长占领时间，对应的档次id',
	primary key(`port_id`, `page_id`, `resource_id`),
	key(`port_id`),
	key(`port_id`, `page_id`),
	key(`uid`)
)default charset utf8 engine = InnoDb;