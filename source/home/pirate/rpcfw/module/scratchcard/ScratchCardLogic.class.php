<?php
/**
 * H.tặc cào trúng thưởng (docs/activities-events/b3-scratch.md).
 *
 * Bảng thưởng có 3 nhóm (thường / cao cấp / cực phẩm), mỗi nhóm 5 ô. Ô thứ i của nhóm g lấy một thưởng
 * loại types[g][i] (Scratch_reward.xml) theo trọng số 'refresh'. Cào một ô: chọn trong các ô chưa cào theo
 * trọng số 'drop'. Lần cào thứ k của nhóm tốn cost[g][k] thẻ cào (item 120043); thiếu thẻ thì mỗi thẻ thay
 * bằng 'gold' vàng. Nhóm cào hết thì làm mới ngay; cả bảng làm mới vào các giờ 'refresh' mỗi ngày.
 * Mỗi ngày game (04:00) được cào tối đa 'max' ô.
 */
class ScratchCardLogic
{
	const DEF_START = '20190213100000';
	const DEF_END = '20990227200000';

	public static function window($now = 0)
	{
		return ActivityMgr::window('scratchcard', self::DEF_START, self::DEF_END, $now);
	}

	/** Dòng Scratch.xml client đang dùng (giống getAciTimeId: dòng đầu chứa $now, không có thì dòng 0). */
	public static function round($now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		foreach (ScratchCardConf::$ROUNDS as $r)
		{
			if ($now > ActivityMgr::toTime($r['open']) && $now < ActivityMgr::toTime($r['end']))
			{
				return $r;
			}
		}
		return ScratchCardConf::$ROUNDS[0];
	}

	/** Mốc làm mới bảng gần nhất <= $now (0 nếu không có giờ làm mới). */
	public static function lastRefresh($round, $now)
	{
		$best = 0;
		foreach (array(0, 1) as $d)
		{
			$day = strtotime(date('Y-m-d', $now - $d * 86400));
			foreach ($round['refresh'] as $his)
			{
				$his = str_pad($his, 6, '0', STR_PAD_LEFT);
				$t = $day + intval(substr($his, 0, 2)) * 3600 + intval(substr($his, 2, 2)) * 60 + intval(substr($his, 4, 2));
				if ($t <= $now && $t > $best)
				{
					$best = $t;
				}
			}
		}
		return $best;
	}

	/** Khoá theo trọng số: array(khoá => trọng số) -> khoá (null nếu tổng trọng số 0). */
	public static function pick($weights)
	{
		$sum = 0;
		foreach ($weights as $w)
		{
			$sum += max(0, $w);
		}
		if ($sum <= 0)
		{
			return null;
		}
		$r = mt_rand(1, $sum);
		foreach ($weights as $k => $w)
		{
			$r -= max(0, $w);
			if ($r <= 0)
			{
				return $k;
			}
		}
		return null;
	}

	/** Sinh 5 ô mới cho nhóm $g. */
	public static function genGroup($round, $g)
	{
		$ret = array();
		foreach ($round['types'][$g] as $type)
		{
			$w = array();
			foreach (ScratchCardConf::$REWARDS as $id => $rw)
			{
				if ($rw['type'] == $type)
				{
					$w[$id] = $rw['refresh'];
				}
			}
			$id = self::pick($w);
			if ($id === null)
			{
				Logger::warning('scratchcard: no reward of type %d', $type);
				$id = key(ScratchCardConf::$REWARDS);
			}
			$ret[] = array('rewardId' => $id, 'status' => 0);
		}
		return $ret;
	}

	private static function genBoard($round)
	{
		$board = array();
		foreach (array_keys($round['types']) as $g)
		{
			$board[] = self::genGroup($round, $g);
		}
		return $board;
	}

	/** Dữ liệu người chơi của kỳ hiện tại (đã reset theo ngày / theo giờ làm mới). */
	private static function load($uid, $aid, $round, $now)
	{
		$row = ScratchCardDao::get($uid);
		if (empty($row) || intval($row['aid']) != $aid || !is_array($row['va_board'])
			|| count($row['va_board']) != count($round['types']))
		{
			$row = array('aid' => $aid, 'day' => $now, 'times' => 0, 'refresh_time' => $now,
				'va_board' => self::genBoard($round));
		}
		if (ActivityMgr::dayIndex(intval($row['day']), $now) != 0)
		{
			$row['day'] = $now;
			$row['times'] = 0;
		}
		if (intval($row['refresh_time']) < self::lastRefresh($round, $now))
		{
			$row['refresh_time'] = $now;
			$row['va_board'] = self::genBoard($round);
		}
		return $row;
	}

	private static function save($uid, $row)
	{
		ScratchCardDao::save($uid, array('aid' => $row['aid'], 'day' => $row['day'], 'times' => $row['times'],
			'refresh_time' => $row['refresh_time'], 'va_board' => $row['va_board']));
	}

	/** Bảng gửi client: 3 nhóm x 5 ô {rewardId, status}. */
	private static function board($row)
	{
		$ret = array();
		foreach ($row['va_board'] as $group)
		{
			$g = array();
			foreach ($group as $s)
			{
				$g[] = array('rewardId' => intval($s['rewardId']), 'status' => intval($s['status']));
			}
			$ret[] = $g;
		}
		return $ret;
	}

	private static function canPlay($uid, $round)
	{
		$user = EnUser::getUserObj($uid);
		return $user->getLevel() >= $round['level'];
	}

