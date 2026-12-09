<?php
/**
 * Vong quay may man (client: LuckyLotteryModule, XML: ernie.xml + ernie_reward.xml, vip.xml@ernie).
 * 2026-12-07: viet lai - ban cu chi la stub (khong tru vang, khong phat thuong, 'ids' rong lam client
 * loi trong try/catch sau khi da tru vang hien thi).
 * Bang t_pachinko co san trong DB.
 *  - vong ngoai: quay 1 o trong $OUT; o "enter" (vao vong trong) -> lan sau quay vong trong.
 *  - vong trong: quay 1 o trong $IN, xong tro lai vong ngoai.
 *  - 99999 = o thoi trang, doi theo htid nhan vat chinh ($CLOTHES).
 * XML khong co trong so -> server tu dat trong so theo pham chat (QUALITY_WEIGHT).
 */
class Pachinko implements IPachinko
{
	const TBL = 't_pachinko';
	const BEGIN_TIME = '20180908100000';
	const END_TIME = '20991018235959';
	const LEVEL_LIMIT = 50;
	const GOLD = 200;
	const BATCH_MAX = 100;
	const CLOTHES_GRID = 99999;
	const ENTER_WEIGHT = 60;

	private static $QUALITY_WEIGHT = array(4 => 100, 5 => 60, 6 => 25, 7 => 8);

	// id => array(belly1, belly2(*cap), item_tpl, item_num, enter, quality)  (sinh tu ernie_reward.xml)
	private static $REWARDS = array(
		20008 => array(2000000, 0, 0, 0, 0, 7),
		40002 => array(500000, 0, 0, 0, 0, 5),
		40003 => array(0, 0, 71006, 1, 0, 6),
		40006 => array(0, 0, 200010, 1, 0, 7),
		40007 => array(0, 0, 200009, 1, 0, 7),
		40012 => array(200000, 0, 0, 0, 0, 4),
		50003 => array(5000000, 0, 0, 0, 0, 7),
		1010002 => array(0, 0, 60075, 1, 0, 7),
		1010003 => array(0, 0, 60076, 1, 0, 7),
		1010004 => array(0, 0, 60071, 1, 0, 7),
		1010005 => array(0, 0, 60072, 1, 0, 7),
		1010006 => array(0, 0, 60024, 1, 0, 4),
		1030007 => array(0, 0, 110064, 1, 0, 7),
		1040008 => array(0, 0, 60109, 1, 0, 7),
		1040009 => array(0, 0, 60110, 1, 0, 7),
		1040012 => array(0, 0, 76007, 1, 0, 4),
		1050001 => array(0, 0, 2100091, 1, 0, 6),
		1050002 => array(0, 0, 2100092, 1, 0, 6),
		1050003 => array(0, 0, 2100093, 1, 0, 6),
		1050004 => array(0, 0, 2100094, 1, 0, 6),
		1050005 => array(0, 0, 2100095, 1, 0, 6),
		1050006 => array(0, 0, 2100096, 1, 0, 6),
		1050007 => array(0, 0, 2400011, 1, 0, 6),
		1050008 => array(0, 0, 75051, 1, 0, 6),
		1050009 => array(0, 0, 73012, 1, 0, 6),
		1050010 => array(0, 0, 70806, 1, 0, 5),
		1050011 => array(0, 0, 50029, 1, 0, 4),
		1050012 => array(0, 0, 78009, 1, 0, 4),
		1050013 => array(0, 0, 70808, 1, 0, 7),
		1050014 => array(0, 0, 78008, 1, 0, 6),
		1050015 => array(0, 0, 78007, 1, 0, 6),
		1050016 => array(100000, 0, 0, 0, 1, 6),
	);
	private static $OUT = array(1010004,1050007,1010005,40003,1010002,1010006,40012,99999,1040012,1050016,1050010,1050011,1050008,40002,40006,40007,1010003,1050009,1050012);
	private static $IN = array(1050007,1050014,1030007,1050015,99999,1040008,50003,1050008,1040009,20008,1050013);
	private static $CLOTHES = array(11001 => 1050001, 11002 => 1050002, 11003 => 1050003, 11004 => 1050004, 11005 => 1050005, 11006 => 1050006);

	private static $FIELDS = array('uid', 'coins', 'coin_time', 'gold_play_times', 'all_play_times',
			'inner_circle', 'status');

	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	/** vip.xml @ernie = "mien phi moi ngay|so lan vang moi ngay" */
	private static function vipTimes($vip)
	{
		return array($vip >= 1 ? 4 : 1, 8000);
	}

	public function getUserPachinkoInfo()
	{
		self::checkOpen();
		$info = $this->load();
		return array(
				'coins' => intval($info['coins']),
				'gold_play_times' => intval($info['gold_play_times']),
				'inner_circle' => intval($info['inner_circle']),
		);
	}

	public function play()
	{
		$ret = $this->doPlay(1);
		return array('bag' => $ret['bag'], 'id' => $ret['ids'][0]);
	}

	public function showHand($num = 1)
	{
		$ret = $this->doPlay($num);
		return array('bag' => $ret['bag'], 'ids' => $ret['ids'], 'inner_circle' => $ret['inner_circle']);
	}

