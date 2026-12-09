set names utf8;


create table t_group_battle( 
    uid int unsigned not null comment "玩家ID",
    normal_times int unsigned not null comment "战斗次数",
    normal_last_time int unsigned not null comment "最近一次战斗时刻",
    activity_last_time int unsigned not null comment "最近一次活动战斗时刻",
    va_copy_info blob not null comment '活动战斗次数(copy_times), 邀请好友的配置(invite_set)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;