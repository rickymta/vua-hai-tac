


CREATE TABLE IF NOT EXISTS `t_group_war_user`
(
	
	`uid`					int(10) unsigned not null comment '用户ID',	
	`battle_id`				int(10) unsigned not null default 0 comment '战斗ID',
	`uname`					varchar(16) not null comment '用户uname',
	`group_id`				int(10) unsigned not null default 0 comment '所属组ID',	
	`kill_num`				int(10) unsigned not null default 0 comment '杀敌数',	
	`win_streak`			int(10) unsigned not null default 0 comment '连杀次数',	
	`score`					int(10) unsigned not null default 0 comment '当前得到的积分',		
	`honour`				int(10) unsigned not null default 0 comment '当前得到的荣誉',
	`belly`					int(10) unsigned not null default 0 comment '当前得到的贝利',
	`experience`			int(10) unsigned not null default 0 comment '当前得到的阅历',
	`prestige`				int(10) unsigned not null default 0 comment '当前得到的声望',
	`resource`				int(10) unsigned not null default 0 comment '掠夺的资源',
	`soul`					int(10) unsigned not null default 0 comment '当前得到的影魂',
	`score_time`			int(10) unsigned not null default 0 comment '积分更新的时间',
	`remove_join_cd`		int(10) unsigned not null default 0 comment '秒除参战冷却时间的次数',
	`max_fight_force`		int(10) unsigned not null default 0 comment '历史最大战斗力',
	primary key( `uid`)
)default charset utf8 engine = InnoDb;