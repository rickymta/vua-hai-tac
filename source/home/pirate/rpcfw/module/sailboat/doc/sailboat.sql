set names utf8;


create table t_sailboat( 
    uid int unsigned not null comment "用户ID",
    boat_type int unsigned not null comment '主船类别,记录当前使用的主船图纸',
    cannon_item_id int unsigned not null comment '船首武器的ID',
    wallpiece_item_id int unsigned not null comment '舷炮武器的ID',
    figurehead_item_id int unsigned not null comment '船首像的ID',
    sails_item_id int unsigned not null comment '风帆的ID',
    armour_item_id int unsigned not null comment '装甲的ID',
    va_boat_info blob not null comment '所有舱室的ID和等级(cabin_id_lv)/所有建筑队列的状态和结束时间(list_info)/所有已经开启的图纸(all_design)/所有当前适用的已开启图纸(now_design)/当前装备的技能(now_skill)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;