SET NAMES UTF8;



CREATE TABLE IF NOT EXISTS `t_boss_attack`
(
	`uid`		int(10) unsigned not null comment 'uid',
	`boss_id`	int(10) unsigned not null comment 'boss ID',
	`last_attack_time`	int(10) unsigned not null comment '上次攻击时间',
	`attack_hp`	int(10) unsigned not null comment '总共攻击的HP',
	`last_inspire_time`	int(10)	unsigned not null comment '上次鼓舞时间',
	`inspire`	int(10) unsigned not null comment '鼓舞次数',
	`revive`	int(10) unsigned not null comment '复活次数',
	`flags`		int(10) unsigned not null comment '标志量，0x0001表示本次攻击已经减少过cd',
	`uname`		varchar(16) not null comment '用户uname',
	`group_id`	int(10) unsigned not null comment '用户的阵营id',
	primary key(`uid`, `boss_id`),
	key (`attack_hp`),
	key (`last_attack_time`)
)default charset utf8 engine = InnoDb;