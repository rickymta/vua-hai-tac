-- Bảng cho các hoạt động sự kiện viết lại (docs/activities-events/README.md). DB: pirate20002.
-- t_user_outlet / t_server_outlet đã có sẵn trong DB gốc.
CREATE TABLE IF NOT EXISTS `t_weekcard` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `buy_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lúc mua thẻ',
  `reward_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần lĩnh gần nhất',
  `reward_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần đã lĩnh của thẻ hiện tại',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `t_taskfight` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `cur_day` int(10) unsigned NOT NULL DEFAULT '1' COMMENT 'nhiệm vụ (ngày) đang làm',
  `cur_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'tiến độ nhiệm vụ đang làm',
  `va_finished` blob NOT NULL COMMENT '{ngày: 0 chờ lĩnh | 1 đã lĩnh}',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `t_bounty` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `point` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm wanted tích luỹ trong kỳ',
  `exchanged` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm đã đổi vật phẩm',
  `va_today` blob NOT NULL COMMENT '{day, ops: {thao tác: điểm hôm nay}, gold_rest}',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`),
  KEY `aid_point` (`aid`, `point`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Phần B: cấu hình hoạt động do trang quản trị ghi (ActivityMgr::save) và đánh dấu kỳ đã chốt thưởng.
CREATE TABLE IF NOT EXISTS t_activity_cfg (
  name varchar(32) NOT NULL,
  va_cfg blob NOT NULL,
  version int unsigned NOT NULL DEFAULT 0,
  update_time int unsigned NOT NULL DEFAULT 0,
  update_by varchar(32) NOT NULL DEFAULT '',
  PRIMARY KEY (name)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS t_activity_settle (
  name varchar(32) NOT NULL,
  aid int unsigned NOT NULL,
  settle_time int unsigned NOT NULL DEFAULT 0,
  PRIMARY KEY (name, aid)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Thế Giới Tầm Bảo / Quay thưởng vui vẻ (module/turntable, docs/activities-events/b3-turntable.md).
CREATE TABLE IF NOT EXISTS `t_turntable` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `day` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'ngày game thứ mấy của kỳ (qua 4h sáng)',
  `free_roll` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt quay miễn phí đã dùng hôm nay',
  `free_refresh` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt làm mới miễn phí đã dùng hôm nay',
  `gold_roll` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt quay vàng đã dùng hôm nay',
  `gold_refresh` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt làm mới vàng đã dùng hôm nay',
  `last_prior` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'id thưởng trúng gần nhất, vòng cao cấp',
  `last_minor` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'id thưởng trúng gần nhất, vòng thường',
  `va_wheel` blob NOT NULL COMMENT '{type 1..4: [12 id thưởng]}',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `t_turntable_pond` (
  `aid` int(10) unsigned NOT NULL COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `belly` bigint(20) unsigned NOT NULL DEFAULT '0' COMMENT 'Beri trong hũ',
  `va_winners` blob NOT NULL COMMENT '[{uname, bellyNum}] người trúng hũ gần nhất',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`aid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- H.tặc cào trúng thưởng (module/scratchcard, docs/activities-events/b3-scratch.md)
CREATE TABLE IF NOT EXISTS `t_scratchcard` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `day` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'mốc ngày game của times',
  `times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số ô đã cào trong ngày',
  `refresh_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lúc sinh bảng thưởng',
  `va_board` blob NOT NULL COMMENT '3 nhóm x 5 ô [{rewardId, status}]',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Cào trúng thưởng (module/lottery)
CREATE TABLE IF NOT EXISTS `t_lottery` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `day` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'mốc ngày game của free_used/gold_used',
  `free_used` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt đổi thẻ miễn phí đã dùng hôm nay',
  `gold_used` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt đổi thẻ bằng vàng đã dùng hôm nay',
  `point` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'điểm phúc lợi của kỳ',
  `va_card` blob NOT NULL COMMENT 'thẻ hiện tại {type, rows, lucky}',
  `va_shop` blob NOT NULL COMMENT '{id cửa hàng: số lần đã đổi}',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- exactivity: 4 HĐ chrismasWelfare.xml (docs/activities-events/b3-exactivity.md)
CREATE TABLE IF NOT EXISTS `t_exactivity` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `type` int(10) unsigned NOT NULL COMMENT 'type trong chrismasWelfare.xml (1..5)',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `day_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'mốc ngày game của day_num',
  `day_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần đã dùng hôm nay',
  `total_num` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần đã dùng cả kỳ',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`, `type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

CREATE TABLE IF NOT EXISTS `t_exactivity_blessing` (
  `uid` int(10) unsigned NOT NULL COMMENT 'người gửi loa',
  `time` int(10) unsigned NOT NULL COMMENT 'lúc gửi',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ exactivity_xmas',
  `uname` varchar(64) NOT NULL DEFAULT '',
  `msg` varchar(512) NOT NULL DEFAULT '' COMMENT 'lời chúc (đã bỏ thẻ html)',
  `va_items` blob NOT NULL COMMENT '[{item_template_id, item_num}] đã thưởng',
  PRIMARY KEY (`uid`, `time`),
  KEY `aid_time` (`aid`, `time`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
