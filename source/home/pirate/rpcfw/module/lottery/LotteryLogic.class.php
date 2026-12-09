<?php
/**
 * Cào trúng thưởng (docs/activities-events/b3-scratch.md).
 *
 * Mỗi thẻ ngẫu nhiên một trong hai cách chơi:
 *   1. 4 hàng, mỗi hàng: số của tôi, số hệ thống, phần thưởng. Số của tôi lớn hơn thì trúng phần thưởng.
 *   2. 2 số trúng thưởng và 6 thẻ (số, phần thưởng). Số của thẻ trùng một số trúng thưởng thì trúng.
 * Mỗi ô thưởng rút từ 'prize' (guaguale.xml) theo trọng số; rút ra vật phẩm 0 là không trúng, khi đó ô thưởng
 * hiện một món rút từ 'show' và các số được sinh sao cho thua. Thưởng phát khi hàng/thẻ được cào hết.
 * Đổi thẻ: 'free_card' lượt miễn phí mỗi ngày game (04:00), sau đó 'card_cost' vàng (tối đa 'max_card' lượt).
 * Mỗi vàng tiêu được 'gold_point' điểm phúc lợi, đổi vật phẩm ở cửa hàng (guaguale_shop.xml, exchangeshop
 * loại 'scratchcardshop'). Điểm gắn với kỳ hoạt động: sang kỳ mới thì về 0.
 */
class LotteryLogic
{
	const DEF_START = '20200430100000';
	const DEF_END = '20990506235959';
	const SHOP_TYPE = 'scratchcardshop';

	const ROWS = 4;		// cách 1
	const CARDS = 6;	// cách 2
	const BATCH_MAX = 100;

	public static function window($now = 0)
	{
		return ActivityMgr::window('lottery', self::DEF_START, self::DEF_END, $now);
	}

	/** Dòng guaguale.xml client đang dùng (dòng đầu chứa $now, không có thì dòng 0). */
	public static function round($now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$ret = LotteryConf::$ROUNDS[0];
		foreach (LotteryConf::$ROUNDS as $r)
		{
			if ($now > ActivityMgr::toTime($r['open']) && $now < ActivityMgr::toTime($r['end']))
			{
				$ret = $r;
				break;
			}
		}
		// bỏ vật phẩm client có mà máy chủ không có (vd. 1100823 Mảnh Cerberus), nếu không sẽ không phát được
		foreach (array('prize', 'show') as $k)
		{
			$list = array();
			foreach ($ret[$k] as $p)
			{
				if (intval($p[0]) == 0 || isset(btstore_get()->ITEMS[intval($p[0])]))
				{
					$list[] = $p;
				}
			}
			$ret[$k] = $list;
		}
		return $ret;
	}

	/** Phần tử của danh sách [id, num, trọng số] theo trọng số. */
	private static function pickTriple($list)
	{
		$w = array();
		foreach ($list as $k => $t)
		{
			$w[$k] = $t[2];
		}
		$k = ScratchCardLogic::pick($w);
		return $k === null ? array(0, 0, 0) : $list[$k];
	}

	/** Một ô thưởng: array(trúng?, id, num). */
	private static function drawPrize($round)
	{
		$p = self::pickTriple($round['prize']);
		if (intval($p[0]) > 0 && intval($p[1]) > 0)
		{
			return array(1, intval($p[0]), intval($p[1]));
		}
		$s = self::pickTriple($round['show']);
		return array(0, intval($s[0]), intval($s[1]));
	}

