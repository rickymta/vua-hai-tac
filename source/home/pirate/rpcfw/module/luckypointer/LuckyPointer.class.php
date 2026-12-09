<?php
/**
 * Quay so may man (client: RouletteWheelModule, XML: LuckyPointer.xml + LuckyPointer_reward.xml).
 * 2026-12-07: viet lai - ban cu chi la stub tra du lieu gia (phan thuong id 20009/20001 khong
 * ton tai trong LuckyPointer_reward.xml lam client loi null sau khi da tru vang hien thi).
 * Trang thai luu o bang t_lucky_pointer (xem module/luckypointer/doc/t_lucky_pointer.sql).
 */
class LuckyPointer implements ILuckyPointer
{
	const TBL = 't_lucky_pointer';
	const START_TIME = '20180908100000';
	const END_TIME = '20991008235959';
	const NEED_LEVEL = 0;
	const FREE_NUM = 2;			// freeNum
	const GOLD = 200;			// gold / lan
	const TICKET_TPL = 2500005;	// itemExchange
	const TICKET_NUM = 1;
	const GOLD_DAY_MAX = 9999;	// vip.xml luckypointerGoldtime (moi cap VIP deu 9999)
	const BATCH_MAX = 100;		// maxluckytime

	// specialitem="1|10" specialcost="30000|50000": chi mo khi tong vang da tieu o HD >= nguong
	private static $SPECIAL_COST = array(1 => 30000, 10 => 50000);
	// getonly="1,10,20": moi nguoi chi nhan 1 lan
	private static $GET_ONLY = array(1, 10, 20);

