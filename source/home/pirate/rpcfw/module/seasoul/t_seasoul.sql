/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-11-04 21:14:07
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_seasoul
-- ----------------------------
DROP TABLE IF EXISTS `t_seasoul`;
CREATE TABLE `t_seasoul` (
  `uid` int(10) NOT NULL,
  `seasoul_num` int(10) NOT NULL,
  `va_seasoul` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
