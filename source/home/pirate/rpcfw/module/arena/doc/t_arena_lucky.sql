set names utf8;
create table if not exists t_arena_lucky(
	begin_date int unsigned not null comment '开始日期 20110918',
	va_lucky blob not null comment 'array(array("positoin"=>pos, "gold"=>gold, "uid"=>uid, "uname"=>uname)))',
	primary key(begin_date)
)engine = InnoDb default charset utf8;