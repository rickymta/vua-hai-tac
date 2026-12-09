set names utf8;
create table if not exists t_mergeserver_reward(
	uid int unsigned not null comment 'uid',
	reward_time int unsigned not null comment '领奖时间',
	step int unsigned not null comment '完成到哪一天 1-3',
	compensate_time int unsigned not null comment '补偿领取时间',
	compensate_count int unsigned not null comment '补偿领取次数 0:未领取 1:已经领取',
	login_time int unsigned not null comment '活动期间内登陆时间',
	login_count int unsigned not null comment '活动期间内登陆次数',
	primary key(uid)
)engine = InnoDb default charset utf8;