set names utf8;

create table t_switch(
	uid int unsigned not null comment 'user id',
	data0 int unsigned not null comment '',
	data1 int unsigned not null comment '',
	data2 int unsigned not null comment '',
	reward0 int unsigned not null comment '',
	reward1 int unsigned not null comment '',
	reward2 int unsigned not null comment '',
	primary key(uid)
)engine = InnoDb default charset utf8;