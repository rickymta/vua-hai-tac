set names utf8;
create table if not exists t_arena(
	uid int unsigned not null comment 'uid',
	position int unsigned not null comment '位置排名',
	last_challenge_time int unsigned not null default 0 comment '上次挑战的时间',	
	challenge_num int unsigned not null default 0 comment '今天挑战次数， 每天4点清0',
	last_buy_challenge_time int unsigned not null default 0 comment '上次购买的时间',
	added_challenge_num int unsigned not null default 0 comment '剩下的补充次数',	
	cur_suc int unsigned not null default 0 comment '当前连胜场次',
	history_max_suc int unsigned not null default 0 comment '历史最大连胜场次',
	history_min_position int unsigned not null comment '历史最小（好）的排名',
	upgrade_continue int unsigned not null default 0 comment '连续上升了多少名',
	fight_cdtime int unsigned not null default 0 comment 'cd时间',
	va_opponents blob not null comment 'array(5) 对手的位置',
	reward_time int unsigned not null default 0 comment '发奖励时间， 用来做重做的标记。也用来做领奖的时候做判断。设置的发奖竞技场锁定时间',
	va_reward blob not null comment 'array(belly=>, prestige=>, experience=>)',
	primary key(uid),
	unique index(position)
)engine = InnoDb default charset utf8;