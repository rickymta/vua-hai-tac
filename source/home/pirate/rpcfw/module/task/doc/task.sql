set names utf8;
create table if not exists t_task(
	kid int unsigned not null comment 'task id',
	taskId int unsigned not null comment 'task template id',
	uid int unsigned not null comment 'user id',
	complete_time int unsigned not null default 0 comment '完成时间',
	status int unsigned not null default 1 comment '状态， 0：删除，1:已接，3：已接，4：完成',
	va_task blob not null comment 'array',
	primary key(kid),
	index(uid, taskId)
)engine = InnoDb default charset utf8;

CREATE TABLE IF NOT EXISTS `t_task_0` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_1` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_2` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_3` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_4` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_5` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_6` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_7` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_8` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_9` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_10` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_11` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_12` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_13` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_14` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_15` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_16` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_17` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_18` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_19` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_20` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_21` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_22` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_23` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_24` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_25` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_26` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_27` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_28` LIKE `t_task`;

CREATE TABLE IF NOT EXISTS `t_task_29` LIKE `t_task`;

