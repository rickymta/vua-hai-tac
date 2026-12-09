set names utf8;

create table t_hero(
	hid int unsigned not null comment 'hero id',
	htid int unsigned not null comment 'hero 模版id',
	uid int unsigned not null comment 'hero属于用户id',
	curHp int unsigned not null comment '当前HP',
	status tinyint unsigned not null default 0 comment '1:在酒馆，2：招募, 3:招募观战',
	level smallint unsigned not null default 1 comment '英雄等级',
	upgrade_time int unsigned not null default 0 comment '最后一次升级时间',
	rebirthNum tinyint unsigned not null default 0 comment '转生次数',
	exp int unsigned not null default 0 comment '经验',
	all_exp int unsigned not null default 0 comment '总经验',
	stateId int unsigned not null default 0 comment '临时状态id',
	va_hero blob not null comment 'master=>array(transfer_num=>0, learned_normal_skills=>array(), learned_rage_skills=>array(), \
				 	 	  		  				using_skill=>0, using_skill_time=>0, using_skill_num=>0), \
									arming => array(), \
									daimonApple=>array()',
	primary key(hid),
	index(uid),
	index(level,upgrade_time),
	index(htid,level)
)engine = InnoDb default charset utf8;
