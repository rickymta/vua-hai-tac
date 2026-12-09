
CREATE TABLE IF NOT EXISTS `t_jewelry`
(
	`uid`							int(10) unsigned not null comment '用户ID',
	`element`						int(10) unsigned not null comment '元素石',
	`energy`						int(10) unsigned not null comment '能量石',
	`vip_free_num`					int(10) unsigned not null comment '已经使用的vip免费次数',
	`vip_time`						int(10) unsigned not null comment '使用vip免费次数的时间',
	 primary key(`uid`)
)default charset utf8 engine = InnoDb;