set names utf8;


create table t_talks( 
    uid int unsigned not null comment '用户ID',
    talk_times int unsigned not null comment '已经使用过的会谈次数',
    talk_accumulate int unsigned not null comment "累计的会谈次数",
    talk_date int unsigned not null comment "最近一次会谈的日期",
    refresh_times int unsigned not null comment '现在累计的金币刷新次数',
    refresh_date int unsigned not null comment "最近一次刷新的日期",
    open_free_mode int  unsigned not null comment "是否开启免费模式",
    va_talks_info blob not null comment '会谈窗口  => 当前的事件ID (talk_win)，  已经出现过的英雄列表(out_heros)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid)
)default charset utf8 engine = InnoDb;