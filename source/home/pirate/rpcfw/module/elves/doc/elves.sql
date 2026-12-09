set names utf8;

create table if not exists t_elves
(
	uid	int unsigned not null comment 'uid',
	model_level int unsigned not null comment '使用次等级的模型',
	exp int unsigned not null comment 'exp',
	exp_compute_time int not null comment '计算经验时间',
	va_elves blob not null comment '',
	primary key(uid)
)default charset utf8 engine = InnoDb;