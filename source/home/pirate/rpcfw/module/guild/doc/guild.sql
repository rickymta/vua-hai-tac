create table if not exists t_guild(
	guild_id int unsigned not null comment '公会id',
	name char(32) not null comment '工会名称',
	group_id int unsigned not null comment '阵营id',
	creator_uid int unsigned not null comment '公会的创始人uid',
	create_time int unsigned not null comment '创建时间',
	president_uid int unsigned not null comment '会长uid',
	gold_member_num smallint unsigned not null comment '金币人员上限次数',
	default_tech tinyint unsigned not null comment '默认研发科技id',
	guild_level int unsigned not null comment '公会等级',
	guild_data int unsigned not null comment '公会经验',
	exp_level int unsigned not null comment '公会经验等级',
	exp_data int unsigned not null comment '公会经验目前经验',
	experience_level int unsigned not null comment '公会阅历等级',
	experience_data int unsigned not null comment '公会阅历等级',
	resource_level int unsigned not null comment '资源战等级',
	resource_data int unsigned not null comment '资源战数据',
	banquet_level int unsigned not null comment '公会宴会等级',
	reward_point int unsigned not null comment '分会积分',
	current_emblem_id int unsigned not null comment '会徽id',
	last_level_time int unsigned not null comment '最后一次升级时间',
	last_banquet_time int unsigned not null comment '最后一次举办宴会的时间',
	week_contribute_data int unsigned not null comment '公会周贡献',
	last_contribute_time int unsigned not null comment '最后一次贡献时间',
	status int unsigned not null comment '公会状态',
	vip_reward_time int unsigned not null comment '公会计算vip的时间',
	va_info blob not null comment '公会所有不确定的信息，包括公会宣言以及公告，已经拥有的会徽',
	primary key(guild_id),
	unique key(name)
)engine = InnoDb default charset utf8 comment '工会表';


create table t_guild_member(
	uid int unsigned not null comment '用户uid',
	guild_id int unsigned not null comment '公会id',
	role_type int unsigned not null comment '公会职务,1表示会长，2表示副会长',
	contribute_data int unsigned not null default 0 comment '公会贡献值',
	day_belly_num int unsigned not null comment '当天贝里贡献累积',
	last_belly_time int unsigned not null comment '最后一次贝里贡献时间',
	last_gold_time int unsigned not null comment '最后一次金币贡献时间',
	last_banquet_time int unsigned not null comment '最后一次参加宴会的时间',
	status int unsigned not null comment '公会成员',
	va_info blob not null comment '成员其他信息',
	primary key(uid),
	key(guild_id)
)engine = InnoDb default charset utf8 comment '记录工会的成员情况';


create table t_guild_record(
	grid int unsigned not null comment '工会记录id',
	guild_id int unsigned not null comment '公会id',
	uid int unsigned not null comment '成员id',
	contribute_type tinyint unsigned not null comment '贡献类型',
	contribute_data int unsigned not null comment '贡献数量',
	contribute_tech int unsigned not null comment '贡献科技',
	contribute_time int unsigned not null comment '贡献时间',
	primary key(grid),
	key(guild_id)
)engine = InnoDb default charset utf8 comment '工会记录，记录成员的贡献情况';


create table t_guild_apply(
	uid int unsigned not null comment '申请人id',
	guild_id int unsigned not null comment '申请工会id',
	apply_time int unsigned not null comment '申请时间',
	status tinyint unsigned not null comment '申请状态',
	primary key(uid, guild_id),
	key(guild_id)
)engine = InnoDb default charset utf8 comment '工会申请纪录';

