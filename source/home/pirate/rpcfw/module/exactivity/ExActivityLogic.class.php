<?php
/**
 * Logic của 4 hoạt động chrismasWelfare.xml (xem ExActivityConf và docs/activities-events/b3-exactivity.md).
 *
 * Mỗi lần đổi: kiểm tra -> trừ vật phẩm tiêu hao -> cho vật phẩm thưởng vào túi (túi đầy thì dừng,
 * không lưu gì) -> trừ vàng bù -> lưu túi + người chơi -> lưu số lần.
 */
class ExActivityLogic
{
	/** Kỳ đang mở của hoạt động chứa $type, hoặc null. */
	public static function window($type, $now = 0)
	{
		if (!isset(ExActivityConf::$NAMES[$type]))
		{
			return null;
		}
		$name = ExActivityConf::$NAMES[$type];
		$def = ExActivityConf::$WINDOWS[$name];
		return ActivityMgr::window($name, $def[0], $def[1], $now);
	}

	/** Dòng dữ liệu người chơi của $type trong kỳ $win (reset khi sang kỳ mới / ngày game mới). */
	private static function load($uid, $type, $win)
	{
		$row = ExActivityDao::get($uid, $type);
		if (empty($row) || intval($row['aid']) != $win['aid'])
		{
			$row = array('aid' => $win['aid'], 'day_time' => 0, 'day_num' => 0, 'total_num' => 0);
		}
		if (intval($row['day_time']) == 0 || ActivityMgr::dayIndex(intval($row['day_time'])) != 0)
		{
			$row['day_time'] = Util::getTime();
			$row['day_num'] = 0;
		}
		return $row;
	}

	private static function save($uid, $type, $row)
	{
		ExActivityDao::save($uid, $type, array('aid' => intval($row['aid']), 'day_time' => intval($row['day_time']),
			'day_num' => intval($row['day_num']), 'total_num' => intval($row['total_num'])));
	}

	/** Số lần còn lại hôm nay (frequency 0 = không giới hạn, trả về 0). */
	public static function exchangeInfo($uid, $type)
	{
		$win = self::window($type);
		if ($win === null || !isset(ExActivityConf::$TYPES[$type]))
		{
			return 0;
		}
		$freq = intval(ExActivityConf::$TYPES[$type]['frequency']);
		if ($freq <= 0)
		{
			return 0;
		}
		$row = self::load($uid, $type, $win);
		return max(0, $freq - intval($row['day_num']));
	}

	public static function exchange($uid, $type, $id, $arg)
	{
		$win = self::window($type);
		if ($win === null)
		{
			Logger::warning('exactivity exchange: type %d closed', $type);
			return 'err';
		}
		switch ($type)
		{
			case 1:
				return self::exchangeXmas($uid, $win, $id);
			case 3:
				return self::exchangeFireworks($uid, $win, $id, intval($arg));
			case 4:
				$arg = is_array($arg) ? array_values($arg) : array();
				$op = isset($arg[0]) ? intval($arg[0]) : 0;
				$count = isset($arg[1]) ? intval($arg[1]) : 0;
				if ($op == 1)
				{
					return self::openBox($uid, $win, $id, $count);
				}
				if ($op == 2)
				{
					return self::composeKey($uid, $win, $id, $count);
				}
				Logger::warning('exactivity randombox: bad op %s', $arg);
				return 'err';
			case 5:
				return self::exchangeGift($uid, $win, intval($arg));
		}
		Logger::warning('exactivity exchange: bad type %d', $type);
		return 'err';
	}

	/** Quà Noel: 1 Tất Noel (id 1) hoặc 1 Xe Noel (id 2) -> 1 món. */
	private static function exchangeXmas($uid, $win, $id)
	{
		$t = ExActivityConf::$TYPES[1];
		if (!isset($t['items'][$id]))
		{
			return 'err';
		}
		$cost = $t['items'][$id];
		$give = self::draw('exactivity_xmas', $t['pools'][$id], 1);
		$ret = self::apply($uid, array($cost[0] => $cost[1]), 0, $give);
		if (!is_array($ret))
		{
			return $ret;
		}
		self::count($uid, 1, $win, 1);
		Logger::info('exactivity xmas: uid:%d id:%d give:%s', $uid, $id, $give);
		return array('baginfo' => $ret, 'reward' => self::rewardList($give));
	}

