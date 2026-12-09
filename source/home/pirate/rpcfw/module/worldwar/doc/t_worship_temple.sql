set names utf8;

create table t_worship_temple(
    session int unsigned not null comment "第几届,本表只保存一届的",
    rank int unsigned not null comment "名次",
    uid int unsigned not null comment "用户ID",
    uname varchar(16) not null comment '用户名字',
    server_id int unsigned not null comment '用户所在服务器ID',
    server_name varchar(128) not null comment '用户所在服务器名',
    htid int unsigned not null comment "主英雄模板ID",
    msg varchar(128) not null comment '用户留言',
    primary key(rank)
)default charset utf8 engine = InnoDb;