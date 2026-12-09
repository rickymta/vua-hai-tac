set names utf8;


create table t_hero_copy( 
    uid int unsigned not null comment "玩家ID",
    copy_id int unsigned not null comment "副本ID",
    is_over int unsigned not null default '0' comment "是否通关",
    coins int unsigned not null comment "失败次数",
    buy_coin_times int unsigned not null comment "购买失败次数",
    va_copy_info blob not null comment '当前打到的部队ID(progress)/击败部队的ID和次数(defeat_id_times)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid, copy_id)
)default charset utf8 engine = InnoDb;