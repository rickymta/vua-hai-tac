set names utf8;


create table t_kitchen( 
    uid int unsigned not null comment "用户ID",
    cook_cd_time int unsigned not null comment "制作冷却结束时间",
    order_cd_time int unsigned not null comment "订单冷却结束时间",
    lv int unsigned not null comment "厨艺等级",
    exp int unsigned not null comment "当前经验",
    gold_cook_times int unsigned not null comment "当日金币制作的次数",
    gold_cook_date int unsigned not null comment "最近一次金币制作的日期",
    cook_times int unsigned not null comment "当日制作次数",
    cook_date int unsigned not null comment "最近一次的制作日期",
    cook_accumulate int unsigned not null comment "累计的制作次数",
    be_order_times int unsigned not null comment "当日被订单次数",
    order_times int unsigned not null comment "当日下订单次数",
    order_date int unsigned not null comment "最近订单或者被订单日期",
    order_accumulate int unsigned not null comment "累计的订单次数",
    va_kitchen_info blob not null comment "所有菜肴的库存 stock",
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;