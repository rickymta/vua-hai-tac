<?php
/**
 * Thế Giới Tầm Bảo / Quay thưởng vui vẻ (turntable).
 *
 * Bảng ô và trọng số lấy từ XML client (conf/Turntable.cfg.php, sinh bằng docs/activities-events/gen_turntable.py).
 * Mỗi vòng 12 ô:
 *  - vòng cao cấp (type 1, 3): 1 hoặc 2 món quý (PriorWheelPrize) + món thường (NormalGoods); type 3 có thêm ô hũ Beri
 *    (id 1) ở vị trí cuối (client vẽ ô Beri ở ô số 11). Món quý trúng với xác suất get / PriorWheelProperty,
 *    ô Beri bellyRatio / 1000, phần còn lại chia cho món thường theo get.
 *  - vòng thường (type 2, 4): chọn một bộ nguyên liệu Material_k (MinorWheelPrize), lấy MinorWheelNum[k] ô từ bộ đó,
 *    thiếu thì lấy thêm món thường; trúng theo get.
 * Lượt mỗi ngày (qua 4 giờ sáng thì làm lại): FreeTime 'làm mới|quay' miễn phí, vip.xml turntableTimes
 * 'làm mới|quay' bằng vàng. Miễn phí dùng trước, hết thì trừ vàng (RefreshCost / RollCost: [cao cấp, thường]).
 * Hũ Beri: mỗi lượt quay vàng ở bản mới cộng bountyBase (cao cấp) / bountyRaioBase (thường), tối đa bountyMax;
 * ai trúng ô Beri lấy cả hũ, hũ về bountyInit.
 */
class TurntableLogic
{
	const NAME = 'turntable';
	const SLOTS = 12;
	const BELLY_ID = 1;
	const MAX_BATCH = 100;
	const MAX_WINNERS = 20;

	/** Kỳ đang mở hoặc null. */
	public static function window($now = 0)
	{
		return ActivityMgr::window(self::NAME, TurntableConf::START, TurntableConf::END, $now);
	}

	public static function isPrior($type)
	{
		return $type == 1 || $type == 3;
	}

	private static function costIdx($type)
	{
		return self::isPrior($type) ? 0 : 1;
	}

	/** Lượt vàng mỗi ngày theo VIP: array(làm mới, quay). */
	public static function vipTimes($vip)
	{
		$vip = intval($vip);
		while ($vip > 0 && !isset(TurntableConf::$VIP_TIMES[$vip]))
		{
			$vip--;
		}
		return isset(TurntableConf::$VIP_TIMES[$vip]) ? TurntableConf::$VIP_TIMES[$vip] : array(0, 0);
	}

