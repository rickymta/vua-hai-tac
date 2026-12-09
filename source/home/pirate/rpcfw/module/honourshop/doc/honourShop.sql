set names utf8;

create table t_honourshop( 
    uid int unsigned not null comment '用户ID',
    honour_point int unsigned not null comment '可使用荣誉积分',
    daily_honour_point int unsigned not null comment '当天获得的荣誉',
    add_honour_point_time int unsigned not null comment '上一次增加荣誉积分的时间',
    exchange_item_time int unsigned not null comment '上一次兑换物品时间',
    va_exchange_item_info blob not null comment '兑换物品的信息',
    status tinyint unsigned not null comment '数据是否已经被删除， 0 被删除， 1 正常',
    primary key(uid)
)default charset utf8 engine = InnoDb;
