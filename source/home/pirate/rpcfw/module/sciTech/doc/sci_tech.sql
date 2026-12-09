set names utf8;


create table t_sci_tech( 
    uid int unsigned not null comment '用户ID',
    cd_time int unsigned not null comment "冷却时间",
    cd_status char not null comment "CD状态",
    open_credit_mode int unsigned not null comment "是否开启信用卡机制",
    va_st_info blob not null comment '所有科技的ID和等级(st_id_lv)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;