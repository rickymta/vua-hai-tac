set names utf8;
create table if not exists t_allblue(
	uid int unsigned not null comment '用户id',
	va_belly_times blob not null comment '5个区域的贝里采集当天使用次数',
	gold_times int unsigned not null comment '金币采集当天使用次数  暂时未使用 预留',
    collect_time int unsigned not null comment '最后一次采集时间',
    status tinyint unsigned not null comment '数据是否已经被删除， 0 被删除， 1 正常',
    monster_id int unsigned not null comment '怪物id',
    atkmonster_fail_times int unsigned not null comment '攻击海怪失败次数',
    va_farmfish_queueInfo blob not null comment '养鱼队列信息',
    farmfish_times int unsigned not null comment '当天使用的养鱼次数',
    farmfish_times_changeflg int unsigned not null comment '当天使用的养鱼次数 -> 可以使用次数flg',
    farmfish_tftimes int unsigned not null comment '当天使用的偷鱼次数',
    farmfish_wftimes int unsigned not null comment '当天使用的祝福次数',
    farmfish_wdftimes int unsigned not null comment '当天已经被祝福的次数',
	farmfish_time int unsigned not null comment '最后一次养鱼时间',
	before_vip int unsigned not null comment '用户上一次的VIP等级',
	primary key(uid)
)engine = InnoDb default charset utf8;