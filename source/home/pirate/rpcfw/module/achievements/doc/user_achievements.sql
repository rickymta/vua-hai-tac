set names utf8;


create table t_user_achieve( 
    uid int unsigned not null comment '用户ID',
    achieve_id int unsigned not null comment '成就ID',
    is_show int  unsigned not null comment "是否正在展示",
    is_get int unsigned not null comment "是否已经达成",
    get_time int unsigned not null comment '获取时刻',
    va_a_info blob not null comment '尚未达成时，记录已完成的达成条件',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid, achieve_id)
)default charset utf8 engine = InnoDb;