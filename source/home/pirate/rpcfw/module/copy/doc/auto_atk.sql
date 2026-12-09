set names utf8;


create table t_auto_atk(
    uid int unsigned not null comment "玩家ID",
    copy_id int unsigned not null comment "副本ID",
    army_id int unsigned not null comment "部队ID",
    start_time int unsigned not null comment "开始时刻",
    times int unsigned not null comment "准备挂机的次数",
    annihilate int unsigned not null comment "已经挂机的次数",
    last_atk_time int unsigned not null comment "上次攻击时刻",
    va_auto_atk_info blob not null comment '本次挂机的所有收益',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;