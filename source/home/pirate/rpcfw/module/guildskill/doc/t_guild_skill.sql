/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-26 23:28:24
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_guild_skill
-- ----------------------------
DROP TABLE IF EXISTS `t_guild_skill`;
CREATE TABLE `t_guild_skill` (
  `uid` int(10) unsigned NOT NULL,
  `TechPoint` int(10) unsigned NOT NULL,
  `times` tinyint(3) unsigned NOT NULL,
  `time` int(10) unsigned NOT NULL,
  `va_level` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
