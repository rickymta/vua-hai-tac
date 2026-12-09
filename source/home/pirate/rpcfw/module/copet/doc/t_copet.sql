/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-11 02:41:20
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_copet
-- ----------------------------
DROP TABLE IF EXISTS `t_copet`;
CREATE TABLE `t_copet` (
  `uid` int(10) unsigned NOT NULL COMMENT '用户ID',
  `cd_time` int(10) unsigned NOT NULL COMMENT '冷却结束时间',
  `cd_status` char(1) NOT NULL COMMENT 'CD状态',
  `pet_slots` int(10) unsigned NOT NULL COMMENT '可以装备宠物个数',
  `warehouse_slots` int(10) unsigned NOT NULL COMMENT '现有的仓库的个数',
  `cur_pet` int(10) unsigned NOT NULL COMMENT '当前装备的宠物ID',
  `va_pet_info` blob NOT NULL COMMENT '所有宠物信息  => 包括ID,模板ID和等级，当前经验，训练开始时间(是否正在训练)，当前余下的领悟点 => (skill_info)技能ID,技能等级，锁定状态',
  `status` tinyint(3) unsigned NOT NULL COMMENT '数据是否已经被删除， 0 被删除， 1 正常',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
