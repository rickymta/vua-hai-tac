/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-11-04 21:04:56
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_element_sys
-- ----------------------------
DROP TABLE IF EXISTS `t_element_sys`;
CREATE TABLE `t_element_sys` (
  `uid` int(10) unsigned NOT NULL,
  `element_exp` int(10) unsigned NOT NULL,
  `element_score` int(10) unsigned NOT NULL,
  `playtimes` tinyint(3) unsigned NOT NULL,
  `movetimes` tinyint(3) unsigned NOT NULL,
  `refreshtimes` tinyint(3) unsigned NOT NULL,
  `goldrefreshtimes` tinyint(3) unsigned NOT NULL,
  `time` int(10) unsigned NOT NULL,
  `va_info` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
