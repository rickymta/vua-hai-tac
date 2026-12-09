create table t_astrolabe_stone (

uid int unsigned not null comment '用户id',

stone_num int unsigned not null comment '星灵石数目',

belly_count int unsigned not null comment '今日贝里购买次数',

vip_count int unsigned not null comment 'vip购买次数',

belly_time int unsigned not null comment '上次贝里购买的时间',

vip_time int unsigned not null comment '上次vip购买的时间',

primary key(uid)

)engine = InnoDb default charset utf8;