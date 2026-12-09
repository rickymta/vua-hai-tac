

create table if not exists `t_seller` (
	`sid`				int unsigned not null default 0,
	`shop_place_id`		int unsigned not null default 0,
	`bought_num`		int unsigned not null default 0,
	`refresh_time`		int unsigned not null default 0,
	primary key (`sid`, `shop_place_id`)
)default charset utf8 engine = InnoDb;