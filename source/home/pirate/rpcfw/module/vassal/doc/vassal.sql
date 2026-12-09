set names utf8;

create table t_vassal(
	master_id int unsigned not null comment '主公id',
	vassal_id int unsigned not null comment '属臣id',
	train_date int unsigned not null default 0 comment '上次调教日期',
	train_num int unsigned not null default 0 comment 'train_date日期中调教次数', 
--	last_tribute_time int unsigned not null default 0 comment '上次进贡时间',
--	tribute_belly int unsigned not null default 0 comment '进贡的总belly',
	status int unsigned not null default 1 comment '0:删除， 1：可用 2: 不是主臣关系',
	primary key(master_id, vassal_id),
	index(vassal_id)
)engine = InnoDb default charset utf8;	