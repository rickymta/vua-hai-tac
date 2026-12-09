set names utf8;

create table t_impel( 
    uid int unsigned not null comment '用户ID',
    challenge_time int unsigned not null comment '挑战时刻',
    coins int unsigned not null comment '失败次数',
    buy_coin_times int unsigned not null comment '购买失败次数',
    floor int unsigned not null comment '玩家现在是第几层',
    floor_time int unsigned not null comment '到达这一层的时刻',
    prize_times int unsigned not null comment '当日领取奖励的次数',
    prize_time int unsigned not null comment '最近一次领取奖励的时刻',
    gold_prize_times int unsigned not null comment '当日金币领取奖励的次数',
    gold_prize_time int unsigned not null comment '最近一次金币领取奖励的时刻',
    hidden_floor_id int unsigned not null comment '隐藏关ID',
    hidden_floor_time int unsigned not null comment '刷新出隐藏关的的时刻',
    va_impel_info blob not null comment '层信息 => 包括 层ID (floor_id), 进度 (enemy_id), npc_info => NPC部队ID和对应随机出的NPC信息',
    status tinyint unsigned not null comment '数据是否已经被删除， 0 被删除， 1 正常',
    primary key(uid),
    index (floor, floor_time)
)default charset utf8 engine = InnoDb;