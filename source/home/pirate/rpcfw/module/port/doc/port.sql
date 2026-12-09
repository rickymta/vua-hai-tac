

CREATE TABLE IF NOT EXISTS `t_port`
(
	`port_id`				int(10) unsigned not null comment '港口ID',
	`guild_id`				int(10) unsigned not null comment '公会ID',
	primary key(`port_id`)
)default charset utf8 engine = InnoDb;