	/** Pháo hoa: $num pháo hoa loại $id, trả bằng phiếu, thiếu thì bù vàng (giống FireworksMediator). */
	private static function exchangeFireworks($uid, $win, $id, $num)
	{
		$t = ExActivityConf::$TYPES[3];
		if (!isset($t['items'][$id]) || $num <= 0)
		{
			return 'err';
		}
		$row = self::load($uid, 3, $win);
		if ($t['frequency'] > 0 && $row['day_num'] + $num > $t['frequency'])
		{
			Logger::warning('exactivity fireworks: over limit day_num:%d num:%d', $row['day_num'], $num);
			return 'err';
		}
		list($ticket, $per, $goldPer) = $t['items'][$id];
		$have = self::itemNum($ticket);
		$need = $num * $per;
		$gold = 0;
		if ($have >= $need)
		{
			$use = $need;
		}
		else
		{
			$use = $have;
			$full = intval(floor($have / $per));
			$rest = $have % $per;
			$goldNum = $num - $full;
			if ($rest > 0)
			{
				$gold += ($per - $rest) * $t['cost_gold'];
				$goldNum--;
			}
			$gold += $goldNum * $goldPer;
		}
		$ret = self::apply($uid, $use > 0 ? array($ticket => $use) : array(), $gold, array($t['get'][$id] => $num));
		if (!is_array($ret))
		{
			return 'err';	// client chỉ hiểu 'err'
		}
		self::count($uid, 3, $win, $num);
		Logger::info('exactivity fireworks: uid:%d id:%d num:%d ticket:%d gold:%d', $uid, $id, $num, $use, $gold);
		return array('baginfo' => $ret);
	}

	/** Giá vàng của $n chìa cấp $k (0 = gỗ), giống RondomBoxProxy.keyPrice. */
	private static function keyPrice($k, $n)
	{
		$t = ExActivityConf::$TYPES[4];
		$mul = 1;
		for ($i = 0; $i < $k; $i++)
		{
			$mul *= intval($t['exchange'][$i]);
		}
		return $mul * intval($t['cost_gold']) * $n;
	}

	/** Mở $count rương loại $box (1 gỗ, 2 bạc, 3 vàng), mỗi rương 1 chìa cùng loại, thiếu chìa thì bù vàng. */
	private static function openBox($uid, $win, $box, $count)
	{
		$t = ExActivityConf::$TYPES[4];
		if (!isset($t['keys'][$box]) || $count <= 0 || $count > $t['max_count'])
		{
			return 'err';
		}
		$key = $t['keys'][$box];
		$use = min($count, self::itemNum($key));
		$gold = self::keyPrice($box - 1, $count - $use);
		$give = self::draw('exactivity_randombox', $t['pools'][$box], $count);
		$ret = self::apply($uid, $use > 0 ? array($key => $use) : array(), $gold, $give);
		if (!is_array($ret))
		{
			return $ret;
		}
		self::count($uid, 4, $win, $count);
		Logger::info('exactivity randombox open: uid:%d box:%d count:%d key:%d gold:%d', $uid, $box, $count, $use, $gold);
		return array('baginfo' => $ret, 'reward' => self::rewardList($give));
	}

	/** Ghép $count chìa loại $target (2 bạc, 3 vàng) từ chìa loại thấp hơn, thiếu thì bù vàng. */
	private static function composeKey($uid, $win, $target, $count)
	{
		$t = ExActivityConf::$TYPES[4];
		if ($target < 2 || !isset($t['keys'][$target]) || $count <= 0 || $count > $t['max_count'])
		{
			return 'err';
		}
		$lower = $t['keys'][$target - 1];
		$need = intval($t['exchange'][$target - 2]) * $count;
		$use = min($need, self::itemNum($lower));
		$gold = self::keyPrice($target - 1, $count) - self::keyPrice($target - 2, $use);
		$ret = self::apply($uid, $use > 0 ? array($lower => $use) : array(), $gold,
			array($t['keys'][$target] => $count));
		if (!is_array($ret))
		{
			return $ret;
		}
		Logger::info('exactivity randombox compose: uid:%d target:%d count:%d key:%d gold:%d', $uid, $target,
			$count, $use, $gold);
		return array('baginfo' => $ret);
	}

