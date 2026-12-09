<?php
class WeekCardLogic
{
	/** Trạng thái thẻ của người chơi theo cấu hình hiện tại. */
	public static function state($uid, $cfg, $row, $now)
	{
		$days = intval($cfg['days']);
		$buy = empty($row) ? 0 : intval($row['buy_time']);
		$ret = array('left' => 0, 'buytime' => $buy, 'isbuyed' => false, 'isrewarded' => false);
		if ($buy > 0)
		{
			$dayIdx = ActivityMgr::dayIndex($buy, $now);
			$rewardedToday = intval($row['reward_time']) > 0
				&& ActivityMgr::dayIndex(intval($row['reward_time']), $now) == 0;
			$remain = $days - $dayIdx;
			if ($remain > 0)
			{
				$ret['isbuyed'] = true;
				$ret['isrewarded'] = $rewardedToday;
				$ret['left'] = max(0, $remain - ($rewardedToday ? 1 : 0));
			}
		}
		return $ret;
	}

	public static function getInfo($uid)
	{
		$cfg = ActivityMgr::get('weekcard');
		$now = Util::getTime();
		$ret = self::state($uid, $cfg, WeekCardDao::get($uid), $now);
		$win = ActivityMgr::window('weekcard', null, null, $now);
		$ret['sum_gold'] = 0;
		if ($win !== null)
		{
			$ret['sum_gold'] = intval(EnUser::getSumGoldByTime($win['start'], $now, $uid));
		}
		return $ret;
	}

	public static function buy($uid)
	{
		$cfg = ActivityMgr::get('weekcard');
		$now = Util::getTime();
		$win = ActivityMgr::window('weekcard', null, null, $now);
		if ($win === null)
		{
			Logger::warning('weekcard buy: event not open');
			return 'fail';
		}
		$row = WeekCardDao::get($uid);
		$st = self::state($uid, $cfg, $row, $now);
		if ($st['isbuyed'])
		{
			Logger::warning('weekcard buy: card still active, left:%d', $st['left']);
			return 'fail';
		}
		$sum = intval(EnUser::getSumGoldByTime($win['start'], $now, $uid));
		if ($sum < intval($cfg['need_gold']))
		{
			Logger::warning('weekcard buy: charged %d < need %d', $sum, $cfg['need_gold']);
			return 'fail';
		}
		$user = EnUser::getUserObj($uid);
		$cost = intval($cfg['cost_gold']);
		if ($cost > 0 && !$user->subGold($cost))
		{
			Logger::warning('weekcard buy: not enough gold, need:%d', $cost);
			return 'fail';
		}
		$user->update();
		$row = array('buy_time' => $now, 'reward_time' => 0, 'reward_num' => 0);
		WeekCardDao::save($uid, $row);
		Logger::info('weekcard buy: cost:%d', $cost);
		$ret = self::state($uid, $cfg, $row, $now);
		$ret['sum_gold'] = $sum;
		return $ret;
	}

	public static function reward($uid)
	{
		$cfg = ActivityMgr::get('weekcard');
		$now = Util::getTime();
		$row = WeekCardDao::get($uid);
		$st = self::state($uid, $cfg, $row, $now);
		if (!$st['isbuyed'] || $st['isrewarded'])
		{
			Logger::warning('weekcard reward: nothing to take, buyed:%d rewarded:%d',
				$st['isbuyed'], $st['isrewarded']);
			return 'fail';
		}
		$items = ActivityRewardUtil::normItems($cfg['day_reward']);
		$grid = ActivityRewardUtil::giveItems($items);
		if ($grid === false)
		{
			return 'fail';
		}
		$row['reward_time'] = $now;
		$row['reward_num'] = intval($row['reward_num']) + 1;
		WeekCardDao::save($uid, $row);
		Logger::info('weekcard reward: num:%d', $row['reward_num']);
		return array('ret' => 'ok', 'baginfo' => $grid);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
