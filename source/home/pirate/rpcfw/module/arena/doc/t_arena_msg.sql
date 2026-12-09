set names utf8;
create table if not exists t_arena_msg(
	id int unsigned auto_increment not null comment '消息唯一标示',
	attack_uid int unsigned not null comment 'attack uid',
	attack_name char(20) not null comment 'attack name',
	defend_uid int unsigned not null comment 'defend uid',
	defend_name char(20) not null comment 'defend name',
	attack_time int unsigned not null comment 'attack time',
	attack_position int unsigned not null comment '进攻方排名',
	defend_position int unsigned not null comment '防守方排名',
	attack_res int unsigned not null comment '挑战结果',
	attack_replay int unsigned not null comment '战报id',
	primary key(id),
	index(attack_uid, attack_time),
	index(defend_uid, attack_time),
	index(attack_time)
)engine = InnoDb default charset utf8;