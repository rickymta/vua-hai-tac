-- Bảng cho 3 event nhóm 3 "thẻ bài / lời chúc" (docs/activities-events/b3-cards.md). DB: pirate20002.
-- Thu thập lời chúc (gatherweal) không cần bảng: chỉ trừ chữ trong túi, cho vật phẩm.

-- Thu thập thẻ bài: số lần bổ sung thẻ bằng vàng của mỗi bộ trong kỳ HĐ (aid).
CREATE TABLE IF NOT EXISTS `t_card_activity` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `set_id` int(10) unsigned NOT NULL COMMENT 'id bộ thẻ (card_set.xml)',
  `aid` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'kỳ HĐ (timestamp bắt đầu)',
  `buy_times` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'số lần bổ sung trong kỳ aid',
  `buy_time` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lần bổ sung cuối',
  PRIMARY KEY (`uid`, `set_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Vui đoán thẻ bài: lượt đặt của người chơi mỗi kỳ (aid = timestamp lúc mở cược trong ngày).
CREATE TABLE IF NOT EXISTS `t_cardguess_bet` (
  `uid` int(10) unsigned NOT NULL COMMENT 'uid',
  `aid` int(10) unsigned NOT NULL COMMENT 'kỳ',
  `free_used` int(10) unsigned NOT NULL DEFAULT '0' COMMENT 'lượt miễn phí đã dùng',
  `va_bets` blob NOT NULL COMMENT '{tổ hợp 1..3: {cards: "a,b,c", times}}',
  `rewarded` tinyint(3) unsigned NOT NULL DEFAULT '0' COMMENT '1 = đã nhận thưởng',
  `update_time` int(10) unsigned NOT NULL DEFAULT '0',
  PRIMARY KEY (`uid`, `aid`),
  KEY `aid` (`aid`),
  KEY `uid_rewarded` (`uid`, `rewarded`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Vui đoán thẻ bài: kết quả mở thưởng mỗi kỳ (khoá chính aid: chỉ rút một lần).
CREATE TABLE IF NOT EXISTS `t_cardguess_draw` (
  `aid` int(10) unsigned NOT NULL COMMENT 'kỳ',
  `cardkey` varchar(32) NOT NULL DEFAULT '' COMMENT '3 thẻ trúng "a,b,c" theo thứ tự',
  `draw_time` int(10) unsigned NOT NULL DEFAULT '0',
  `va_winusers` blob NOT NULL COMMENT '[{uid, name, rank}] tối đa 3 người',
  PRIMARY KEY (`aid`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