	public static function getInfo($uid)
	{
		$now = Util::getTime();
		$round = self::round($now);
		$win = self::window($now);
		if ($win === null || !self::canPlay($uid, $round))
		{
			// ngoài giờ / chưa đủ cấp: vẫn trả bảng để cửa sổ vẽ được, nhưng 0 lượt
			$row = self::load($uid, 0, $round, $now);
			return array('refreash_times' => 0, 'va_rewardlist' => self::board($row));
		}
		$row = self::load($uid, $win['aid'], $round, $now);
		self::save($uid, $row);
		return array('refreash_times' => max(0, $round['max'] - intval($row['times'])),
			'va_rewardlist' => self::board($row));
	}

	public static function roll($uid, $kt, $ct)
	{
		$now = Util::getTime();
		$round = self::round($now);
		$win = self::window($now);
		if ($win === null)
		{
			Logger::warning('scratchcard roll: activity closed');
			return 'closed';
		}
		if (!isset($round['types'][$kt]) || ($ct != 1 && $ct != 2))
		{
			Logger::warning('scratchcard roll: bad args kt:%d ct:%d', $kt, $ct);
			return 'err';
		}
		if (!self::canPlay($uid, $round))
		{
			Logger::warning('scratchcard roll: level < %d', $round['level']);
			return 'level';
		}
		$row = self::load($uid, $win['aid'], $round, $now);
		$group = $row['va_board'][$kt];
		$open = array();
		foreach ($group as $i => $s)
		{
			if (intval($s['status']) == 0)
			{
				$open[] = $i;
			}
		}
		if (empty($open))
		{
			$row['va_board'][$kt] = self::genGroup($round, $kt);
			self::save($uid, $row);
			Logger::warning('scratchcard roll: group %d was empty, refreshed', $kt);
			return 'err';
		}

		// ô được cào
		if ($ct == 2)
		{
			$slots = $open;
		}
		else
		{
			$w = array();
			foreach ($open as $i)
			{
				$w[$i] = ScratchCardConf::$REWARDS[$group[$i]['rewardId']]['drop'];
			}
			$i = self::pick($w);
			if ($i === null)
			{
				$i = $open[0];
			}
			// client tìm ô trúng bằng indexOf(id vật phẩm) trong các ô chưa cào, nên đánh dấu ô đầu tiên
			// chưa cào có cùng vật phẩm (cùng vật phẩm thì người chơi không phân biệt được)
			$item = ScratchCardConf::$REWARDS[$group[$i]['rewardId']]['item'];
			foreach ($open as $j)
			{
				$rw = ScratchCardConf::$REWARDS[$group[$j]['rewardId']];
				if ($rw['item'] == $item)
				{
					$i = $j;
					break;
				}
			}
			$slots = array($i);
		}

		$n = count($slots);
		$left = $round['max'] - intval($row['times']);
		if ($left < $n)
		{
			Logger::warning('scratchcard roll: not enough times left:%d need:%d', $left, $n);
			return 'times';
		}

		// thẻ cần: lần cào thứ (đã cào + 1) .. của nhóm
		$costs = $round['cost'][$kt];
		$from = count($costs) - count($open);
		$cards = 0;
		for ($k = $from; $k < $from + $n; $k++)
		{
			$cards += intval($costs[min($k, count($costs) - 1)]);
		}
		$bag = BagManager::getInstance()->getBag();
		$have = intval($bag->getItemNumByTemplateID($round['item']));
		$useCards = min($have, $cards);
		$gold = ($cards - $useCards) * $round['gold'];
		$user = EnUser::getUserObj($uid);
		if ($gold > 0 && $user->getGold() < $gold)
		{
			Logger::warning('scratchcard roll: not enough gold, need:%d', $gold);
			return 'gold';
		}

		$items = array();
		foreach ($slots as $i)
		{
			$rw = ScratchCardConf::$REWARDS[$group[$i]['rewardId']];
			$items[$rw['item']] = (isset($items[$rw['item']]) ? $items[$rw['item']] : 0) + $rw['num'];
		}
		// cho thưởng trước (túi đầy thì dừng, chưa trừ gì), rồi mới trừ thẻ / vàng
		$grid = ActivityRewardUtil::giveItems($items);
		if ($grid === false)
		{
			return 'bag';
		}
		if ($useCards > 0)
		{
			if (!$bag->deleteItembyTemplateID($round['item'], $useCards))
			{
				Logger::fatal('scratchcard roll: cannot delete %d cards', $useCards);
				throw new Exception('fake');
			}
			$grid = $bag->update() + $grid;
		}
		if ($gold > 0)
		{
			$user->subGold($gold);
			$user->update();
		}

		foreach ($slots as $i)
		{
			$row['va_board'][$kt][$i]['status'] = 1;
		}
		$row['times'] = intval($row['times']) + $n;
		$refresh = array();
		if (count($open) == $n)
		{
			$row['va_board'][$kt] = self::genGroup($round, $kt);
			$refresh = array('va_rewardlist' => self::board($row));
		}
		self::save($uid, $row);
		Logger::info('scratchcard roll: kt:%d ct:%d slots:%s cards:%d gold:%d items:%s',
			$kt, $ct, implode(',', $slots), $useCards, $gold, $items);
		return array('baginfo' => $grid, 'num' => $left - $n, 'refresh' => $refresh);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
