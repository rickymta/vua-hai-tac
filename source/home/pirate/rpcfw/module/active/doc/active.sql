set names utf8;


create table t_active( 
    uid int unsigned not null comment '用户ID',
    sail_times int unsigned not null comment '出航次数',
    cook_times int unsigned not null comment '厨房生产次数',
    copy_atk_times int unsigned not null comment '副本战斗次数',
    elite_atk_times int unsigned not null comment '精英副本战斗次数',
    conquer_times int unsigned not null comment '港口征服次数',
    port_atk_times int unsigned not null comment '港口攻打次数',
    arena_times int unsigned not null comment '竞技场攻打次数',
    play_slave_times int unsigned not null comment '调教下属次数',
    order_times int unsigned not null comment '订单次数',
    hero_rapid_times int unsigned not null comment '伙伴突飞次数',
    day_task_times int unsigned not null comment '每日任务次数',
    fetch_salary int unsigned not null comment '领取工资',
    reinforce_times int unsigned not null comment '装备强化次数',
    explore_times int unsigned not null comment '宝石探索次数',
    treasure_times int unsigned not null comment '寻宝次数',
    smelting_times int unsigned not null comment '装备制作次数',
    talks_times int unsigned not null comment '会谈次数',
    resource_times int unsigned not null comment '占领资源次数',
    donate_times int unsigned not null comment '捐献次数',
    rob_times int unsigned not null comment '打劫次数',
    goodwill_gift_times int unsigned not null comment '金币赠送好感度礼物次数',
    prized_num int unsigned not null comment "已经领取的奖励个数",
    update_time int unsigned not null comment "上次表更新的时刻",
    va_active_info blob not null comment '如你所见, 防备策划们其他配置用的',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;