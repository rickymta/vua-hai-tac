set names utf8;

create table t_pet( 
    uid int unsigned not null comment '用户ID',
    cd_time int unsigned not null comment "冷却结束时间",
    cd_status char not null comment "CD状态",
    pet_slots int unsigned not null comment "可以装备宠物个数",
    train_slots int unsigned not null comment "可以训练宠物个数",
    warehouse_slots int unsigned not null comment "现有的仓库的个数",
    rapid_times int unsigned not null comment "当日金币突飞的次数",
    rapid_date int unsigned not null comment "最近一次金币突飞的日期",
    cur_pet int unsigned not null comment "当前装备的宠物ID",
    va_pet_info blob not null comment '所有宠物信息  => 包括ID, 模板ID, 等级(lv), 当前经验(exp), 成长值(grow_up_exp), 成长等级(grow_up_lv), 是否在仓库(in_warehouse), 训练开始时间(是否正在训练), 当前余下的领悟点 => (skill_info)技能ID,技能等级,锁定状态, 当前资质(qualifications)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;