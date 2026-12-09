set names utf8;
CREATE TABLE IF NOT EXISTS t_olympic( 
    sign_up_index int unsigned not null comment '报名位置',
    group_id int unsigned not null comment '阵营ID',
    uid int unsigned not null comment '用户ID',
    final_rank int unsigned not null comment '比赛结果名次',
    status tinyint unsigned not null comment "数据是否已经被删除， 0 被删除， 1 正常",
    primary key(sign_up_index, group_id)
)default charset utf8 engine = InnoDb;

insert into t_olympic values (0, 1, 0, 0, 1);
insert into t_olympic values (1, 1, 0, 0, 1);
insert into t_olympic values (2, 1, 0, 0, 1);
insert into t_olympic values (3, 1, 0, 0, 1);
insert into t_olympic values (4, 1, 0, 0, 1);
insert into t_olympic values (5, 1, 0, 0, 1);
insert into t_olympic values (6, 1, 0, 0, 1);
insert into t_olympic values (7, 1, 0, 0, 1);
insert into t_olympic values (0, 2, 0, 0, 1);
insert into t_olympic values (1, 2, 0, 0, 1);
insert into t_olympic values (2, 2, 0, 0, 1);
insert into t_olympic values (3, 2, 0, 0, 1);
insert into t_olympic values (4, 2, 0, 0, 1);
insert into t_olympic values (5, 2, 0, 0, 1);
insert into t_olympic values (6, 2, 0, 0, 1);
insert into t_olympic values (7, 2, 0, 0, 1);
insert into t_olympic values (0, 3, 0, 0, 1);
insert into t_olympic values (1, 3, 0, 0, 1);
insert into t_olympic values (2, 3, 0, 0, 1);
insert into t_olympic values (3, 3, 0, 0, 1);
insert into t_olympic values (4, 3, 0, 0, 1);
insert into t_olympic values (5, 3, 0, 0, 1);
insert into t_olympic values (6, 3, 0, 0, 1);
insert into t_olympic values (7, 3, 0, 0, 1);
insert into t_olympic values (0, 4, 0, 0, 1);
insert into t_olympic values (1, 4, 0, 0, 1);
insert into t_olympic values (2, 4, 0, 0, 1);
insert into t_olympic values (3, 4, 0, 0, 1);
insert into t_olympic values (4, 4, 0, 0, 1);
insert into t_olympic values (5, 4, 0, 0, 1);
insert into t_olympic values (6, 4, 0, 0, 1);
insert into t_olympic values (7, 4, 0, 0, 1);