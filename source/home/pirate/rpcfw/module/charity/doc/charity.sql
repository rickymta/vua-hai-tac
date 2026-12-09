set names utf8;

create table t_charity( 
    uid int unsigned not null comment '用户ID',
    prize_id int unsigned not null comment '领取箱子',
    salary_time int unsigned not null comment 'VIP上次领工资时刻',
    va_charity_info blob not null comment '如你所见, 防备策划们其他配置用的',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;