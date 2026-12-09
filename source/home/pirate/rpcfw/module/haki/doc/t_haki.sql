/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-29 22:02:13
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_haki
-- ----------------------------
DROP TABLE IF EXISTS `t_haki`;
CREATE TABLE `t_haki` (
  `uid` int(10) unsigned NOT NULL,
  `scene_level` int(10) unsigned NOT NULL DEFAULT '0',
  `bellyTimes` tinyint(10) unsigned NOT NULL DEFAULT '0',
  `goldTimes` int(10) unsigned NOT NULL DEFAULT '0',
  `time` int(10) unsigned NOT NULL,
  `va_hakiInfo` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
