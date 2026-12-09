set names utf8;

-- create table t_treasure_npc
create table t_treasure_npc(
	npc_boat_id int unsigned not null comment 'npc船ID',
	return_begin_time int unsigned not null comment '返航开始时间',
	return_end_time int unsigned not null comment '返航结束时间',
	avi_robbed_cnt int unsigned not null comment '打劫剩余次数',
	boat_npc_status smallint unsigned not null comment '0 无效,1有效',
	primary key(npc_boat_id)
)engine = InnoDb default charset utf8;


