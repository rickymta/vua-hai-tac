<?php
/**
 * Bảng Wanted Hải Tặc.
 *
 * Mỗi thao tác trong 'effectaction' cho điểm (bounty_operation.xml: score|max): 'score' điểm mỗi lần,
 * tối đa 'max' điểm mỗi ngày game cho thao tác đó. Thao tác tiêu vàng: mỗi 'gold' vàng = 1 lần.
 * Điểm tích luỹ (point) dùng để xếp hạng trong kỳ; điểm chưa đổi (point - exchanged) đổi được
 * 'exchange_cost' điểm = 1 vật phẩm 'exchange_item'. Phần thưởng xếp hạng gửi thư khi kỳ kết thúc.
 */
class BountyLogic
{
	/** hành động (EnActivityMgr) => id thao tác trong bounty_operation.xml */
	public static $ACTION_OP = array(
		EnActivityMgr::SPEND_GOLD => 1, EnActivityMgr::SAIL => 2, EnActivityMgr::COOK => 3,
		EnActivityMgr::ORDER => 4, EnActivityMgr::DAYTASK => 5, EnActivityMgr::SALARY => 6,
		EnActivityMgr::SLAVE => 7, EnActivityMgr::REINFORCE => 8, EnActivityMgr::ELITECOPY => 9,
		EnActivityMgr::EXPLORE => 10, EnActivityMgr::ARENA => 11, EnActivityMgr::ROB => 12,
		EnActivityMgr::ATKPORT => 13, EnActivityMgr::DONATE => 14, EnActivityMgr::RESOURCE => 15,
		EnActivityMgr::TALK => 16, EnActivityMgr::TREASURE => 17, EnActivityMgr::SMELTING => 18,
		EnActivityMgr::RAPID => 19, EnActivityMgr::GIFT_GOLD => 20, EnActivityMgr::ASTRO => 22,
	);

	private static function load($uid, $win)
	{
		$row = BountyDao::get($uid);
		if (empty($row) || intval($row['aid']) != $win['aid'])
		{
			$row = array('aid' => $win['aid'], 'point' => 0, 'exchanged' => 0, 'va_today' => array());
		}
		$today = $row['va_today'];
		if (!is_array($today) || !isset($today['day'])
			|| ActivityMgr::dayIndex(intval($today['day'])) != 0)
		{
			// ngày game mới: xoá điểm theo ngày (giữ phần vàng lẻ chưa đủ 1 lần)
			$rest = (is_array($today) && isset($today['gold_rest'])) ? intval($today['gold_rest']) : 0;
			$row['va_today'] = array('day' => Util::getTime(), 'ops' => array(), 'gold_rest' => $rest);
		}
		return $row;
	}

	private static function save($uid, $row)
	{
		BountyDao::save($uid, array('aid' => $row['aid'], 'point' => $row['point'],
			'exchanged' => $row['exchanged'], 'va_today' => $row['va_today'], 'update_time' => Util::getTime()));
	}

	/** Hook: một hành động của người chơi. */
	public static function onAction($uid, $action, $num)
	{
		if (!isset(self::$ACTION_OP[$action]))
		{
			return;
		}
		$op = self::$ACTION_OP[$action];
		$cfg = ActivityMgr::get('bounty');
		if (empty($cfg['effectaction']) || !in_array($op, $cfg['effectaction'])
			|| !isset(BountyConf::$OPERATIONS[$op]))
		{
			return;
		}
		$opCfg = BountyConf::$OPERATIONS[$op];
		if ($opCfg['score'] <= 0)
		{
			return;
		}
		$win = ActivityMgr::window('bounty');
		if ($win === null)
		{
			return;
		}
		$row = self::load($uid, $win);
		$times = $num;
		if ($opCfg['gold'] > 0)
		{
			$gold = intval($row['va_today']['gold_rest']) + $num;
			$times = floor($gold / $opCfg['gold']);
			$row['va_today']['gold_rest'] = $gold - $times * $opCfg['gold'];
		}
		$have = isset($row['va_today']['ops'][$op]) ? intval($row['va_today']['ops'][$op]) : 0;
		$add = min($times * $opCfg['score'], max(0, $opCfg['max'] - $have));
		if ($add > 0)
		{
			$row['va_today']['ops'][$op] = $have + $add;
			$row['point'] = intval($row['point']) + $add;
		}
		if ($add > 0 || $opCfg['gold'] > 0)
		{
			self::save($uid, $row);
		}
	}

