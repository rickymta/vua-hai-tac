create table t_constellation_info (

uid int unsigned not null comment '用户id',

cons_id int unsigned not null comment '星座的id',

cons_lev int unsigned not null comment '该星座的等级',

cons_stat tinyint unsigned not null comment '该星座的状态 0未激活 1可以激活 2已激活 ',

cons_type tinyint unsigned not null comment '该星座的类型  1主星座  0天赋星座',

all_levlup_exp int unsigned not null comment '升级该天赋星座所用过的所有经验',

primary key(uid, cons_id)

)engine = InnoDb default charset utf8;