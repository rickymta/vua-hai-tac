set names utf8;


create table t_user_defeat(
    uid int unsigned not null comment "玩家ID",
    army_id int unsigned not null comment "部队ID",
    rp_id int unsigned not null comment "刷新点ID",
    annihilate int unsigned not null comment "被玩家干掉次数",
    current_day int unsigned not null comment "上次攻击日期，用来计算当日免费攻击次数",
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid, army_id, rp_id)
)default charset utf8 engine = InnoDb;