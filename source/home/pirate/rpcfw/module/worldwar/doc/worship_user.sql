set names utf8;

create table t_worship_user(
    uid int unsigned not null comment "用户ID",
    uname varchar(16) not null unique comment '用户名字',
    lv int unsigned not null comment "用户等级",
    worship_type int unsigned not null comment "膜拜类型",
    worship_time int unsigned not null comment "膜拜时间",
    primary key(uid)
)default charset utf8 engine = InnoDb;