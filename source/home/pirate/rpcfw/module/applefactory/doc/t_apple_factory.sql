/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-28 00:13:13
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_apple_factory
-- ----------------------------
DROP TABLE IF EXISTS `t_apple_factory`;
CREATE TABLE `t_apple_factory` (
  `uid` int(10) unsigned NOT NULL,
  `apple_experience` int(10) NOT NULL DEFAULT '0',
  `demon_kernel` int(10) unsigned NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
