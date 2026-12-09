set names utf8;


create table t_train( 
    uid int unsigned not null comment '用户ID',
    cd_time int unsigned not null comment "冷却结束时间",
    cd_status char not null comment "CD状态",
    train_slots int unsigned not null comment "可以训练英雄个数",
    rapid_times int unsigned not null comment "当日金币突飞的次数",
    rapid_date int unsigned not null comment "最近一次金币突飞的日期",
    va_train_info blob not null comment '所有训练信息  => 包括英雄ID，训练开始时间，训练模式,训练时间',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;