	/** Sinh thẻ mới (cách chơi ngẫu nhiên). */
	public static function genCard($round)
	{
		$min = $round['min'];
		$max = $round['max'];
		if (mt_rand(1, 2) == 1)
		{
			$rows = array();
			for ($i = 0; $i < self::ROWS; $i++)
			{
				list($win, $id, $num) = self::drawPrize($round);
				if ($win)
				{
					$n2 = mt_rand($min, $max - 1);
					$n1 = mt_rand($n2 + 1, $max);
				}
				else
				{
					$n1 = mt_rand($min, $max);
					$n2 = mt_rand($n1, $max);
				}
				$rows[] = array('n1' => $n1, 'n2' => $n2, 'id' => $id, 'num' => $num, 'win' => $win,
					'open' => array(0, 0, 0), 'got' => 0);
			}
			return array('type' => 1, 'rows' => $rows);
		}
		$a = mt_rand($min, $max);
		do
		{
			$b = mt_rand($min, $max);
		}
		while ($b == $a);
		$cards = array();
		for ($i = 0; $i < self::CARDS; $i++)
		{
			list($win, $id, $num) = self::drawPrize($round);
			if ($win)
			{
				$n = mt_rand(0, 1) ? $a : $b;
			}
			else
			{
				do
				{
					$n = mt_rand($min, $max);
				}
				while ($n == $a || $n == $b);
			}
			$cards[] = array('n' => $n, 'id' => $id, 'num' => $num, 'win' => $win, 'open' => array(0, 0), 'got' => 0);
		}
		return array('type' => 2, 'lucky' => array($a, $b), 'rows' => $cards);
	}

	private static function load($uid, $aid, $round, $now)
	{
		$row = LotteryDao::get($uid);
		if (empty($row) || intval($row['aid']) != $aid)
		{
			$row = array('aid' => $aid, 'day' => $now, 'free_used' => 0, 'gold_used' => 0, 'point' => 0,
				'va_card' => array(), 'va_shop' => array());
		}
		if (ActivityMgr::dayIndex(intval($row['day']), $now) != 0)
		{
			$row['day'] = $now;
			$row['free_used'] = 0;
			$row['gold_used'] = 0;
		}
		if (!is_array($row['va_card']) || !isset($row['va_card']['type']))
		{
			// thẻ đầu tiên của kỳ: không tốn lượt
			$row['va_card'] = self::genCard($round);
		}
		if (!is_array($row['va_shop']))
		{
			$row['va_shop'] = array();
		}
		return $row;
	}

	private static function save($uid, $row)
	{
		LotteryDao::save($uid, array('aid' => $row['aid'], 'day' => $row['day'], 'free_used' => $row['free_used'],
			'gold_used' => $row['gold_used'], 'point' => $row['point'], 'va_card' => $row['va_card'],
			'va_shop' => $row['va_shop']));
	}

	private static function freeLeft($row, $round)
	{
		return max(0, $round['free_card'] - intval($row['free_used']));
	}

	private static function goldLeft($row, $round)
	{
		return max(0, $round['max_card'] - intval($row['gold_used']));
	}

	/** Thông tin gửi client. */
	private static function info($row, $round, $open = true)
	{
		$card = $row['va_card'];
		$ret = array('activityId' => $round['id'],
			'freeTime' => $open ? self::freeLeft($row, $round) : 0,
			'goldTime' => $open ? self::goldLeft($row, $round) : 0,
			'pointNum' => intval($row['point']), 'gameType' => intval($card['type']));
		if ($card['type'] == 1)
		{
			$g = array();
			foreach ($card['rows'] as $r)
			{
				$g[] = array('num1' => $r['open'][0] ? intval($r['n1']) : -1,
					'num2' => $r['open'][1] ? intval($r['n2']) : -1,
					'num3' => $r['open'][2] ? array('id' => intval($r['id']), 'num' => intval($r['num'])) : array());
			}
			$ret['gameInfo'] = $g;
		}
		else
		{
			$g = array();
			foreach ($card['rows'] as $r)
			{
				$g[] = array('num1' => $r['open'][0] ? intval($r['n']) : -1,
					'num2' => $r['open'][1] ? array('id' => intval($r['id']), 'num' => intval($r['num'])) : array());
			}
			$ret['gameInfo'] = array('lucky' => array(intval($card['lucky'][0]), intval($card['lucky'][1])),
				'card' => $g);
		}
		return $ret;
	}

	/**
	 * Mở ô $index của hàng/thẻ $g (null = mở hết). Hàng/thẻ vừa mở hết mà trúng thì cộng thưởng vào $items.
	 * @return int số ô vừa mở
	 */
	private static function open(&$card, $g, $index, &$items)
	{
		$opened = 0;
		$r = &$card['rows'][$g];
		foreach ($r['open'] as $i => $o)
		{
			if (($index === null || $index == $i) && !$o)
			{
				$r['open'][$i] = 1;
				$opened++;
			}
		}
		if ($r['win'] && !$r['got'] && !in_array(0, $r['open']))
		{
			$r['got'] = 1;
			$items[$r['id']] = (isset($items[$r['id']]) ? $items[$r['id']] : 0) + $r['num'];
		}
		unset($r);
		return $opened;
	}

