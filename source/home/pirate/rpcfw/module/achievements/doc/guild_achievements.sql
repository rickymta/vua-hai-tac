set names utf8;


create table t_guild_achieve( 
    guild_id int unsigned not null comment '公会ID',
    achieve_id int unsigned not null comment '成就ID',
    get_time int unsigned not null comment '获取时刻',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(guild_id, achieve_id)
)default charset utf8 engine = InnoDb;