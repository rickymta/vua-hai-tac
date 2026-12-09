set names utf8;


create table t_copy( 
    uid int unsigned not null comment "玩家ID",
    copy_id int unsigned not null comment "副本ID",
    raid_times int unsigned not null default '0' comment "玩此副本的次数",
    score int unsigned not null comment "当前副本得分",
    prized_num int unsigned not null default '0' comment "已经领取的奖励个数",
    va_copy_info blob not null comment '当前打到的部队ID(progress)/击败部队的ID和次数(defeat_id_times)/击败部队的最好成绩(id_appraisal)/已经达成的奖励ID数组(prize_ids)',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(uid, copy_id)
)default charset utf8 engine = InnoDb;