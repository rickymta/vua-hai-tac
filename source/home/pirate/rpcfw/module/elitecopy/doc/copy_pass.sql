set names utf8;


create table t_copy_pass(
    copy_id int unsigned not null comment "副本ID",
    uid int unsigned not null comment "用户ID",
    lv int unsigned not null comment "用户等级",
    pass_time int unsigned not null comment "通关时间",
    primary key(copy_id, uid)
)default charset utf8 engine = InnoDb;