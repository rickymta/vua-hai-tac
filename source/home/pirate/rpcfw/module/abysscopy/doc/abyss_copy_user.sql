

CREATE TABLE IF NOT EXISTS `t_abyss_copy_user`
(
	`uid`							int(10) unsigned not null comment 'ID',
	`week_buy_num`					int(10) unsigned not null default 0 comment '每周购买挑战次数',
	`left_clg_num`					int(10) unsigned not null default 0 comment '本周剩余挑战次数',
	`left_exe_num`					int(10) unsigned not null default 0 comment '本周剩余练习次数',
	`last_enter_time`				int(10) unsigned not null default 0 comment '当前正在玩的深渊本ID',
	`cur_copy_uuid`					int(10) unsigned not null default 0 comment '当前正在玩的深渊本ID',
	`va_abyss` 				blob not null comment 'array(passed=>array(1001=>1,1002=>1))',
	primary key(`uid`)
)default charset utf8 engine = InnoDb;