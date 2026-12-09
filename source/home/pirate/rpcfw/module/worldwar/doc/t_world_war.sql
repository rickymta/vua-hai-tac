set names utf8;

create table t_world_war( 
    date_ymd int unsigned not null comment "日期",
    team_id int unsigned not null comment "分组ID",
    session int unsigned not null comment "第几次跨服战",
    round int unsigned not null comment "第几轮比赛",
    team int unsigned not null default 0 comment "组别, 胜者组为1, 负者组为 2",
    va_world_war blob not null comment '战报',
    primary key(round, team_id, team)
)default charset utf8 engine = InnoDb;
