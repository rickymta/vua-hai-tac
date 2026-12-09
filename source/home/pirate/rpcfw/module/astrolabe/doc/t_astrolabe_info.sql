create table t_astrolabe_info (

uid int unsigned not null comment '用户id',

ast_id int unsigned not null comment '星盘的id',

ast_type int unsigned not null comment '星盘的类型,0基本星盘 1 天赋星盘',

ast_lev int unsigned not null comment '只针对基本星盘，星盘的等级',

ast_stat int unsigned not null comment '星盘的状态 0未激活 1可以激活 2已激活 3已装备 ',

skill_stat int unsigned not null comment '星盘对应的普通技能状态  0为激活 1已激活 ',

exp_time int unsigned not null comment '每天可以根据主星盘的等级给玩家一定经验,记录领取的时间',

all_levlup_exp int unsigned not null comment '升级主星盘所用过的所有经验',

primary key(uid, ast_id)

)engine = InnoDb default charset utf8;