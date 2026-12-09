/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-11-04 21:30:23
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_exchange_shop
-- ----------------------------
DROP TABLE IF EXISTS `t_exchange_shop`;
CREATE TABLE `t_exchange_shop` (
  `uid` int(10) unsigned NOT NULL COMMENT '用户ID',
  `starpoint` int(10) unsigned NOT NULL,
  `bindPoint` int(10) unsigned NOT NULL,
  `unbindPoint` int(10) unsigned NOT NULL,
  `contribute` int(10) unsigned NOT NULL,
  `heroPoint` int(10) unsigned NOT NULL,
  `resource` int(10) unsigned NOT NULL,
  `va_exchange_item_info` blob NOT NULL COMMENT '兑换物品的信息',
  `status` tinyint(3) unsigned NOT NULL COMMENT '数据是否已经被删除， 0 被删除， 1 正常',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
