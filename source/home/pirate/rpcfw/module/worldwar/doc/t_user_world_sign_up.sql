set names utf8;

create table t_user_world_sign_up( 
    team_id int unsigned not null comment "分组ID",
    uid int unsigned not null comment "用户ID",
    uid_server_id int unsigned not null comment "用户的所在服务器ID",
    uid_server_name varchar(64) not null comment "用户的所在服务器名",
    win_team_lose_times int unsigned not null comment "胜者组海选时候失败的次数",
    lose_team_lose_times int unsigned not null comment "败者组海选时候失败的次数",
    team int unsigned not null default 0 comment "组别, 初始为0, 胜者组为1, 负者组为 2",
    sign_time int unsigned not null comment "报名时间",
    primary key(uid, uid_server_id)
)default charset utf8 engine = InnoDb;
