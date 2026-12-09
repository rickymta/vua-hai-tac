set names utf8;


create table t_elite_copy( 
    uid int unsigned not null comment "用户ID",
    challenge_time int unsigned not null comment "挑战时刻",
    challenge_times int unsigned not null comment "挑战次数",
    coins int unsigned not null comment "失败次数",
    buy_coin_times int unsigned not null comment "购买失败次数",
    progress int unsigned not null comment "打到的精英副本进度(可以攻打的最远的精英副本ID)",
    va_copy_info blob not null comment '精英副本信息 => 包括 精英副本ID (copy_id), 击败部队的ID和次数(defeat_id_times), 是否已经通关 (is_end), 进度 (enemy_id), ',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;