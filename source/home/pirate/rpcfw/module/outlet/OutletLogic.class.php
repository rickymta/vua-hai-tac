<?php
/**
 * Thương nhân hải tặc: mỗi ngày (10:00 -> 10:00) một bộ 6 món giảm giá theo mức cấp, mua bằng vàng,
 * giới hạn số lần mua mỗi món theo VIP (reset khi sang ngày mới). Lịch khớp với XML client
 * (xem docs/activities-events/gen_outlet.py).
 */
class OutletLogic
{
	/** Ngày thứ mấy (1..) của lịch, hoặc 0 nếu đang đóng. */
	public static function currentDay($now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$start = self::start($now);
		if ($start == 0)
		{
			return 0;
		}
		return intval(floor(($now - $start) / 86400)) + 1;
	}

	/**
	 * Mốc bắt đầu kỳ đang mở (0 nếu đóng). Ngày 1 bắt đầu từ mốc này, mỗi ngày đổi một bộ hàng
	 * (xoay vòng 7 bộ); XML client discount_activity.xml được sinh theo cùng mốc (ActivityXml).
	 */
	public static function start($now = 0)
	{
		$win = ActivityMgr::window('outlet', null, null, $now == 0 ? Util::getTime() : $now);
		return $win === null ? 0 : $win['start'];
	}

	/** Danh sách id hàng của ngày $day cho người chơi cấp $level (giống DataProxy._xmlConfig). */
	public static function goodsOf($day, $level)
	{
		$set = OutletConf::$SETS[($day - 1) % count(OutletConf::$SETS)];
		for ($i = count(OutletConf::$LEVELS) - 1; $i >= 0; $i--)
		{
			if ($level > OutletConf::$LEVELS[$i])
			{
				return $set[$i];
			}
		}
		return array();
	}

	private static function purchased($uid, $day)
	{
		$va = OutletDao::getUser($uid);
		if (!is_array($va) || !isset($va['day']) || intval($va['day']) != $day
			|| intval($va['start']) != self::start())
		{
			return array();
		}
		return is_array($va['goods']) ? $va['goods'] : array();
	}

	public static function getStock($uid)
	{
		$user = EnUser::getUserObj($uid);
		$ret = array('level' => $user->getLevel(), 'server' => array(), 'user' => array());
		$day = self::currentDay();
		if ($day > 0)
		{
			foreach (self::purchased($uid, $day) as $id => $n)
			{
				$ret['user'][$id] = intval($n);
			}
		}
		return $ret;
	}

	public static function buy($uid, $id, $num)
	{
		$id = intval($id);
		$num = intval($num);
		$day = self::currentDay();
		if ($day == 0 || $num <= 0 || !isset(OutletConf::$GOODS[$id]))
		{
			Logger::warning('outlet buy: bad args id:%d num:%d day:%d', $id, $num, $day);
			return 'err';
		}
		$user = EnUser::getUserObj($uid);
		if (!in_array($id, self::goodsOf($day, $user->getLevel())))
		{
			Logger::warning('outlet buy: goods %d not on sale today for level %d', $id, $user->getLevel());
			return 'err';
		}
		$g = OutletConf::$GOODS[$id];
		$vip = min(max(0, intval($user->getVip())), count($g['limit']) - 1);
		$bought = self::purchased($uid, $day);
		$have = isset($bought[$id]) ? intval($bought[$id]) : 0;
		if ($have + $num > intval($g['limit'][$vip]))
		{
			Logger::warning('outlet buy: over limit id:%d have:%d num:%d limit:%d', $id, $have, $num, $g['limit'][$vip]);
			return 'over';
		}
		$cost = intval($g['gold']) * $num;
		if ($user->getGold() < $cost)
		{
			Logger::warning('outlet buy: not enough gold, need:%d', $cost);
			return 'gold';
		}
		// cho vật phẩm trước (túi đầy thì dừng, chưa trừ vàng), rồi mới trừ vàng
		$grid = ActivityRewardUtil::giveItems(array(intval($g['item']) => intval($g['num']) * $num));
		if ($grid === false)
		{
			return 'bag';
		}
		$user->subGold($cost);
		$user->update();
		$bought[$id] = $have + $num;
		OutletDao::saveUser($uid, array('start' => self::start(), 'day' => $day, 'goods' => $bought));

		Logger::info('outlet buy: id:%d num:%d cost:%d', $id, $num, $cost);
		return $grid;
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
