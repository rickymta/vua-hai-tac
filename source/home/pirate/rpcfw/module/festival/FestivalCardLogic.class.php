<?php
/**
 * Thu thập thẻ bài (festival.buyCard / getAreadyBuyInfo / sellCards), trước đây chỉ trả array().
 *
 * - Thẻ là vật phẩm trong túi. Có thẻ bằng cách đánh thắng quái PB thường (copyDrop, CardActivityConf::DROP_RATE)
 *   hoặc bổ sung bằng vàng (buyCard), mỗi bộ tối đa 'max' lần trong một kỳ HĐ.
 * - Đủ 1 lá mỗi thẻ của bộ thì đổi (sellCards) lấy gói REWARD_ONLINE_LIB 'prize' (card_set.xml @prizeId).
 * Lịch: ActivityMgr::window('cardactivity', CardActivityConf::START, CardActivityConf::END); số lần bổ sung
 * tính theo kỳ (aid), sang kỳ mới thì về 0.
 */
class FestivalCardLogic
{
	const TBL = 't_card_activity';

	public static function window($now = 0)
	{
		return ActivityMgr::window('cardactivity', CardActivityConf::START, CardActivityConf::END, $now);
	}

	/** Các bộ đang mở: id => array(max, prize, cards). */
	public static function sets()
	{
		$all = ActivityMgr::rewards('cardactivity', CardActivityConf::$SETS);
		$ret = array();
		foreach (CardActivityConf::$ACTIVE_SETS as $id)
		{
			if (isset($all[$id]))
			{
				$ret[$id] = $all[$id];
			}
		}
		return $ret;
	}

	/** id bộ chứa thẻ $tpl, 0 nếu không có. */
	public static function setOfCard($sets, $tpl)
	{
		foreach ($sets as $id => $s)
		{
			if (isset($s['cards'][$tpl]))
			{
				return $id;
			}
		}
		return 0;
	}

	/** set_id => array(aid, buy_times, buy_time) */
	public static function rows($uid)
	{
		$data = new CData();
		$rows = $data->select(array('set_id', 'aid', 'buy_times', 'buy_time'))->from(self::TBL)
			->where('uid', '=', $uid)->query();
		$ret = array();
		foreach ($rows as $r)
		{
			$ret[intval($r['set_id'])] = $r;
		}
		return $ret;
	}

	private static function saveRow($uid, $setId, $aid, $times, $now)
	{
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values(array('uid' => $uid, 'set_id' => $setId, 'aid' => $aid,
			'buy_times' => $times, 'buy_time' => $now))->query();
	}

	private static function levelOk($uid)
	{
		return EnUser::getUserObj($uid)->getMasterHeroLevel() >= CardActivityConf::LEVEL;
	}

	/**
	 * Số lần đã bổ sung trong kỳ hiện tại: set_id => array('buy_times' => n, 'time' => lần bổ sung cuối).
	 * Client chỉ cộng các mục có time nằm trong startTime..endTime của card_activity.xml.
	 */
	public static function getAreadyBuyInfo($uid)
	{
		$win = self::window();
		$ret = array();
		if ($win === null)
		{
			return $ret;
		}
		foreach (self::rows($uid) as $setId => $r)
		{
			if (intval($r['aid']) == $win['aid'] && intval($r['buy_times']) > 0)
			{
				$ret[$setId] = array('buy_times' => intval($r['buy_times']), 'time' => intval($r['buy_time']));
			}
		}
		return $ret;
	}

