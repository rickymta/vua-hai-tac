set names utf8;

create table t_festival( 
    uid int unsigned not null comment '用户ID',
    times int unsigned not null comment '已用翻牌次数',
    point int unsigned not null comment '活动积分',
    update_time int unsigned not null comment '上一次翻牌时间',
    exchange_point int unsigned not null comment '普通操作获得的兑换积分',
    exchange_point_gold int unsigned not null comment '使用金币获得的兑换积分',
    exchange_point_spend int unsigned not null comment '已经使用的兑换积分',
    exchange_point_time int unsigned not null comment '兑换积分获取时间',
    exchange_gold int unsigned not null comment '活动期间使用的金币数',
    status tinyint unsigned not null comment '数据是否已经被删除， 0 被删除， 1 正常',
    primary key(uid)
)default charset utf8 engine = InnoDb;
