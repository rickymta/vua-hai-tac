set names utf8;
create table if not exists t_soul(
	uid int unsigned not null comment 'uid',
	belly_time int unsigned not null comment 'belly造魂时间',
	belly_num int unsigned not null comment 'belly造魂次数',
	belly_accum int unsigned not null comment '贝利造魂累计次数',
	gold_time int unsigned not null comment '金币造魂时间',
	vip_gold_num int unsigned not null comment '金币造魂次数',
	gold_num int unsigned not null comment 'gold_time那一天， 金币聚魂次数',
	blue int unsigned not null comment '蓝魂数量',
	purple int unsigned not null comment '紫魂数量',
	va_soul blob not null comment 'array(pos=>(type, num))',
	primary key(uid)
)engine = InnoDb default charset utf8;