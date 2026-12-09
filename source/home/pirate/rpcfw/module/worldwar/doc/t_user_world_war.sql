set names utf8;
create table t_user_world_war( 
    uid int unsigned not null comment "用户ID",
    win_team_lose_times int unsigned not null comment "胜者组海选时候失败的次数",
    lose_team_lose_times int unsigned not null comment "败者组海选时候失败的次数",
    team int unsigned not null default 0 comment "组别, 初始为0, 胜者组为1, 负者组为 2",
    cheer_uid int unsigned not null comment "助威对象",
    cheer_uid_server_id int unsigned not null comment "助威对象的所在服务器ID",
    cheer_time int unsigned not null comment "助威时刻",
    worship_times int unsigned not null comment "膜拜次数",
    worship_time int unsigned not null comment "膜拜时刻",
    update_fmt_time int unsigned not null comment "更新战斗力时刻",
    sign_time int unsigned not null comment "报名时间",
    sign_session int unsigned not null comment "报名参与第几届跨服赛",
    group_prize_id int unsigned not null comment "服内赛奖励ID",
    group_prize_time int unsigned not null comment "领取服内赛奖励时刻",
    world_prize_id int unsigned not null comment "跨服赛奖励ID",
    world_prize_time int unsigned not null comment "领取跨服赛奖励时刻",
    va_world_war blob not null comment '战报/助威对象(需要记录助威的轮数)/战斗信息(战斗方法的参数)',
    primary key(uid),
    index(cheer_uid)
)default charset utf8 engine = InnoDb;
