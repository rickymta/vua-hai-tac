set names utf8;


create table t_open_prize(
    uid int unsigned not null comment "玩家ID",
    rank int unsigned not null comment "排行",
    prize_id int unsigned not null comment "奖励ID",
    prize_time int unsigned not null comment "领取时刻",
    primary key(uid, prize_id)
)default charset utf8 engine = InnoDb;