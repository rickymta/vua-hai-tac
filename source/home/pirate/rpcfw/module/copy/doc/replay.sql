set names utf8;


create table t_replay( 
    uid int unsigned not null comment "玩家ID",
    level int unsigned not null comment "玩家打败部队时刻的等级",
    army_id int unsigned not null comment "部队ID",
    group_id int unsigned not null comment "阵营ID",
    fight_time int unsigned not null comment "战斗时刻",
    fight_replay_id int unsigned not null comment "战斗录像",
    primary key(uid, army_id),
    index army_id (army_id, fight_time)
)default charset utf8 engine = InnoDb;