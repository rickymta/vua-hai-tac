set names utf8;

create table t_treasure(
	uid int unsigned not null comment 'uid',
	cur_treasure_level int unsigned not null comment 'level',	
	gold_refresh_num int unsigned not null comment '金币刷新次数',
	gold_refresh_time int unsigned not null comment '金币刷新时间',
	experience_refresh_num int unsigned not null comment '阅历刷新次数',
	refresh_time int unsigned not null comment '刷新时间',
	hunt_num int unsigned not null comment '寻宝次数',
	hunt_aviable_num int unsigned not null comment '寻宝有效次数',
	return_begin_time int unsigned not null comment '返航开始时间',
	return_end_time int unsigned not null comment '返航结束时间，大于当前时间表示没有结束',
	return_tid int unsigned not null comment '返航timer id, 如果不等于0,表示还没有处理结算，timer可能推迟',
	using_map_id int unsigned not null comment '寻宝使用的map， 返航成功设置为0',
	sub_profit int unsigned not null comment '损失收益',
	be_robbed_num int unsigned not null comment '本次返航被打劫次数',
	rob_cdtime int unsigned not null comment '打劫cdtime',
	rob_time int unsigned not null comment '打劫时间',	
	rob_num int unsigned not null comment 'rob_time 那一天累计打劫次数',
	npc_rob_cnt smallint unsigned not null comment 'npc船打劫剩余次数',
	npc_rob_time int unsigned not null comment '打劫npc船时间',
	treasure_auto_type smallint unsigned not null default 1 comment '自动寻宝物件类型',
	treasure_auto_begin_time int unsigned not null default 0 comment '自动寻宝开始时间',
	va_treasure blob not null comment 'array',
	primary key(uid),
	index(return_end_time)
)engine = InnoDb default charset utf8;	
