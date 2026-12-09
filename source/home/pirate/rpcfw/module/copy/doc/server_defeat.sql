set names utf8;


create table t_server_defeat(
    army_id int unsigned not null comment "部队ID",
    group_id int unsigned not null comment "所属阵营ID",
    rp_id int unsigned not null comment "刷新点ID",
    annihilate int unsigned not null comment "被干掉次数",
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(army_id, group_id, rp_id)
)default charset utf8 engine = InnoDb;