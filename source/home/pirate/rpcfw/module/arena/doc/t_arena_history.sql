set names utf8;

CREATE TABLE IF NOT EXISTS `t_arena_history`
(
	`uid`				int(10) unsigned not null comment 'ID',
	`position`			int(10) unsigned not null comment '排名',
	`update_time`		int(10) unsigned not null comment '更新时间',
	primary key(`position`),
	index(`uid`)
)default charset utf8 engine = InnoDb;
