set names utf8;

create table t_reward_gift(
	uid int unsigned not null comment 'uid',
	id int unsigned not null comment '礼包id',
	step int unsigned not null comment '完成到哪一步',
	status int unsigned not null comment '0 过期/删除 1 未完成，2 完成',
	begin_time int unsigned not null comment '开始计时时间',
	end_time int unsigned not null comment '结束计时时间',
	accumulate_time int unsigned not null comment '累计时间',
	primary key(uid, id)
)engine = InnoDb default charset utf8;