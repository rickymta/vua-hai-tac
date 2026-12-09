create table t_user_olympic( 
    uid int unsigned not null comment "用户ID",
    cd_time int unsigned not null comment "cd时间",
    integral int unsigned not null comment "当前拥有的积分",
    integral_time int unsigned not null comment "积分累加时的时刻",
    cheer_times int unsigned not null comment "助威次数",
    cheer_uid int unsigned not null comment "助威对象",
    cheer_time int unsigned not null comment "助威时刻",
    va_olympic blob not null comment '备用',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid),
    index(cheer_uid, cheer_time),
    index(integral, integral_time)
)default charset utf8 engine = InnoDb;

insert into t_global values (3, 14000000, 0, 40, 'olympic');