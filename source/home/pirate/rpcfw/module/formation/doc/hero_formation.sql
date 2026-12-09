set names utf8;

create table t_hero_formation(
	uid int unsigned not null  comment '用户id',
	fid int unsigned not null  comment '阵型id',
	level int unsigned not null  comment '阵型等级',
    hid1 int unsigned not null default 0 comment '此位置的英雄id',
    hid2 int unsigned not null default 0 comment '此位置的英雄id',
    hid3 int unsigned not null default 0 comment '此位置的英雄id',
    hid4 int unsigned not null default 0 comment '此位置的英雄id',
    hid5 int unsigned not null default 0 comment '此位置的英雄id',
    hid6 int unsigned not null default 0 comment '此位置的英雄id',
    hid7 int unsigned not null default 0 comment '此位置的英雄id',
    hid8 int unsigned not null default 0 comment '此位置的英雄id',
    hid9 int unsigned not null default 0 comment '此位置的英雄id',
    primary key(uid, fid)
)engine = InnoDb default charset utf8;
