

CREATE TABLE IF NOT EXISTS `t_group_war_resource`
(
	`group_id`				int(10) unsigned not null comment 'ID',
	`resource`				int(10) unsigned not null comment '当前资源数',
	`enter_num`				int(10) unsigned not null default 0 comment '参加人数',
	primary key(`group_id`)
)default charset utf8 engine = InnoDb;