

CREATE TABLE IF NOT EXISTS `t_forge` (
	`uid`					int unsigned not null default 0 comment '用户UID',
	`is_max_probability`	int unsigned not null default 0 comment '是否开启最大强化概率',
	`reinforce_time`		int unsigned not null default 0 comment '强化冷却时间',
	`reinforce_freeze`		int unsigned not null default 0 comment '强化是否冷却',
	`transfer_time`			int unsigned not null default 0 comment '转移次数',
	`refresh_reset_time`	int unsigned not null default 0 comment '刷新时间',
	`ptransfer_time`		int unsigned not null default 0 comment '潜能转移次数',
	`ptransfer_reset_time`	int unsigned not null default 0 comment '潜能转移重置时间',
	primary key(`uid`)
)default charset utf8 engine = InnoDb;