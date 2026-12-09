set names utf8;
create table if not exists t_reward_sign(
	uid int unsigned not null comment 'uid',
	sign_time int unsigned not null comment '签名时间， 用来判断是否重置step',
	step int unsigned not null comment '完成到哪一天 1-5',
	id int unsigned not null default 1 comment '签到配置id',
	upgrade_time int unsigned not null default 0 comment '升级配置id时间',
	primary key(uid)
)engine = InnoDb default charset utf8;