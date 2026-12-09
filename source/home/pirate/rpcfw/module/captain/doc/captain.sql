set names utf8;


create table t_captain( 
    uid int unsigned not null comment '用户ID',
    sail_times int unsigned not null comment '现在累计的出航次数',
    sail_date int unsigned not null comment "最近一次出航的日期",
    cd_time int unsigned not null comment "冷却结束时间",
    fatigue int  unsigned not null comment "疲劳度",
    gold_sail_times int unsigned not null comment "当日金币出航的次数",
    gold_sail_date int unsigned not null comment "最近一次金币出航的日期",
    question_id int(10) unsigned NOT NULL COMMENT '上次的答题ID (这一项正式没有用了，留着只是为了兼容旧版本的代码 12_11_13)',
    va_sail_info blob not null comment '答题ID数组(question_ids)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;