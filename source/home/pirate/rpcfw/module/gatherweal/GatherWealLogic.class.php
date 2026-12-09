<?php
class GatherWealLogic
{
	/** Bảng đổi đang dùng: ghi đè của trang quản trị hoặc GatherWealConf::$REWARDS. */
	public static function rewards()
	{
		$ret = array();
		foreach (ActivityMgr::rewards('gatherweal', GatherWealConf::$REWARDS) as $id => $r)
		{
			$ret[intval($id)] = array('need' => ActivityRewardUtil::normItems($r['need']),
				'reward' => ActivityRewardUtil::normItems($r['reward']));
		}
		return $ret;
	}

	public static function fail()
	{
		return array('ret' => 'fail', 'num' => 0, 'baginfo' => array());
	}

	public static function exchange($uid, $id, $all)
	{
		if (ActivityMgr::window('gatherweal', GatherWealConf::START, GatherWealConf::END) === null)
		{
			Logger::warning('gatherweal exchange: event not open');
			return self::fail();
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getMasterHeroLevel() < GatherWealConf::LEVEL)
		{
			Logger::warning('gatherweal exchange: level too low');
			return self::fail();
		}
		$table = self::rewards();
		if (!isset($table[$id]) || empty($table[$id]['need']))
		{
			Logger::warning('gatherweal exchange: invalid id:%d', $id);
			return self::fail();
		}
		$need = $table[$id]['need'];
		$bag = BagManager::getInstance()->getBag($uid);

		// số bộ đủ chữ đang có
		$can = GatherWealConf::MAX_BATCH;
		foreach ($need as $tpl => $num)
		{
			if ($num <= 0)
			{
				continue;
			}
			$can = min($can, intval(floor($bag->getItemNumByTemplateID($tpl) / $num)));
		}
		$times = $all ? $can : min(1, $can);
		if ($times <= 0)
		{
			Logger::warning('gatherweal exchange: not enough words, id:%d', $id);
			return self::fail();
		}

		foreach ($need as $tpl => $num)
		{
			if ($num > 0 && !$bag->deleteItembyTemplateID($tpl, $num * $times))
			{
				Logger::warning('gatherweal exchange: delete %d x%d failed', $tpl, $num * $times);
				throw new Exception('fake');
			}
		}
		foreach ($table[$id]['reward'] as $tpl => $num)
		{
			if ($num > 0 && !$bag->addItemByTemplateID($tpl, $num * $times))
			{
				// chưa update() nên túi không đổi; client đã kiểm tra ô trống trước khi gửi
				Logger::warning('gatherweal exchange: bag full, reward %d x%d', $tpl, $num * $times);
				throw new Exception('fake');
			}
		}
		$grid = $bag->update();
		Logger::info('gatherweal exchange: id:%d times:%d', $id, $times);
		return array('ret' => 'ok', 'num' => $times, 'baginfo' => $grid);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
