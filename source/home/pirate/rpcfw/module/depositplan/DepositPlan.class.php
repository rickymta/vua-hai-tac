<?php

/**
 * Quỹ Hải Tặc (depositPlan).
 *
 * va_info: danh sách suất đã mua, mỗi phần tử
 *   id     loại quỹ (khoá của btstore FOUNDATION)
 *   num    số suất
 *   reward số kỳ trả lãi đã lĩnh (0..số kỳ)
 *   time   mốc bắt đầu tính ngày trả lãi (giây). Client: kỳ k lĩnh được khi now >= time + ngày_k * 86400.
 *
 * VHT 2026-12-06:
 *  - time = lúc mua (trước đây là mốc cố định 2017-10-25 nên mua xong lĩnh hết ngay).
 *  - receivePrize chỉ trả các kỳ chưa lĩnh (trước đây trả lại cả các kỳ đã lĩnh mỗi lần bấm).
 *  - buyDepositPlan kiểm tra loại quỹ, số suất, VIP, giới hạn suất, thời gian HĐ và đủ vàng.
 */
class DepositPlan implements IDepositPlan
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	private static function insertDefault($uid)
	{
		DepositPlanDao::insert($uid, array('va_info' => array()));
	}

	public function getDepositPlanInfo()
	{
		$ret = DepositPlanDao::get($this->uid, array('va_info'));
		if (empty($ret))
		{
			self::insertDefault($this->uid);
			return array();
		}
		return empty($ret['va_info']) ? array() : $ret['va_info'];
	}

	private static function getFund($id)
	{
		$all = btstore_get()->FOUNDATION->toArray();
		if (!isset($all[$id]))
		{
			return null;
		}
		$fund = $all[$id];
		ksort($fund['return'], SORT_NUMERIC);
		return $fund;
	}

	public function buyDepositPlan($id, $num)
	{
		$id = intval($id);
		$num = intval($num);
		$fund = self::getFund($id);
		if (empty($fund) || $num <= 0)
		{
			Logger::warning('depositPlan buy: bad args id:%d num:%d', $id, $num);
			throw new Exception('fake');
		}

		$now = Util::getTime();
		// Lịch mở bán do ActivityMgr quyết định (trang admin "Hoạt động"); BUY_START/BUY_END là mặc định.
		if (ActivityMgr::window('depositplan', DepositPlanConf::BUY_START, DepositPlanConf::BUY_END, $now) === null)

		{
			Logger::warning('depositPlan buy: event not open');
			throw new Exception('fake');
		}

		$va = $this->getDepositPlanInfo();
		$bought = 0;
		foreach ($va as $order)
		{
			$bought += intval($order['num']);
		}
		if ($bought + $num > DepositPlanConf::MAX_NUM)
		{
			Logger::warning('depositPlan buy: over max, bought:%d num:%d', $bought, $num);
			throw new Exception('fake');
		}

		$user = EnUser::getInstance();
		if ($user->getVip() < intval($fund['vip']))
		{
			Logger::warning('depositPlan buy: vip %d < %d', $user->getVip(), $fund['vip']);
			throw new Exception('fake');
		}
		$cost = intval($fund['gold']) * $num;
		if (!$user->subGold($cost))
		{
			Logger::warning('depositPlan buy: not enough gold, need:%d', $cost);
			throw new Exception('fake');
		}
		$user->update();

		$va[] = array('id' => $id, 'num' => $num, 'reward' => 0, 'time' => $now);
		DepositPlanDao::update($this->uid, array('va_info' => array_values($va)));
		Logger::info('depositPlan buy: id:%d num:%d cost:%d', $id, $num, $cost);
		return 'ok';
	}

	public function receivePrize($pos)
	{
		$va = $this->getDepositPlanInfo();
		if (!is_numeric($pos) || !isset($va[intval($pos)]))
		{
			Logger::warning('depositPlan receive: bad pos %s', $pos);
			throw new Exception('fake');
		}
		$pos = intval($pos);
		$order = $va[$pos];
		$fund = self::getFund($order['id']);
		if (empty($fund))
		{
			throw new Exception('fake');
		}

		// Cùng cách tính với client: số ngày tròn kể từ mốc time.
		$days = floor((Util::getTime() - $order['time']) / 86400);
		$received = intval($order['reward']);
		$gold = 0;
		$i = 0;
		foreach ($fund['return'] as $day => $g)
		{
			if ($days < $day)
			{
				break;
			}
			if ($i >= $received)
			{
				$gold += intval($g);
			}
			$i++;
		}
		if ($gold <= 0)
		{
			Logger::warning('depositPlan receive: nothing to receive pos:%d', $pos);
			throw new Exception('fake');
		}

		$gold *= intval($order['num']);
		$va[$pos]['reward'] = $i;
		$user = EnUser::getInstance();
		$user->addGold($gold);
		$user->update();
		DepositPlanDao::update($this->uid, array('va_info' => $va));
		Logger::info('depositPlan receive: pos:%d gold:%d reward:%d', $pos, $gold, $i);
		return $gold;
	}
}