	/** Đơn quà: $num lần, mỗi lần 'need' đơn, thiếu đơn thì bù vàng. */
	private static function exchangeGift($uid, $win, $num)
	{
		$t = ExActivityConf::$TYPES[5];
		if ($num <= 0 || $num > $t['max_count'])
		{
			return 'err';
		}
		$row = self::load($uid, 5, $win);
		if ($t['frequency'] > 0 && $row['day_num'] + $num > $t['frequency'])
		{
			return 'err';
		}
		list($item, $need, $goldEach) = $t['item'];
		$needAll = $need * $num;
		$use = min($needAll, self::itemNum($item));
		$gold = ($needAll - $use) * $goldEach;
		$give = self::draw('exactivity_gift', $t['pool'], $num);
		$ret = self::apply($uid, $use > 0 ? array($item => $use) : array(), $gold, $give);
		if (!is_array($ret))
		{
			return $ret;
		}
		self::count($uid, 5, $win, $num);
		Logger::info('exactivity gift: uid:%d num:%d item:%d gold:%d', $uid, $num, $use, $gold);
		return array('baginfo' => $ret, 'reward' => self::rewardList($give));
	}

	/**
	 * Chúc Noel: người chơi vừa gửi loa thành công (hook trong Chat::sendBroadCast).
	 * Được 1 món nếu còn lượt hôm nay; lưu lời chúc; đẩy sc.exactivity.blessing cho client.
	 */
	public static function onBroadcast($uid, $msg)
	{
		$win = self::window(2);
		if ($win === null)
		{
			return;
		}
		$t = ExActivityConf::$TYPES[2];
		$row = self::load($uid, 2, $win);
		$give = array();
		if ($row['day_num'] < $t['frequency'])
		{
			$give = self::draw('exactivity_xmas', $t['pool'], 1);
			$ret = self::apply($uid, array(), 0, $give);
			if (is_array($ret))
			{
				$row['day_num']++;
				$row['total_num']++;
				self::save($uid, 2, $row);
				RPCContext::getInstance()->sendMsg(array($uid), 'sc.exactivity.blessing',
					array('baginfo' => $ret, 'iteminfo' => self::rewardList($give)));
			}
			else
			{
				$give = array();	// túi đầy: vẫn lưu lời chúc, không thưởng
			}
		}
		$user = EnUser::getUserObj($uid);
		$text = mb_substr(strip_tags((string)$msg), 0, 120, 'UTF-8');
		ExActivityDao::addBlessing($win['aid'], $uid, $user->getUname(), $text, self::rewardList($give));
		Logger::info('exactivity blessing: uid:%d give:%s', $uid, $give);
	}

	/** Lời chúc gần đây, cũ trước mới sau (client cuộn xuống cuối). */
	public static function history($type)
	{
		$win = self::window(2);
		if ($type != 2 || $win === null)
		{
			return array();
		}
		$rows = ExActivityDao::blessings($win['aid'], intval(ExActivityConf::$TYPES[2]['history']));
		$ret = array();
		foreach (array_reverse($rows) as $r)
		{
			$ret[] = array('userinfo' => array('uid' => intval($r['uid']), 'uname' => $r['uname']),
				'msg' => $r['msg'], 'time' => intval($r['time']),
				'iteminfo' => is_array($r['va_items']) ? $r['va_items'] : array());
		}
		return $ret;
	}

