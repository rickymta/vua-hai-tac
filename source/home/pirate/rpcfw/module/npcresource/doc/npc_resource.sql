CREATE TABLE IF NOT EXISTS `t_npc_resource_info`
(
	`page_id`						int(10) unsigned not null comment '页ID',
	`resource_id`					int(10) unsigned not null comment '资源ID',
	`pirate_id`						int(10) unsigned not null comment '该矿对应的海贼团id，凌晨4点重置',
	`uid`							int(10) unsigned not null comment '占领的用户ID,若为1则为NPC占领',
	`army_id`						int(10) unsigned not null comment '用户占领该矿后，部队id就确定下来，后续的npc进攻都由该部队id发起',
	`occupy_time`					int(10) unsigned not null comment '占领时间',
	`due_timer`						int(10) unsigned not null comment '这个矿到期的timer',
	`next_npc_timer`				int(10) unsigned not null comment '下一次NPC	攻占的timer',
	`npc_count`						int(10) unsigned not null comment '玩家占领后，被npc攻占了多少次',
	`plunder_count`					int(10) unsigned not null comment '该矿被掠夺的次数',
	 primary key(`page_id`,`resource_id`),
	 key(`uid`)
)default charset utf8 engine = InnoDb;

CREATE TABLE IF NOT EXISTS `t_npc_resource_user`
(
	`uid`							int(10) unsigned not null comment '用户ID',
	`occupy_count`					int(10) unsigned not null comment '可占领次数',
	`last_occupy_time`				int(10) unsigned not null comment '上次成功占领的时间',
	`plunder_count`					int(10) unsigned not null comment '可掠夺次数',
	`last_plunder_time`				int(10) unsigned not null comment '上次成功掠夺时间',
	`plunder_cool_time`				int(10) unsigned not null comment '掠夺失败冷却时间',
	`manual_cool_time`				int(10) unsigned not null comment '手动点npc战斗的冷却cd',
	`last_battle_time`				int(10) unsigned not null comment '上次战报时间',
	`va_battle_info`				blob not null  comment '玩家的战报信息，凌晨4点重置',
	 primary key(`uid`)
)default charset utf8 engine = InnoDb;

