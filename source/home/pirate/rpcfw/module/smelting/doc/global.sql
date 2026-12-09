set names utf8;


create table t_global(
    sq_id int unsigned not null comment '连续番号，做key使用',
    value_1 int unsigned not null comment '第一个值',
    value_2 int unsigned not null comment '第二个值',
    value_3 int unsigned not null comment '第三个值',
    module_name char (20) not null comment "模块名称",
    primary key(sq_id)
)default charset utf8 engine = InnoDb;