	/** Vật phẩm rơi thêm khi thắng một trận phó bản: array(item_template_id => num). */
	public static function copyDrop()
	{
		$ret = array();
		foreach (ExActivityConf::$COPY_DROP as $name => $drops)
		{
			$def = ExActivityConf::$WINDOWS[$name];
			if (ActivityMgr::window($name, $def[0], $def[1]) === null)
			{
				continue;
			}
			$cfg = ActivityMgr::get($name);
			if (isset($cfg['copy_drop']) && is_array($cfg['copy_drop']))
			{
				$drops = $cfg['copy_drop'];
			}
			foreach ($drops as $d)
			{
				// vật phẩm chưa có trong btstore ITEMS thì bỏ qua (addItems sẽ ném lỗi giữa trận phó bản)
				if (rand(1, 10000) <= intval($d[1]) && isset(btstore_get()->ITEMS[intval($d[0])]))
				{
					$n = rand(intval($d[2]), max(intval($d[2]), intval($d[3])));
					if ($n > 0)
					{
						$ret[intval($d[0])] = (isset($ret[intval($d[0])]) ? $ret[intval($d[0])] : 0) + $n;
					}
				}
			}
		}
		return $ret;
	}

	// ---------------------------------------------------------------- tiện ích

	/** Số vật phẩm $tpl trong túi người chơi hiện tại. */
	private static function itemNum($tpl)
	{
		return intval(BagManager::getInstance()->getBag()->getItemNumByTemplateID($tpl));
	}

	/** Bảng thưởng $pool của hoạt động $name (ghi đè được bằng 'rewards' trong ActivityMgr). */
	public static function pool($name, $pool)
	{
		$over = ActivityMgr::rewards($name, null);
		if (is_array($over) && isset($over[$pool]) && is_array($over[$pool]) && !empty($over[$pool]))
		{
			return $over[$pool];
		}
		return ExActivityConf::$POOLS[$pool];
	}

	/** Rút $times lượt (mỗi lượt 1 món x1) từ bảng thưởng: array(item_template_id => num). */
	public static function draw($name, $pool, $times)
	{
		$weights = self::pool($name, $pool);
		$sum = array_sum($weights);
		$ret = array();
		for ($i = 0; $i < $times && $sum > 0; $i++)
		{
			$r = rand(1, $sum);
			foreach ($weights as $tpl => $w)
			{
				$r -= $w;
				if ($r <= 0)
				{
					$ret[$tpl] = (isset($ret[$tpl]) ? $ret[$tpl] : 0) + 1;
					break;
				}
			}
		}
		return $ret;
	}

	/** array(tpl => num) -> [{item_template_id, item_num}] cho client. */
	public static function rewardList($items)
	{
		$ret = array();
		foreach ($items as $tpl => $num)
		{
			$ret[] = array('item_template_id' => intval($tpl), 'item_num' => intval($num));
		}
		return $ret;
	}

	/**
	 * Trừ $consume (tpl => num) và $gold, cho $give (tpl => num) vào túi.
	 * @return array lưới túi đã đổi | 'err' | 'full' (không lưu gì)
	 */
	private static function apply($uid, $consume, $gold, $give)
	{
		$user = EnUser::getUserObj($uid);
		if ($gold < 0 || ($gold > 0 && $user->getGold() < $gold))
		{
			Logger::warning('exactivity: not enough gold need:%d have:%d', $gold, $user->getGold());
			return 'err';
		}
		$bag = BagManager::getInstance()->getBag();
		foreach ($consume as $tpl => $num)
		{
			if ($num > 0 && !$bag->deleteItembyTemplateID($tpl, $num))
			{
				$bag->rollback();
				Logger::warning('exactivity: not enough item %d x %d', $tpl, $num);
				return 'err';
			}
		}
		if (!empty($give))
		{
			$ids = ItemManager::getInstance()->addItems($give);
			if (empty($ids) || !$bag->addItems($ids))
			{
				$bag->rollback();
				Logger::warning('exactivity: bag full, give:%s', $give);
				return 'full';
			}
		}
		if ($gold > 0)
		{
			if (!$user->subGold($gold))
			{
				$bag->rollback();
				return 'err';
			}
			$user->update();
		}
		return $bag->update();
	}

	/** Cộng số lần đã dùng hôm nay / cả kỳ. */
	private static function count($uid, $type, $win, $num)
	{
		$row = self::load($uid, $type, $win);
		$row['day_num'] += $num;
		$row['total_num'] += $num;
		self::save($uid, $type, $row);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
