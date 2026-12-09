set names utf8;

create table t_smelting(
    uid int unsigned not null comment '用户ID',
    smelt_times int unsigned not null comment '除却使用过的免费次数以外的，当日的已经熔炼次数',
    smelt_accumulate int unsigned not null comment "累积的熔炼次数",
    last_smelt_time int unsigned not null comment '最近一次熔炼的时刻',
    cd_time int unsigned not null comment '熔炼CD截止时刻',
    gold_artificer_times int unsigned not null comment "金币开启工匠次数",
    gold_artificer_time int unsigned not null comment "最近一次金币开启工匠的时刻",
    artificer_time int unsigned not null comment "最近一次来工匠的时刻",
    smelt_times_1 int unsigned not null comment "熔炼次数1",
    quality_1 int unsigned not null comment "当前品质值1",
    smelt_times_2 int  unsigned not null comment "熔炼次数2",
    quality_2 int unsigned not null comment "当前品质值2",
    va_smelt_info blob not null comment '现在拥有的工匠ID artificers, 现在拥有的积分 integral ',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;