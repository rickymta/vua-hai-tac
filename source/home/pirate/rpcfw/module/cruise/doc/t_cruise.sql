/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-25 05:23:10
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_cruise
-- ----------------------------
DROP TABLE IF EXISTS `t_cruise`;
CREATE TABLE `t_cruise` (
  `uid` int(10) unsigned NOT NULL,
  `carved_stone` int(10) unsigned NOT NULL,
  `reduction_stone` int(10) unsigned NOT NULL,
  `free_dice_times` tinyint(10) NOT NULL,
  `gold_dice_times` tinyint(10) unsigned NOT NULL,
  `dice_time` int(10) unsigned NOT NULL,
  `va_node_info` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
