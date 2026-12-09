set names utf8;

create table t_explore(
	uid int unsigned not null comment 'uid',	
	exploreId int unsigned not null comment 'expore id',
	explore_time int unsigned not null comment '探索时间',
	integral int unsigned not null default 0 comment '探索积分',
	va_explore blob not null comment 'array(pos=>array(1,0,0,0), items=>array())',
	primary key(uid, exploreId)
)engine = InnoDb default charset utf8;
