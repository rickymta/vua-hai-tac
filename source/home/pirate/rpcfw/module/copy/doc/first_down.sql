set names utf8;


create table t_first_down( 
    uid int unsigned not null comment "玩家ID",
    level int unsigned not null comment "玩家打败部队时刻的等级",
    army_id int unsigned not null comment "部队ID",
    rank int unsigned not null comment "名次",
    fd_time int unsigned not null comment "fd时刻",
    fd_replay_id int unsigned not null comment "fd录像",
    primary key(army_id, rank)
)default charset utf8 engine = InnoDb;