	private static function uname($uid)
	{
		$u = UserDao::getUserFieldsByUid($uid, array('uname'), true);
		return empty($u) ? '' : $u['uname'];
	}

	public static function getInfo($uid)
	{
		$ret = array('ranks' => array(), 'myrank' => array('lastintegral' => 0, 'count' => 0), 'available' => 0);
		// kỳ trước đã kết thúc mà chưa chốt thì gửi thưởng xếp hạng (chỉ một request làm việc này)
		ActivityMgr::settleDue('bounty', array('BountyLogic', 'settle'));
		$win = ActivityMgr::window('bounty');
		if ($win === null)
		{
			return $ret;
		}
		foreach (BountyDao::top($win['aid'], 0, 3) as $r)
		{
			$ret['ranks'][] = array('uid' => intval($r['uid']), 'name' => self::uname($r['uid']),
				'lastintegral' => intval($r['point']));
		}
		$row = self::load($uid, $win);
		$point = intval($row['point']);
		$ret['myrank']['lastintegral'] = $point;
		$ret['myrank']['count'] = $point > 0 ? BountyDao::countAbove($win['aid'], $point) + 1 : 0;
		$ret['available'] = max(0, $point - intval($row['exchanged']));
		return $ret;
	}

	public static function getToday($uid)
	{
		$ret = array();
		foreach (BountyConf::$OPERATIONS as $op => $c)
		{
			$ret[$op] = 0;
		}
		$win = ActivityMgr::window('bounty');
		if ($win === null)
		{
			return $ret;
		}
		$row = self::load($uid, $win);
		foreach ($row['va_today']['ops'] as $op => $v)
		{
			$ret[$op] = intval($v);
		}
		return $ret;
	}

	public static function exchange($uid)
	{
		$win = ActivityMgr::window('bounty');
		if ($win === null)
		{
			return false;
		}
		$cfg = ActivityMgr::get('bounty');
		$cost = max(1, intval($cfg['exchange_cost']));
		$row = self::load($uid, $win);
		$avail = intval($row['point']) - intval($row['exchanged']);
		$n = floor($avail / $cost);
		if ($n <= 0)
		{
			Logger::warning('bounty exchange: not enough point %d', $avail);
			return false;
		}
		$grid = ActivityRewardUtil::giveItems(array(intval($cfg['exchange_item']) => $n));
		if ($grid === false)
		{
			return false;
		}
		$row['exchanged'] = intval($row['exchanged']) + $n * $cost;
		self::save($uid, $row);
		Logger::info('bounty exchange: %d items for %d point', $n, $n * $cost);
		return array('retbaginfo' => array('bag' => $grid), 'vailintrgrals' => $avail - $n * $cost);
	}

	/** Bậc thưởng xếp hạng: array(array('top','bottom','items' => id => số)), trang quản trị ghi đè được. */
	public static function rankRewards()
	{
		return ActivityMgr::rewards('bounty', BountyConf::$RANK_REWARDS);
	}

	/**
	 * Gửi thưởng xếp hạng
 của kỳ $aid (gọi một lần khi kỳ kết thúc, từ script/trang quản trị).
	 * @return int số người được thưởng
	 */
	public static function settle($aid)
	{
		$tiers = self::rankRewards();
		$maxRank = 0;
		foreach ($tiers as $r)
		{
			$maxRank = max($maxRank, $r['bottom']);
		}
		$n = 0;
		foreach (BountyDao::top($aid, 0, $maxRank) as $i => $r)
		{
			$rank = $i + 1;
			foreach ($tiers as $rw)
			{
				if ($rank >= $rw['top'] && $rank <= $rw['bottom'])
				{
					ActivityRewardUtil::mailItems(intval($r['uid']), 'Bảng Wanted',
						'Chúc mừng! Bạn đạt hạng ' . $rank . ' Bảng Wanted Hải Tặc. Phần thưởng xếp hạng:',
						$rw['items']);
					$n++;
					break;
				}
			}
		}
		Logger::info('bounty settle aid:%d rewarded:%d', $aid, $n);
		return $n;
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