	// id => array(type, item_tpl, item_num, weight, multinum, multiweight, freeget)  (sinh tu LuckyPointer_reward.xml)
	private static $REWARDS = array(
		1 => array(1, 110059, 1, 80000, 0, 800, 1),
		2 => array(2, 0, 0, 2000, 5, 2000, 1),
		3 => array(1, 2217102, 1, 400, 0, 400, 1),
		4 => array(1, 121501, 2, 100000, 0, 100000, 1),
		5 => array(1, 70302, 1, 22500, 0, 22500, 1),
		6 => array(1, 70725, 1, 80000, 0, 80000, 1),
		7 => array(1, 81120, 1, 52650, 0, 52650, 1),
		8 => array(1, 2227102, 1, 300, 0, 300, 1),
		9 => array(1, 60071, 1, 800, 0, 800, 1),
		10 => array(1, 2400003, 1, 550, 0, 550, 1),
		11 => array(2, 0, 0, 2000, 3, 2000, 1),
		12 => array(1, 2237102, 1, 400, 0, 400, 1),
		13 => array(1, 121502, 2, 80000, 0, 80000, 1),
		14 => array(1, 70724, 1, 50000, 0, 50000, 1),
		15 => array(1, 73005, 1, 80000, 0, 80000, 1),
		16 => array(1, 120013, 1, 65000, 0, 65000, 1),
		17 => array(1, 2247102, 1, 300, 0, 300, 1),
		18 => array(1, 60022, 1, 120000, 0, 120000, 1),
		19 => array(1, 60072, 1, 800, 0, 800, 1),
		20 => array(1, 70194, 1, 4000, 0, 4000, 1),
		21 => array(2, 0, 0, 2000, 3, 2000, 1),
		22 => array(1, 2257102, 1, 300, 0, 300, 1),
		23 => array(1, 121503, 2, 60000, 0, 60000, 1),
		24 => array(1, 73004, 1, 55000, 0, 55000, 1),
		25 => array(1, 70523, 1, 80000, 0, 80000, 1),
		26 => array(1, 70200, 1, 70000, 0, 70000, 1),
		27 => array(1, 2267102, 1, 200, 0, 200, 1),
		28 => array(1, 60024, 1, 70000, 0, 70000, 1),
		29 => array(1, 110059, 1, 800, 0, 800, 1),
		30 => array(2, 0, 0, 2000, 5, 2000, 1),
		31 => array(1, 2217105, 1, 400, 0, 400, 1),
		32 => array(1, 120031, 2, 100000, 0, 100000, 1),
		33 => array(1, 70303, 1, 22500, 0, 22500, 1),
		34 => array(1, 70725, 1, 80000, 0, 80000, 1),
		35 => array(1, 81120, 1, 52650, 0, 52650, 1),
		36 => array(1, 2227105, 1, 300, 0, 300, 1),
		37 => array(1, 60073, 1, 800, 0, 800, 1),
		38 => array(1, 2400003, 1, 550, 0, 550, 1),
		39 => array(2, 0, 0, 2000, 3, 2000, 1),
		40 => array(1, 2237105, 1, 400, 0, 400, 1),
		41 => array(1, 120032, 2, 80000, 0, 80000, 1),
		42 => array(1, 70724, 1, 50000, 0, 50000, 1),
		43 => array(1, 73005, 1, 80000, 0, 80000, 1),
		44 => array(1, 120013, 1, 65000, 0, 65000, 1),
		45 => array(1, 2247105, 1, 300, 0, 300, 1),
		46 => array(1, 60022, 1, 120000, 0, 120000, 1),
		47 => array(1, 60074, 1, 800, 0, 800, 1),
		48 => array(1, 70194, 1, 4000, 0, 4000, 1),
		49 => array(2, 0, 0, 2000, 3, 2000, 1),
		50 => array(1, 2257105, 1, 300, 0, 300, 1),
		51 => array(1, 120033, 2, 60000, 0, 60000, 1),
		52 => array(1, 73004, 1, 55000, 0, 55000, 1),
		53 => array(1, 70523, 1, 80000, 0, 80000, 1),
		54 => array(1, 70200, 1, 70000, 0, 70000, 1),
		55 => array(1, 2267105, 1, 200, 0, 200, 1),
		56 => array(1, 60024, 1, 70000, 0, 70000, 1),
		57 => array(1, 110059, 1, 800, 0, 800, 1),
		58 => array(2, 0, 0, 2000, 5, 2000, 1),
		59 => array(1, 2217106, 1, 400, 0, 400, 1),
		60 => array(1, 120031, 2, 100000, 0, 100000, 1),
		61 => array(1, 70304, 1, 22500, 0, 22500, 1),
		62 => array(1, 70725, 1, 80000, 0, 80000, 1),
		63 => array(1, 81120, 1, 52650, 0, 52650, 1),
		64 => array(1, 2227106, 1, 300, 0, 300, 1),
		65 => array(1, 60085, 1, 800, 0, 800, 1),
		66 => array(1, 2400003, 1, 550, 0, 550, 1),
		67 => array(2, 0, 0, 2000, 3, 2000, 1),
		68 => array(1, 2237106, 1, 400, 0, 400, 1),
		69 => array(1, 120032, 2, 80000, 0, 80000, 1),
		70 => array(1, 70724, 1, 50000, 0, 50000, 1),
		71 => array(1, 73005, 1, 80000, 0, 80000, 1),
		72 => array(1, 120013, 1, 65000, 0, 65000, 1),
		73 => array(1, 2247106, 1, 300, 0, 300, 1),
		74 => array(1, 60022, 1, 120000, 0, 120000, 1),
		75 => array(1, 60086, 1, 800, 0, 800, 1),
		76 => array(1, 70194, 1, 4000, 0, 4000, 1),
		77 => array(2, 0, 0, 2000, 3, 2000, 1),
		78 => array(1, 2257106, 1, 300, 0, 300, 1),
		79 => array(1, 120033, 2, 60000, 0, 60000, 1),
		80 => array(1, 73004, 1, 55000, 0, 55000, 1),
		81 => array(1, 70523, 1, 80000, 0, 80000, 1),
		82 => array(1, 70200, 1, 70000, 0, 70000, 1),
		83 => array(1, 2267106, 1, 200, 0, 200, 1),
		84 => array(1, 60024, 1, 70000, 0, 70000, 1),
	);
	// level="0|110|135"
	private static $LEVELS = array(0,110,135);
	private static $LEVEL_GOODS = array(
		array(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28),
		array(1,30,31,32,33,34,35,36,37,10,39,40,41,42,43,44,45,46,47,20,49,50,51,52,53,54,55,56),
		array(1,58,59,60,61,62,63,64,65,10,67,68,69,70,71,72,73,74,75,20,77,78,79,80,81,82,83,84)
	);
	private static $FIELDS = array('uid', 'free_times', 'gold_times', 'multiple', 'reward_id',
			'refresh_time', 'spend_gold', 'got_only');

	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		self::checkOpen();
		$info = $this->load();
		return array(
				'freetimes' => intval($info['free_times']),
				'goldtimes' => max(0, self::GOLD_DAY_MAX - intval($info['gold_times'])),
				'multiple' => intval($info['multiple']),
				'rewardid' => intval($info['reward_id']),
		);
	}

	/**
	 * @param int $num			so lan quay
	 * client gui them so lan free/phieu/vang no tinh duoc; server tu tinh lai, khong tin client.
	 */
	public function roll($num = 1, $freeTimes = 0, $goodsTimes = 0, $goldTimes = 0)
	{
		self::checkOpen();
		$num = intval($num);
		if ($num <= 0 || $num > self::BATCH_MAX)
		{
			Logger::warning('luckypointer roll: invalid num:%d', $num);
			throw new Exception('fake');
		}
		$uid = $this->uid;
		$info = $this->load();
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < self::NEED_LEVEL)
		{
			throw new Exception('fake');
		}
		$bag = BagManager::getInstance()->getBag($uid);

		// thu tu: mien phi -> phieu -> vang (giong DataProxy.check cua client)
		$useFree = min($num, intval($info['free_times']));
		$left = $num - $useFree;
		$ticketNum = 0;
		try
		{
			$ticketNum = $bag->getItemNumByTemplateID(self::TICKET_TPL);
		}
		catch (Exception $e)
		{
			$ticketNum = 0;	// server chua co mau vat pham phieu
		}
		$useTicket = min($left, intval($ticketNum / self::TICKET_NUM));
		$left -= $useTicket;
		$useGold = $left;
		if ($useGold > self::GOLD_DAY_MAX - intval($info['gold_times']))
		{
			Logger::warning('luckypointer roll: gold times limit, need:%d used:%d', $useGold, $info['gold_times']);
			throw new Exception('fake');
		}
		$needGold = $useGold * self::GOLD;
		if ($needGold > $user->getGold())
		{
			Logger::warning('luckypointer roll: gold not enough need:%d', $needGold);
			throw new Exception('fake');
		}

		$tier = self::getTier($user->getLevel());
		$gotOnly = $info['got_only'] === '' ? array() : array_map('intval', explode(',', $info['got_only']));
		$spendGold = intval($info['spend_gold']);
		$multiple = intval($info['multiple']);
		$rewards = array();
		$items = array();
		$lastId = intval($info['reward_id']);
		for ($i = 0; $i < $num; $i++)
		{
			$isFree = $i < $useFree;
			if ($i >= $useFree + $useTicket)
			{
				$spendGold += self::GOLD;
			}
			$id = self::pick($tier, $multiple > 1, $isFree, $spendGold, $gotOnly);
			$conf = self::$REWARDS[$id];
			if ($conf[0] == 2)
			{
				// trung o nhan boi: lan nay khong co vat pham, lan sau nhan boi
				$multiple = $conf[4];
				$rewards[] = array('id' => $id, 'multiple' => 1);
			}
			else
			{
				$m = $multiple > 1 ? $multiple : 1;
				$tpl = $conf[1];
				$items[$tpl] = (isset($items[$tpl]) ? $items[$tpl] : 0) + $conf[2] * $m;
				$rewards[] = array('id' => $id, 'multiple' => $m);
				$multiple = 0;
				if (in_array($id, self::$GET_ONLY) && !in_array($id, $gotOnly))
				{
					$gotOnly[] = $id;
				}
			}
			$lastId = $id;
		}

		// tru tai nguyen + cong vat pham trong bo nho; neu loi thi nem truoc khi ghi
		if ($useTicket > 0 && !$bag->deleteItembyTemplateID(self::TICKET_TPL, $useTicket * self::TICKET_NUM))
		{
			Logger::warning('luckypointer roll: delete ticket failed');
			throw new Exception('fake');
		}
		if (!empty($items) && !$bag->addItemsByTemplateID($items, TRUE))
		{
			Logger::warning('luckypointer roll: bag full, items:%s', $items);
			throw new Exception('fake');
		}
		if ($needGold > 0)
		{
			if (!$user->subGold($needGold))
			{
				throw new Exception('fake');
			}
		}

		$grid = $bag->update();
		$user->update();
		$this->save(array(
				'free_times' => intval($info['free_times']) - $useFree,
				'gold_times' => intval($info['gold_times']) + $useGold,
				'multiple' => $multiple,
				'reward_id' => $lastId,
				'spend_gold' => $spendGold,
				'got_only' => implode(',', $gotOnly),
		));
		Logger::info('luckypointer roll uid:%d num:%d free:%d ticket:%d gold:%d needGold:%d items:%s',
				$uid, $num, $useFree, $useTicket, $useGold, $needGold, $items);

		return array(
				'needGold' => $needGold,
				'reward' => $rewards,
				'baginfo' => $grid,
		);
	}

	public function getRollLog()
	{
		return array();
	}

	private static function checkOpen()
	{
		$now = Util::getTime();
		// Lịch do ActivityMgr quyết định (trang admin "Hoạt động"); hằng số là mặc định.
		if (ActivityMgr::window('luckypointer', self::START_TIME, self::END_TIME, $now) === null)

		{
			throw new Exception('fake');
		}
	}

	private static function getTier($level)
	{
		$tier = 0;
		foreach (self::$LEVELS as $i => $lv)
		{
			if ($level >= $lv)
			{
				$tier = $i;
			}
		}
		return min($tier, count(self::$LEVEL_GOODS) - 1);
	}

	private static function pick($tier, $hasMultiple, $isFree, $spendGold, $gotOnly)
	{
		$cand = array();
		$sum = 0;
		foreach (self::$LEVEL_GOODS[$tier] as $id)
		{
			if (!isset(self::$REWARDS[$id]))
			{
				continue;
			}
			$c = self::$REWARDS[$id];
			if ($isFree && !$c[6])
			{
				continue;
			}
			if (isset(self::$SPECIAL_COST[$id]) && $spendGold < self::$SPECIAL_COST[$id])
			{
				continue;
			}
			if (in_array($id, self::$GET_ONLY) && in_array($id, $gotOnly))
			{
				continue;
			}
			$w = $hasMultiple ? $c[5] : $c[3];
			if ($w <= 0)
			{
				continue;
			}
			$cand[$id] = $w;
			$sum += $w;
		}
		if ($sum <= 0)
		{
			throw new Exception('config');
		}
		$r = mt_rand(1, $sum);
		foreach ($cand as $id => $w)
		{
			$r -= $w;
			if ($r <= 0)
			{
				return $id;
			}
		}
		return $id;
	}

	private function load()
	{
		$data = new CData();
		$ret = $data->select(self::$FIELDS)->from(self::TBL)->where('uid', '=', $this->uid)->query();
		$now = Util::getTime();
		if (empty($ret))
		{
			$info = array('uid' => $this->uid, 'free_times' => self::FREE_NUM, 'gold_times' => 0,
					'multiple' => 0, 'reward_id' => 0, 'refresh_time' => $now, 'spend_gold' => 0,
					'got_only' => '');
			$data = new CData();
			$data->insertInto(self::TBL)->values($info)->query();
			return $info;
		}
		$info = $ret[0];
		if (!Util::isSameDay($info['refresh_time']))
		{
			$info['free_times'] = self::FREE_NUM;
			$info['gold_times'] = 0;
			$info['refresh_time'] = $now;
			$this->save(array('free_times' => $info['free_times'], 'gold_times' => 0, 'refresh_time' => $now));
		}
		return $info;
	}

	private function save($values)
	{
		$data = new CData();
		$data->update(self::TBL)->set($values)->where('uid', '=', $this->uid)->query();
	}
}