	/** Chọn khoá theo trọng số: array(khoá => trọng số). */
	private static function pickWeighted($weights)
	{
		$sum = 0;
		foreach ($weights as $w)
		{
			$sum += max(0, $w);
		}
		if ($sum <= 0)
		{
			$keys = array_keys($weights);
			return empty($keys) ? null : $keys[mt_rand(0, count($keys) - 1)];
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
		return $k;
	}

	/** Lấy $n id thưởng khác nhau từ $ids theo trọng số 'refresh', bỏ qua $exclude. */
	private static function pickRewards($ids, $n, $exclude = array())
	{
		$weights = array();
		foreach ($ids as $id)
		{
			if (isset(TurntableConf::$REWARDS[$id]) && !in_array($id, $exclude))
			{
				$weights[$id] = max(1, TurntableConf::$REWARDS[$id]['refresh']);
			}
		}
		$ret = array();
		while (count($ret) < $n && !empty($weights))
		{
			$id = self::pickWeighted($weights);
			$ret[] = $id;
			unset($weights[$id]);
		}
		return $ret;
	}

	/** Dựng vòng mới cho $type: 12 id thưởng. */
	public static function buildWheel($type)
	{
		$belly = ($type == 3);
		$room = self::SLOTS - ($belly ? 1 : 0);
		if (self::isPrior($type))
		{
			$n = min($room, intval(self::pickWeighted(TurntableConf::$PRIOR_NUM)));
			$ids = self::pickRewards(TurntableConf::$SUPERIOR, $n);
		}
		else
		{
			$set = self::pickWeighted(TurntableConf::$MINOR_SET);
			$n = isset(TurntableConf::$MINOR_NUM[$set]) ? TurntableConf::$MINOR_NUM[$set] : $room;
			$src = isset(TurntableConf::$MATERIAL[$set]) ? TurntableConf::$MATERIAL[$set] : array();
			$ids = self::pickRewards($src, min($room, $n));
		}
		$ids = array_merge($ids, self::pickRewards(TurntableConf::$NORMAL, $room - count($ids), $ids));
		shuffle($ids);
		if ($belly)
		{
			$ids[] = self::BELLY_ID;
		}
		return array_values($ids);
	}

	/** Quay một lần trên vòng $wheel của $type: id thưởng trúng. */
	public static function pickWin($type, $wheel)
	{
		if (!self::isPrior($type))
		{
			$w = array();
			foreach ($wheel as $id)
			{
				$w[$id] = isset(TurntableConf::$REWARDS[$id]) ? TurntableConf::$REWARDS[$id]['get'] : 0;
			}
			return self::pickWeighted($w);
		}
		// vòng cao cấp: món quý / ô Beri có xác suất cố định, món thường chia phần còn lại theo get
		$base = 1000000;
		$fixed = array();
		$normal = array();
		$used = 0;
		$isSup = array_flip(TurntableConf::$SUPERIOR);
		foreach ($wheel as $id)
		{
			if ($id == self::BELLY_ID)
			{
				$fixed[$id] = intval($base * TurntableConf::BELLY_RATIO / 1000);
			}
			elseif (isset($isSup[$id]) && TurntableConf::PRIOR_BASE > 0)
			{
				$fixed[$id] = intval($base * TurntableConf::$REWARDS[$id]['get'] / TurntableConf::PRIOR_BASE);
			}
			else
			{
				$normal[$id] = isset(TurntableConf::$REWARDS[$id]) ? max(1, TurntableConf::$REWARDS[$id]['get']) : 1;
				continue;
			}
			$used += $fixed[$id];
		}
		$w = $fixed;
		$rest = $base - $used;
		$sumN = array_sum($normal);
		if ($rest > 0 && $sumN > 0)
		{
			foreach ($normal as $id => $g)
			{
				$w[$id] = max(1, intval($rest * $g / $sumN));
			}
		}
		return self::pickWeighted($w);
	}

	/** Trạng thái người chơi của kỳ $aid, đã làm lại lượt nếu sang ngày mới. */
	private static function load($uid, $aid, $now)
	{
		$row = TurntableDao::get($uid);
		$day = ActivityMgr::dayIndex($aid, $now);
		if (empty($row) || intval($row['aid']) != $aid)
		{
			$row = array('aid' => $aid, 'day' => $day, 'free_roll' => 0, 'free_refresh' => 0, 'gold_roll' => 0,
				'gold_refresh' => 0, 'last_prior' => 0, 'last_minor' => 0, 'va_wheel' => array());
		}
		unset($row['uid']);
		if (intval($row['day']) != $day)
		{
			$row['day'] = $day;
			$row['free_roll'] = $row['free_refresh'] = $row['gold_roll'] = $row['gold_refresh'] = 0;
		}
		if (!is_array($row['va_wheel']))
		{
			$row['va_wheel'] = array();
		}
		$dirty = false;
		for ($t = 1; $t <= 4; $t++)
		{
			if (!isset($row['va_wheel'][$t]) || count($row['va_wheel'][$t]) != self::SLOTS)
			{
				$row['va_wheel'][$t] = self::buildWheel($t);
				$dirty = true;
			}
		}
		if ($dirty)
		{
			TurntableDao::save($uid, $row);
		}
		return $row;
	}

	/** Kiểm tra mở / đủ cấp. @return array(user, window) hoặc false */
	private static function check($uid, $what)
	{
		$win = self::window();
		if ($win === null)
		{
			Logger::warning('turntable %s: event closed', $what);
			return false;
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < TurntableConf::NEED_LEVEL)
		{
			Logger::warning('turntable %s: level %d < %d', $what, $user->getLevel(), TurntableConf::NEED_LEVEL);
			return false;
		}
		return array($user, $win);
	}

	private static function rollInfo($row)
	{
		return array('free_roll_times' => max(0, TurntableConf::FREE_ROLL - intval($row['free_roll'])),
			'spirit_opened' => 0, 'high_roll_times' => 0, 'low_roll_times' => 0);
	}

	public static function getInfo($uid)
	{
		$chk = self::check($uid, 'getInfo');
		if ($chk === false)
		{
			return false;
		}
		list($user, $win) = $chk;
		$row = self::load($uid, $win['aid'], Util::getTime());
		$vt = self::vipTimes($user->getVip());
		$ret = self::rollInfo($row);
		$ret['free_refreash_times'] = max(0, TurntableConf::FREE_REFRESH - intval($row['free_refresh']));
		$ret['gold_refreash_times'] = max(0, $vt[0] - intval($row['gold_refresh']));
		$ret['gold_roll_times'] = max(0, $vt[1] - intval($row['gold_roll']));
		$ret['va_rewardlist'] = $row['va_wheel'];
		$ret['last_prior_rewardid'] = intval($row['last_prior']);
		$ret['last_minor_rewardid'] = intval($row['last_minor']);
		return $ret;
	}

	public static function refresh($uid, $type)
	{
		if ($type < 1 || $type > 4)
		{
			Logger::warning('turntable refresh: bad type %d', $type);
			return false;
		}
		$chk = self::check($uid, 'refresh');
		if ($chk === false)
		{
			return false;
		}
		list($user, $win) = $chk;
		$row = self::load($uid, $win['aid'], Util::getTime());
		$cost = 0;
		if ($row['free_refresh'] < TurntableConf::FREE_REFRESH)
		{
			$row['free_refresh']++;
		}
		else
		{
			$vt = self::vipTimes($user->getVip());
			if ($row['gold_refresh'] >= $vt[0])
			{
				Logger::warning('turntable refresh: no gold refresh left (%d)', $vt[0]);
				return false;
			}
			$cost = intval(TurntableConf::$REFRESH_COST[self::costIdx($type)]);
			if ($user->getGold() < $cost || !$user->subGold($cost))
			{
				Logger::warning('turntable refresh: not enough gold, need:%d', $cost);
				return false;
			}
			$user->update();
			$row['gold_refresh']++;
		}
		$row['va_wheel'][$type] = self::buildWheel($type);
		if (self::isPrior($type))
		{
			$row['last_prior'] = 0;
		}
		else
		{
			$row['last_minor'] = 0;
		}
		TurntableDao::save($uid, $row);
		Logger::info('turntable refresh: type:%d cost:%d', $type, $cost);
		return array('gold' => $user->getGold(), 'rewardList' => $row['va_wheel'][$type]);
	}

	public static function roll($uid, $type, $num)
	{
		if ($type < 1 || $type > 4 || $num < 1 || $num > self::MAX_BATCH)
		{
			Logger::warning('turntable roll: bad args type:%d num:%d', $type, $num);
			return false;
		}
		$chk = self::check($uid, 'roll');
		if ($chk === false)
		{
			return false;
		}
		list($user, $win) = $chk;
		$row = self::load($uid, $win['aid'], Util::getTime());
		$vt = self::vipTimes($user->getVip());
		$useFree = min($num, max(0, TurntableConf::FREE_ROLL - intval($row['free_roll'])));
		$useGold = $num - $useFree;
		if ($useGold > max(0, $vt[1] - intval($row['gold_roll'])))
		{
			Logger::warning('turntable roll: gold rolls left %d < %d', $vt[1] - $row['gold_roll'], $useGold);
			return false;
		}
		$cost = $useGold * intval(TurntableConf::$ROLL_COST[self::costIdx($type)]);
		if ($user->getGold() < $cost)
		{
			Logger::warning('turntable roll: not enough gold, need:%d', $cost);
			return false;
		}

		$wheel = $row['va_wheel'][$type];
		$isNew = ($type >= 3);
		$pond = null;
		if ($isNew)
		{
			$pond = self::pond($win['aid']);
		}
		$pondAdd = self::isPrior($type) ? TurntableConf::POND_ADD_PRIOR : TurntableConf::POND_ADD_MINOR;
		$items = array();		// mỗi lượt một dòng, client tự gộp
		$give = array();		// template => số
		$hit = array();			// id thưởng => số lần (id 1 => Beri)
		$belly = 0;
		for ($i = 0; $i < $num; $i++)
		{
			if ($isNew && $i >= $useFree)
			{
				$pond['belly'] = min(TurntableConf::POND_MAX, $pond['belly'] + $pondAdd);
			}
			$id = self::pickWin($type, $wheel);
			$val = 1;
			if ($id == self::BELLY_ID)
			{
				$val = $pond['belly'];
				$belly += $val;
				array_unshift($pond['va_winners'], array('uname' => $user->getUname(), 'bellyNum' => $val));
				$pond['va_winners'] = array_slice($pond['va_winners'], 0, self::MAX_WINNERS);
				$pond['belly'] = TurntableConf::POND_INIT;
			}
			else
			{
				$r = TurntableConf::$REWARDS[$id];
				$items[] = array('item_template_id' => $r['item'], 'item_num' => $r['num']);
				$give[$r['item']] = (isset($give[$r['item']]) ? $give[$r['item']] : 0) + $r['num'];
			}
			// id trúng sau cùng đứng cuối (client quay kim tới khoá cuối cùng)
			$val += isset($hit[$id]) ? $hit[$id] : 0;
			unset($hit[$id]);
			$hit[$id] = $val;
		}

		// cho vật phẩm trước; túi đầy thì gửi thư (client chỉ kiểm tra số ô trống ước chừng)
		$grid = ActivityRewardUtil::giveItems($give);
		if ($grid === false)
		{
			ActivityRewardUtil::mailItems($uid, 'Thế Giới Tầm Bảo', 'Túi đầy, vật phẩm quay được gửi qua thư.', $give);
			$grid = array();
		}
		if ($cost > 0)
		{
			$user->subGold($cost);
		}
		if ($belly > 0)
		{
			$user->addBelly($belly);
		}
		$user->update();
		if ($isNew)
		{
			TurntableDao::savePond($win['aid'], $pond['belly'], $pond['va_winners']);
		}

		$row['free_roll'] += $useFree;
		$row['gold_roll'] += $useGold;
		end($hit);
		if (self::isPrior($type))
		{
			$row['last_prior'] = key($hit);
		}
		else
		{
			$row['last_minor'] = key($hit);
		}
		TurntableDao::save($uid, $row);
		Logger::info('turntable roll: type:%d num:%d free:%d gold:%d cost:%d belly:%d items:%s',
			$type, $num, $useFree, $useGold, $cost, $belly, $give);
		return array('gold' => $user->getGold(), 'item' => $items, 'rewardList' => $hit, 'baginfo' => $grid,
			'info' => self::rollInfo($row));
	}

	/** Hũ Beri của kỳ $aid (tạo với bountyInit nếu chưa có). */
	private static function pond($aid)
	{
		$p = TurntableDao::getPond($aid);
		if (empty($p))
		{
			return array('belly' => TurntableConf::POND_INIT, 'va_winners' => array());
		}
		return array('belly' => intval($p['belly']),
			'va_winners' => is_array($p['va_winners']) ? $p['va_winners'] : array());
	}

	public static function getBellyPond()
	{
		$win = self::window();
		if ($win === null)
		{
			return array('value_1' => 0, 'va_rewardList' => array('turntable' => array()));
		}
		$p = self::pond($win['aid']);
		return array('value_1' => $p['belly'], 'va_rewardList' => array('turntable' => $p['va_winners']));
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
