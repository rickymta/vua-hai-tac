/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-26 04:33:20
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_horse_decoration
-- ----------------------------
DROP TABLE IF EXISTS `t_horse_decoration`;
CREATE TABLE `t_horse_decoration` (
  `uid` int(10) NOT NULL,
  `resource` int(10) NOT NULL DEFAULT '0',
  `va_info` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
