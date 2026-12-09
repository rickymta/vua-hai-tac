/*
Navicat MySQL Data Transfer

Source Server         : 192.168.0.142_3306
Source Server Version : 50159
Source Host           : 192.168.0.142:3306
Source Database       : pirate20002

Target Server Type    : MYSQL
Target Server Version : 50159
File Encoding         : 65001

Date: 2017-10-15 18:27:19
*/

SET FOREIGN_KEY_CHECKS=0;

-- ----------------------------
-- Table structure for t_gem_matrix
-- ----------------------------
DROP TABLE IF EXISTS `t_gem_matrix`;
CREATE TABLE `t_gem_matrix` (
  `uid` int(10) unsigned NOT NULL,
  `score` int(10) unsigned NOT NULL,
  `count` int(10) unsigned NOT NULL,
  `elite` int(10) unsigned NOT NULL,
  `level` tinyint(3) unsigned NOT NULL,
  `todaybomb` int(10) unsigned NOT NULL,
  `optime` int(10) unsigned NOT NULL,
  `va_info` blob NOT NULL,
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