	/** Kiểm tra chung. @return array(round, win, row) hoặc chuỗi lỗi */
	private static function prepare($uid, $now)
	{
		$round = self::round($now);
		$win = self::window($now);
		if ($win === null)
		{
			Logger::warning('lottery: activity closed');
			return 'closed';
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < $round['level'])
		{
			Logger::warning('lottery: level < %d', $round['level']);
			return 'level';
		}
		return array($round, $win, self::load($uid, $win['aid'], $round, $now));
	}

	public static function getInfo($uid)
	{
		$now = Util::getTime();
		$p = self::prepare($uid, $now);
		if (!is_array($p))
		{
			// ngoài giờ / chưa đủ cấp: trả thẻ để cửa sổ vẽ được, nhưng 0 lượt
			$round = self::round($now);
			return self::info(self::load($uid, 0, $round, $now), $round, false);
		}
		list($round, $win, $row) = $p;
		self::save($uid, $row);
		return self::info($row, $round);
	}

	public static function doOnce($uid, $group, $index)
	{
		$p = self::prepare($uid, Util::getTime());
		if (!is_array($p))
		{
			return $p;
		}
		list($round, $win, $row) = $p;
		$card = $row['va_card'];
		if (!isset($card['rows'][$group]['open'][$index]))
		{
			Logger::warning('lottery doOnce: bad args group:%d index:%d', $group, $index);
			return 'err';
		}
		if ($card['rows'][$group]['open'][$index])
		{
			Logger::warning('lottery doOnce: already opened group:%d index:%d', $group, $index);
			return 'opened';
		}
		$items = array();
		self::open($card, $group, $index, $items);
		$grid = ActivityRewardUtil::giveItems($items);
		if ($grid === false)
		{
			return 'bag';
		}
		$row['va_card'] = $card;
		self::save($uid, $row);
		$ret = self::info($row, $round);
		if (!empty($grid))
		{
			$ret['bagInfo'] = $grid;
			Logger::info('lottery doOnce: group:%d index:%d items:%s', $group, $index, $items);
		}
		return $ret;
	}

	public static function doAll($uid)
	{
		$p = self::prepare($uid, Util::getTime());
		if (!is_array($p))
		{
			return $p;
		}
		list($round, $win, $row) = $p;
		$card = $row['va_card'];
		$items = array();
		foreach (array_keys($card['rows']) as $g)
		{
			self::open($card, $g, null, $items);
		}
		$grid = ActivityRewardUtil::giveItems($items);
		if ($grid === false)
		{
			return 'bag';
		}
		$row['va_card'] = $card;
		self::save($uid, $row);
		$ret = array('cur' => self::info($row, $round), 'pMc' => !empty($grid));
		if (!empty($grid))
		{
			$ret['bagInfo'] = $grid;
		}
		Logger::info('lottery doAll: items:%s', $items);
		return $ret;
	}

	public static function reset($uid)
	{
		$p = self::prepare($uid, Util::getTime());
		if (!is_array($p))
		{
			return $p;
		}
		list($round, $win, $row) = $p;
		$gold = 0;
		if (self::freeLeft($row, $round) > 0)
		{
			$row['free_used'] = intval($row['free_used']) + 1;
		}
		else if (self::goldLeft($row, $round) > 0)
		{
			$gold = $round['card_cost'];
			$user = EnUser::getUserObj($uid);
			if ($user->getGold() < $gold)
			{
				Logger::warning('lottery reset: not enough gold, need:%d', $gold);
				return 'gold';
			}
			$user->subGold($gold);
			$user->update();
			$row['gold_used'] = intval($row['gold_used']) + 1;
			$row['point'] = intval($row['point']) + $gold * $round['gold_point'];
		}
		else
		{
			Logger::warning('lottery reset: no times left');
			return 'times';
		}
		$row['va_card'] = self::genCard($round);
		self::save($uid, $row);
		Logger::info('lottery reset: gold:%d', $gold);
		return self::info($row, $round);
	}

