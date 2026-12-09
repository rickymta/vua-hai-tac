set names utf8;
create table t_reward_gold(
	uid int unsigned not null comment 'uid',
	reward_time int unsigned not null comment '领奖时间',
	step int unsigned not null comment '完成到哪一天 0-3',
	primary key(uid)
)engine = InnoDb default charset utf8;