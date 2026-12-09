set names utf8;


create table t_activity( 
    activity_id int unsigned not null comment "活动ID",
    next_refresh_time int unsigned not null comment "下次刷新间隔",
    va_activity_info blob not null comment '刷新点(refreshPoints)/部队ID(enemies)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(activity_id)
)default charset utf8 engine = InnoDb;