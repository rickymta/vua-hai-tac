set names utf8;

create table t_daytask_task(
	id int unsigned auto_increment not null comment 'day task id',
	taskId int unsigned not null comment 'day task template id',
	uid int unsigned not null comment 'user id',
	pos int unsigned not null comment '位置',
	refresh_time int unsigned not null comment '刷新时间，等于daytask.refresh_time 为有效数据',
	complete_time int unsigned not null  comment '完成时间',
	status int unsigned not null comment '状态， 0：删除，1:可提交，3：已接，4：完成',
	count int unsigned not null default 0 comment '操作次数',
	primary key(id),
	index(uid, taskId, refresh_time),
	index(refresh_time)
)engine = InnoDb default charset utf8;
