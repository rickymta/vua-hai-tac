set names utf8;


create table t_user_title( 
    uid int unsigned not null comment '用户ID',
    title_id int unsigned not null comment '称号ID',
    is_show int  unsigned not null comment "是否正在展示",
    get_time int unsigned not null comment '获取时刻',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常， 2 过期",
    primary key(uid, title_id)
)default charset utf8 engine = InnoDb;