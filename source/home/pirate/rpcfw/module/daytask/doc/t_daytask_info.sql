set names utf8;

create table t_daytask_info(
	uid int unsigned not null comment 'uid',
	level int unsigned not null comment '等级',
	integral int unsigned not null comment '积分',
	complete_num int unsigned not null comment '今日完成任务个数',
	refresh_time int unsigned not null comment '刷新任务时间， 用来处理每天4点重置',
	va_daytask blob not null comment 'array(target_type=>array(1=>0,2=>0,3=>0), canAccept=>array(1,2,3,4,5), integral_reward=>array())',
	primary key(uid)
)engine = InnoDb default charset utf8;