	private function doPlay($num)
	{
		self::checkOpen();
		$num = intval($num);
		if ($num <= 0 || $num > self::BATCH_MAX)
		{
			Logger::warning('pachinko: invalid num:%d', $num);
			throw new Exception('fake');
		}
		$uid = $this->uid;
		$user = EnUser::getUserObj($uid);
		$level = $user->getLevel();
		if ($level < self::LEVEL_LIMIT)
		{
			Logger::warning('pachinko: level:%d < %d', $level, self::LEVEL_LIMIT);
			throw new Exception('fake');
		}
		$info = $this->load();
		$times = self::vipTimes($user->getVip());

		$useFree = min($num, intval($info['coins']));
		$useGold = $num - $useFree;
		if ($useGold > $times[1] - intval($info['gold_play_times']))
		{
			Logger::warning('pachinko: gold times limit need:%d used:%d', $useGold, $info['gold_play_times']);
			throw new Exception('fake');
		}
		$needGold = $useGold * self::GOLD;
		if ($needGold > $user->getGold())
		{
			Logger::warning('pachinko: gold not enough need:%d', $needGold);
			throw new Exception('fake');
		}

		$htid = $user->getMasterHeroObj()->getHtid();
		$clothes = isset(self::$CLOTHES[$htid]) ? self::$CLOTHES[$htid] : 0;
		$inner = intval($info['inner_circle']);
		$ids = array();
		$belly = 0;
		$items = array();
		for ($i = 0; $i < $num; $i++)
		{
			$id = self::pick($inner ? self::$IN : self::$OUT, $clothes);
			$c = self::$REWARDS[$id];
			$belly += $c[0] + $c[1] * $level;
			if ($c[2] > 0)
			{
				$items[$c[2]] = (isset($items[$c[2]]) ? $items[$c[2]] : 0) + $c[3];
			}
			// vong trong chi quay 1 lan; o "enter" o vong ngoai dua vao vong trong
			$inner = (!$inner && $c[4]) ? 1 : 0;
			$ids[] = $id;
		}

		$bag = BagManager::getInstance()->getBag($uid);
		if (!empty($items) && !$bag->addItemsByTemplateID($items, TRUE))
		{
			Logger::warning('pachinko: bag full, items:%s', $items);
			throw new Exception('fake');
		}
		if ($needGold > 0 && !$user->subGold($needGold))
		{
			throw new Exception('fake');
		}
		if ($belly > 0)
		{
			$user->addBelly($belly);
		}

		$grid = $bag->update();
		$user->update();
		$this->save(array(
				'coins' => intval($info['coins']) - $useFree,
				'gold_play_times' => intval($info['gold_play_times']) + $useGold,
				'all_play_times' => intval($info['all_play_times']) + $num,
				'inner_circle' => $inner,
		));
		Logger::info('pachinko uid:%d num:%d free:%d gold:%d needGold:%d belly:%d items:%s ids:%s',
				$uid, $num, $useFree, $useGold, $needGold, $belly, $items, $ids);

		// client (_addBagData) can danh sach item info co truong 'grid'
		$bagList = array();
		foreach ($grid as $gid => $itemInfo)
		{
			if (!empty($itemInfo))
			{
				$itemInfo['grid'] = $gid;
				$bagList[] = $itemInfo;
			}
		}
		return array('bag' => $bagList, 'ids' => $ids, 'inner_circle' => $inner);
	}

	private static function pick($grids, $clothes)
	{
		$cand = array();
		$sum = 0;
		foreach ($grids as $gid)
		{
			$id = $gid == self::CLOTHES_GRID ? $clothes : $gid;
			if (empty($id) || !isset(self::$REWARDS[$id]))
			{
				continue;
			}
			$c = self::$REWARDS[$id];
			$w = $c[4] ? self::ENTER_WEIGHT :
				(isset(self::$QUALITY_WEIGHT[$c[5]]) ? self::$QUALITY_WEIGHT[$c[5]] : 10);
			$cand[] = array($id, $w);
			$sum += $w;
		}
		if ($sum <= 0)
		{
			throw new Exception('config');
		}
		$r = mt_rand(1, $sum);
		foreach ($cand as $x)
		{
			$r -= $x[1];
			if ($r <= 0)
			{
				return $x[0];
			}
		}
		return $x[0];
	}

	private static function checkOpen()
	{
		$now = Util::getTime();
		// Lịch do ActivityMgr quyết định (trang admin "Hoạt động"); hằng số là mặc định.
		if (ActivityMgr::window('pachinko', self::BEGIN_TIME, self::END_TIME, $now) === null)

		{
			throw new Exception('fake');
		}
	}

	/** doc trang thai, moi ngay (4h) cong so lan mien phi (cong don) va reset so lan vang */
	private function load()
	{
		$data = new CData();
		$ret = $data->select(self::$FIELDS)->from(self::TBL)->where('uid', '=', $this->uid)->query();
		$now = Util::getTime();
		$user = EnUser::getUserObj($this->uid);
		$times = self::vipTimes($user->getVip());
		if (empty($ret))
		{
			$info = array('uid' => $this->uid, 'coins' => $times[0], 'coin_time' => $now,
					'gold_play_times' => 0, 'all_play_times' => 0, 'inner_circle' => 0,
					'va_pachinko_info' => array(), 'status' => 1);
			$data = new CData();
			$data->insertInto(self::TBL)->values($info)->query();
			return $info;
		}
		$info = $ret[0];
		if (!Util::isSameDay($info['coin_time']))
		{
			$info['coins'] = intval($info['coins']) + $times[0];
			$info['gold_play_times'] = 0;
			$info['coin_time'] = $now;
			$this->save(array('coins' => $info['coins'], 'gold_play_times' => 0, 'coin_time' => $now));
		}
		return $info;
	}

	private function save($values)
	{
		$data = new CData();
		$data->update(self::TBL)->set($values)->where('uid', '=', $this->uid)->query();
	}
}
