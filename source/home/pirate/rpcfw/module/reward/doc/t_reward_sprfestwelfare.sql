set names utf8;

create table if not exists t_reward_sprfestwelfare(
	uid int unsigned not null comment '用户ID',
	day int unsigned not null comment '登陆天数',
	day_time int unsigned not null comment '最后一次登陆时间',
	recieve int unsigned not null comment '领取信息',
	primary key(uid)
)engine = InnoDb default charset utf8;

