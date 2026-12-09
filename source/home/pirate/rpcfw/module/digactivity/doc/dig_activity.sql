CREATE TABLE IF NOT EXISTS `t_dig_activity`
(	
	`uid`					int(10) unsigned not null comment '用户ID',	
	`free_num`				int(10) unsigned not null default 0 comment '免费挖宝次数',
	`accum_num`				int(10) unsigned not null default 0 comment '剩余(累计消费/充值得到的)挖宝次数',	
	`last_dig_time`			int(10) unsigned not null default 0 comment '上次挖宝时间',
	`today_accum_dig`		int(10) unsigned not null default 0 comment '今天一般挖宝总次数',
	`today_gold_dig`		int(10) unsigned not null default 0 comment '今天金币挖宝总次数',
	`all_dig_num`			int(10) unsigned not null default 0 comment '活动开始后的挖宝总次数',
	`used_spend_gold`		int(10) unsigned not null default 0 comment '活动开始后，已经加完挖宝次数的金币消费数',	
	`used_pay_gold`			int(10) unsigned not null default 0 comment '活动开始后，已经加完挖宝次数的金币充值数',
	`drop_b_num`			int(10) unsigned not null default 0 comment '使用掉落表B的次数',
	`va_dig` 				blob not null comment 'array(black_list=>array(1001,1002))',
	primary key( `uid`)
)default charset utf8 engine = InnoDb;