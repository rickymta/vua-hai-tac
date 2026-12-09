create table t_olympic_log( 
    date_ymd int unsigned not null comment "年月日",
    status int unsigned not null comment "记录时的比赛阶段",
    va_olympic blob not null comment '当前赛况信息',
    primary key(date_ymd, status)
)default charset utf8 engine = InnoDb;