	public static function doTimes($uid, $num)
	{
		$p = self::prepare($uid, Util::getTime());
		if (!is_array($p))
		{
			return $p;
		}
		list($round, $win, $row) = $p;
		if ($num <= 0 || $num > self::BATCH_MAX)
		{
			Logger::warning('lottery doTimes: bad num %d', $num);
			return 'err';
		}
		$free = min($num, self::freeLeft($row, $round));
		$goldTimes = $num - $free;
		if ($goldTimes > self::goldLeft($row, $round))
		{
			Logger::warning('lottery doTimes: no times left, need:%d', $goldTimes);
			return 'times';
		}
		$gold = $goldTimes * $round['card_cost'];
		$user = EnUser::getUserObj($uid);
		if ($gold > 0 && $user->getGold() < $gold)
		{
			Logger::warning('lottery doTimes: not enough gold, need:%d', $gold);
			return 'gold';
		}
		// mỗi lượt là một thẻ mới cào hết ngay; thẻ đang hiện trên cửa sổ giữ nguyên
		$items = array();
		for ($k = 0; $k < $num; $k++)
		{
			$card = self::genCard($round);
			foreach (array_keys($card['rows']) as $g)
			{
				self::open($card, $g, null, $items);
			}
		}
		$grid = ActivityRewardUtil::giveItems($items);
		if ($grid === false)
		{
			return 'bag';
		}
		if ($gold > 0)
		{
			$user->subGold($gold);
			$user->update();
		}
		$row['free_used'] = intval($row['free_used']) + $free;
		$row['gold_used'] = intval($row['gold_used']) + $goldTimes;
		$row['point'] = intval($row['point']) + $gold * $round['gold_point'];
		self::save($uid, $row);
		Logger::info('lottery doTimes: num:%d free:%d gold:%d items:%s', $num, $free, $gold, $items);
		return array('freeTime' => self::freeLeft($row, $round), 'goldTime' => self::goldLeft($row, $round),
			'pointNum' => intval($row['point']), 'items' => $items, 'bagInfo' => $grid);
	}

	/** Cửa hàng điểm phúc lợi (exchangeshop.exchangShopInfo('scratchcardshop')). */
	public static function shopInfo($uid)
	{
		$now = Util::getTime();
		$round = self::round($now);
		$win = self::window($now);
		$row = self::load($uid, $win === null ? 0 : $win['aid'], $round, $now);
		$ex = array();
		foreach ($row['va_shop'] as $id => $n)
		{
			$ex[intval($id)] = intval($n);
		}
		return array('resource' => intval($row['point']), 'exiteminfo' => $ex);
	}

	/**
	 * Đổi điểm phúc lợi (exchangeshop.exItem('scratchcardshop', id, num)).
	 * @return array lưới túi đã đổi, hoặc chuỗi lỗi (client coi chuỗi là thất bại)
	 */
	public static function shopExchange($uid, $id, $num)
	{
		$id = intval($id);
		$num = intval($num);
		$p = self::prepare($uid, Util::getTime());
		if (!is_array($p))
		{
			return $p;
		}
		list($round, $win, $row) = $p;
		if ($num <= 0 || !isset(LotteryConf::$SHOP[$id]))
		{
			Logger::warning('lottery shop: bad args id:%d num:%d', $id, $num);
			return 'err';
		}
		$s = LotteryConf::$SHOP[$id];
		$done = isset($row['va_shop'][$id]) ? intval($row['va_shop'][$id]) : 0;
		if ($s['limit'] > 0 && $done + $num > $s['limit'])
		{
			Logger::warning('lottery shop: over limit id:%d done:%d num:%d', $id, $done, $num);
			return 'limit';
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < $s['level'])
		{
			return 'level';
		}
		$cost = $s['point'] * $num;
		if (intval($row['point']) < $cost)
		{
			Logger::warning('lottery shop: not enough point %d < %d', $row['point'], $cost);
			return 'point';
		}
		$grid = ActivityRewardUtil::giveItems(array($s['item'] => $s['num'] * $num));
		if ($grid === false)
		{
			return 'bag';
		}
		$row['point'] = intval($row['point']) - $cost;
		$row['va_shop'][$id] = $done + $num;
		self::save($uid, $row);
		Logger::info('lottery shop: id:%d num:%d point:%d', $id, $num, $cost);
		return $grid;
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