	/**
	 * Bổ sung (mua) 1 thẻ bằng vàng.
	 * @return array|string các ô túi đã đổi, hoặc 'err'
	 */
	public static function buyCard($uid, $tpl)
	{
		$now = Util::getTime();
		$win = self::window($now);
		if ($win === null || !self::levelOk($uid))
		{
			Logger::warning('cardactivity buy: closed or level too low');
			return 'err';
		}
		$sets = self::sets();
		$setId = self::setOfCard($sets, $tpl);
		if ($setId == 0)
		{
			Logger::warning('cardactivity buy: card %d not in active sets', $tpl);
			return 'err';
		}
		$rows = self::rows($uid);
		$times = (isset($rows[$setId]) && intval($rows[$setId]['aid']) == $win['aid'])
			? intval($rows[$setId]['buy_times']) : 0;
		if ($times >= intval($sets[$setId]['max']))
		{
			Logger::warning('cardactivity buy: set %d limit %d reached', $setId, $sets[$setId]['max']);
			return 'err';
		}
		$cost = intval($sets[$setId]['cards'][$tpl]);
		$user = EnUser::getUserObj($uid);
		if ($cost > 0 && !$user->subGold($cost))
		{
			Logger::warning('cardactivity buy: not enough gold, need %d', $cost);
			return 'err';
		}
		$bag = BagManager::getInstance()->getBag($uid);
		if (!$bag->addItemByTemplateID($tpl, 1))
		{
			Logger::warning('cardactivity buy: bag full');
			throw new Exception('fake');
		}
		$user->update();
		$grid = $bag->update();
		self::saveRow($uid, $setId, $win['aid'], $times + 1, $now);
		Logger::info('cardactivity buy: set:%d card:%d cost:%d times:%d', $setId, $tpl, $cost, $times + 1);
		return $grid;
	}

	/**
	 * Đổi đủ bộ thẻ lấy thưởng.
	 * @return array belly, experience, gold, execution, prestige..., grid; hoặc 'err'
	 */
	public static function sellCards($uid, $setId)
	{
		$win = self::window();
		if ($win === null || !self::levelOk($uid))
		{
			Logger::warning('cardactivity sell: closed or level too low');
			return 'err';
		}
		$sets = self::sets();
		if (!isset($sets[$setId]))
		{
			Logger::warning('cardactivity sell: invalid set %d', $setId);
			return 'err';
		}
		$prize = intval($sets[$setId]['prize']);
		if (!isset(btstore_get()->REWARD_ONLINE_LIB[$prize]))
		{
			Logger::warning('cardactivity sell: prize %d not in REWARD_ONLINE_LIB', $prize);
			return 'err';
		}
		$bag = BagManager::getInstance()->getBag($uid);
		foreach ($sets[$setId]['cards'] as $tpl => $cost)
		{
			if ($bag->getItemNumByTemplateID($tpl) < 1)
			{
				Logger::warning('cardactivity sell: set %d missing card %d', $setId, $tpl);
				return 'err';
			}
		}
		foreach ($sets[$setId]['cards'] as $tpl => $cost)
		{
			if (!$bag->deleteItembyTemplateID($tpl, 1))
			{
				throw new Exception('fake');
			}
		}
		// RewardUtil cộng tiền/vật phẩm, gọi user->update() và bag->update() (khi có vật phẩm)
		$ret = RewardUtil::rewardById($uid, $prize);
		if (!isset($ret['grid']))
		{
			$ret['grid'] = $bag->update();
		}
		Logger::info('cardactivity sell: set:%d prize:%d', $setId, $prize);
		return $ret;
	}

	/**
	 * Hook rơi thẻ khi thắng quái PB thường (CopyLogic::dropItems).
	 * @return array các tpl thẻ rơi (0 hoặc 1 phần tử). Không bao giờ ném lỗi.
	 */
	public static function copyDrop()
	{
		try
		{
			if (self::window() === null || mt_rand(1, 10000) > CardActivityConf::DROP_RATE)
			{
				return array();
			}
			$uid = RPCContext::getInstance()->getUid();
			if (empty($uid) || !self::levelOk($uid))
			{
				return array();
			}
			$cards = array();
			foreach (self::sets() as $s)
			{
				foreach ($s['cards'] as $tpl => $cost)
				{
					$cards[] = intval($tpl);
				}
			}
			if (empty($cards))
			{
				return array();
			}
			$tpl = $cards[mt_rand(0, count($cards) - 1)];
			Logger::info('cardactivity drop: card %d', $tpl);
			return array($tpl);
		}
		catch (Exception $e)
		{
			Logger::warning('cardactivity drop: %s', $e->getMessage());
			return array();
		}
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
