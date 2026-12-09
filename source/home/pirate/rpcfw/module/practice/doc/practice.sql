set names utf8;


create table t_practice( 
    uid int unsigned not null comment '用户ID',
    exp int unsigned not null comment '等级改变时刻，累计的总经验值',
    lv int unsigned not null comment "人物等级",
    lv_change_time int unsigned not null comment "最近一次等级改变的时刻",
    start_time int unsigned not null comment "挂机开始时刻",
    open_full_day int  unsigned not null comment "是否开启24小时模式",
    acc_times int unsigned not null comment "当日加速的次数",
    acc_times_after_lv int unsigned not null comment "等级变更后加速的次数",
    total_acc_times int unsigned not null comment "这次挂机累计的加速的次数",
    last_acc_time int unsigned not null comment "最近一次加速的时刻",
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;