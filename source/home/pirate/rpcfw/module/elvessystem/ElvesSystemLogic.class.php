<?php
/**
 * Rừng Tinh Linh (精灵系统). Bản gốc không có file này; viết lại cho bản offline.
 * Cấu hình: ElvesSystemConfData (sinh từ genius*.xml của client). Dữ liệu: bảng t_elves_system.
 * Xem docs/elves-system/README.md.
 *
 * va_elvesinfo = array(
 *   'next_id'    => id cho tinh linh kế tiếp,
 *   'collection' => array(tid => 1)      bộ sưu tập (giữ cả khi đã thả),
 *   'elvesInfo'  => array(id => array(
 *       'elveTid', 'level', 'exp' (kinh nghiệm trong cấp hiện tại), 'cave_status' (0 rừng / 1 hang),
 *       'owner' (hid tướng đang mang, 0 = không), 'starttime', 'rewardtime', 'rewardItem' (tid => số),
 *       'talent_lv', 'transfer_times', 'be_transfer_times')))
 */
class ElvesSystemLogic
{
	/** Tinh linh tặng khi mở Rừng Tinh Linh lần đầu (Ding), để tính năng dùng được ngay. */
	const STARTER_TID = 1;

	const COST_ITEM = 1;
	const COST_GOLD = 0;

	/** uid => dòng t_elves_system đã đọc trong request này. */
	private static $cache = array();

	public static function conf()
	{
		return ElvesSystemConfData::$CONF;
	}

	private static function elveConf($tid)
	{
		$conf = self::conf();
		return isset($conf['elves'][$tid]) ? $conf['elves'][$tid] : false;
	}

	/* ---------------- đọc / ghi ---------------- */

	/** Dòng của người chơi (tạo mới kèm tinh linh khởi đầu nếu chưa có). $create = false: không tạo. */
	public static function getRow($uid, $create = true)
	{
		if (isset(self::$cache[$uid]))
		{
			if (self::$cache[$uid] !== false || !$create)
			{
				return self::$cache[$uid];
			}
			$row = false;
		}
		else
		{
			$row = ElvesSystemDao::get($uid);
		}
		if ($row === false)
		{
			if (!$create)
			{
				self::$cache[$uid] = false;
				return false;
			}
			$row = array('uid' => $uid, 'forest_slots' => 1, 'cave_slots' => 1,
					'normal_feed_date' => 0, 'normal_feed_times' => 0, 'gold_feed_date' => 0, 'gold_feed_times' => 0,
					'va_elvesinfo' => array('next_id' => 1, 'collection' => array(), 'elvesInfo' => array()));
			self::addElveToRow($row, self::STARTER_TID);
			ElvesSystemDao::insert($row);
			Logger::info('elvessystem init uid:%d starter tid:%d', $uid, self::STARTER_TID);
		}
		if (!is_array($row['va_elvesinfo']))
		{
			$row['va_elvesinfo'] = array();
		}
		$row['va_elvesinfo'] += array('next_id' => 1, 'collection' => array(), 'elvesInfo' => array());
		self::$cache[$uid] = $row;
		return $row;
	}

	private static function save($row)
	{
		self::$cache[$row['uid']] = $row;
		ElvesSystemDao::update($row['uid'], $row);
	}

	/** Thêm tinh linh vào rừng (không kiểm tra ô). Trả id mới. */
	private static function addElveToRow(&$row, $tid)
	{
		$id = intval($row['va_elvesinfo']['next_id']);
		$row['va_elvesinfo']['next_id'] = $id + 1;
		$elve = array('elveTid' => intval($tid), 'level' => 1, 'exp' => 0, 'cave_status' => 0, 'owner' => 0,
				'starttime' => 0, 'rewardtime' => 0, 'rewardItem' => array(),
				'talent_lv' => 1, 'transfer_times' => 0, 'be_transfer_times' => 0);
		self::startHunt($elve, Util::getTime());
		$row['va_elvesinfo']['elvesInfo'][$id] = $elve;
		$row['va_elvesinfo']['collection'][intval($tid)] = 1;
		return $id;
	}

	private static function countPlace($row, $inCave)
	{
		$n = 0;
		foreach ($row['va_elvesinfo']['elvesInfo'] as $e)
		{
			if (!empty($e['cave_status']) == $inCave)
			{
				$n++;
			}
		}
		return $n;
	}

	private static function &getElve(&$row, $elveid)
	{
		if (!isset($row['va_elvesinfo']['elvesInfo'][$elveid]))
		{
			Logger::warning('elvessystem: no elve %d uid:%d', $elveid, $row['uid']);
			throw new Exception('fake');
		}
		return $row['va_elvesinfo']['elvesInfo'][$elveid];
	}

	/* ---------------- dữ liệu cho client ---------------- */

	private static function feedLimit($uid)
	{
		$conf = self::conf();
		$vip = EnUser::getUserObj($uid)->getVip();
		while ($vip > 0 && !isset($conf['vip'][$vip]))
		{
			$vip--;
		}
		return isset($conf['vip'][$vip]) ? $conf['vip'][$vip] : array(10, 5);
	}

	/** Số lượt bồi dưỡng đã dùng hôm nay ($type 'normal' | 'gold'). */
	private static function usedFeed($row, $type)
	{
		if (!Util::isSameDay(intval($row[$type . '_feed_date'])))
		{
			return 0;
		}
		return intval($row[$type . '_feed_times']);
	}

	public static function getMasterHid($uid)
	{
		return EnUser::getUserObj($uid)->getMasterHeroObj()->getHid();
	}

	public static function toClient($row)
	{
		$uid = $row['uid'];
		list($normalMax, $goldMax) = self::feedLimit($uid);
		$masterHid = self::getMasterHid($uid);
		$equip = 0;
		$elves = array();
		foreach ($row['va_elvesinfo']['elvesInfo'] as $id => $e)
		{
			if (!self::elveConf($e['elveTid']))
			{
				continue;
			}
			$e['cave_status'] = !empty($e['cave_status']);
			$e['forest_status'] = $e['cave_status'] ? 0 : 1;
			$elves[$id] = $e;
			if ($e['owner'] == $masterHid)
			{
				$equip = $id;
			}
		}
		return array(
			'uid' => $uid,
			'status' => 1,
			'forest_slots' => intval($row['forest_slots']),
			'cave_slots' => intval($row['cave_slots']),
			'warehouse_slots' => intval($row['cave_slots']),
			'equip_elveid' => $equip,
			'normal_feed_date' => intval($row['normal_feed_date']),
			'normal_feed_times' => max(0, $normalMax - self::usedFeed($row, 'normal')),
			'gold_feed_date' => intval($row['gold_feed_date']),
			'gold_feed_times' => max(0, $goldMax - self::usedFeed($row, 'gold')),
			'va_elvesinfo' => array('elvesInfo' => $elves),
		);
	}

	public static function getUserElvesInfo($uid)
	{
		return self::toClient(self::getRow($uid));
	}

	public static function getCollectionInfo($uid)
	{
		$row = self::getRow($uid);
		return array('ids' => $row['va_elvesinfo']['collection']);
	}

	public static function getCurElvesInfo($uid, $elveid)
	{
		$row = self::getRow($uid);
		$info = self::toClient($row);
		if ($elveid == 0)
		{
			$elveid = $info['equip_elveid'];
		}
		return isset($info['va_elvesinfo']['elvesInfo'][$elveid]) ? $info['va_elvesinfo']['elvesInfo'][$elveid] : array();
	}

	/* ---------------- trang bị ---------------- */

	public static function equip($uid, $elveid, $hid)
	{
		$row = self::getRow($uid);
		$elve = &self::getElve($row, $elveid);
		if (!empty($elve['cave_status']))
		{
			Logger::warning('elvessystem.equip: elve %d is in cave', $elveid);
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj($uid);
		if ($hid == 0)
		{
			$hid = self::getMasterHid($uid);
		}
		$recruit = $user->getRecruitHeroes();
		if (!isset($recruit[$hid]))
		{
			Logger::warning('elvessystem.equip: hero %d not recruited', $hid);
			throw new Exception('fake');
		}
		foreach ($row['va_elvesinfo']['elvesInfo'] as $id => $e)
		{
			if ($e['owner'] == $hid && $id != $elveid)
			{
				$row['va_elvesinfo']['elvesInfo'][$id]['owner'] = 0;
			}
		}
		$elve['owner'] = $hid;
		unset($elve);
		self::save($row);
		Logger::info('elvessystem.equip uid:%d elve:%d hid:%d', $uid, $elveid, $hid);
		return self::toClient($row);
	}

	public static function unequip($uid, $elveid)
	{
		$row = self::getRow($uid);
		$elve = &self::getElve($row, $elveid);
		$elve['owner'] = 0;
		unset($elve);
		self::save($row);
		return self::toClient($row);
	}

	/** hid => elveid, cho va_hero.elveInfo (Hero::getRecruitHeroes). */
	public static function getHeroElveMap($uid)
	{
		if (!EnSwitch::isOpen(SwitchDef::ELVES_SYSTEM, $uid))
		{
			return array();
		}
		$row = self::getRow($uid, false);
		if ($row === false)
		{
			return array();
		}
		$map = array();
		foreach ($row['va_elvesinfo']['elvesInfo'] as $id => $e)
		{
			if (!empty($e['owner']) && empty($e['cave_status']))
			{
				$map[$e['owner']] = $id;
			}
		}
		return $map;
	}

	/** Khi đổi toàn bộ trang bị giữa 2 tướng (hero.moveAllArmingAndJewelry) thì đổi cả tinh linh. */
	public static function swapOwner($uid, $hidA, $hidB)
	{
		if (!EnSwitch::isOpen(SwitchDef::ELVES_SYSTEM, $uid))
		{
			return;
		}
		$row = self::getRow($uid, false);
		if ($row === false)
		{
			return;
		}
		$changed = false;
		foreach ($row['va_elvesinfo']['elvesInfo'] as $id => $e)
		{
			if ($e['owner'] == $hidA || $e['owner'] == $hidB)
			{
				$row['va_elvesinfo']['elvesInfo'][$id]['owner'] = ($e['owner'] == $hidA) ? $hidB : $hidA;
				$changed = true;
			}
		}
		if ($changed)
		{
			self::save($row);
		}
	}

	/* ---------------- thuộc tính ---------------- */

	private static function addAttr(&$out, $arr)
	{
		foreach ($arr as $k => $v)
		{
			$out[$k] = (isset($out[$k]) ? $out[$k] : 0) + $v;
		}
	}

	/** Thuộc tính một tinh linh cộng cho tướng mang nó: cơ bản + trưởng thành, thuộc tính thêm theo cấp, thiên phú. */
	public static function elveAttr($e)
	{
		$c = self::elveConf($e['elveTid']);
		if ($c === false)
		{
			return array();
		}
		$conf = self::conf();
		$lv = max(1, intval($e['level']));
		$out = array();
		foreach ($c['base'] as $aid => $v)
		{
			self::addAttr($out, array($aid => $v + $c['grow'] * ($lv - 1)));
		}
		foreach ($c['extraLv'] as $i => $need)
		{
			if ($lv >= $need && isset($c['extraIds'][$i]) && isset($conf['extra'][$c['extraIds'][$i]]))
			{
				list($aid, $v) = $conf['extra'][$c['extraIds'][$i]];
				self::addAttr($out, array($aid => $v));
			}
		}
		if (!empty($c['skill']) && isset($conf['skills'][$c['skill']]))
		{
			self::addAttr($out, $conf['skills'][$c['skill']]);
		}
		return $out;
	}

	/**
	 * Thuộc tính tinh linh cho tướng $hid (id thuộc tính như MapSciHero): bộ sưu tập (mọi tướng) + tinh linh
	 * tướng đang mang. Gọi từ OtherHeroObj::getInfo_, nên có hiệu lực cả trong trận lẫn lực chiến.
	 */
	public static function getHeroAttr($uid, $hid)
	{
		if (!EnSwitch::isOpen(SwitchDef::ELVES_SYSTEM, $uid))
		{
			return array();
		}
		$row = self::getRow($uid, false);
		if ($row === false)
		{
			return array();
		}
		$out = array();
		foreach ($row['va_elvesinfo']['collection'] as $tid => $_)
		{
			$c = self::elveConf($tid);
			if ($c !== false)
			{
				self::addAttr($out, $c['collect']);
			}
		}
		foreach ($row['va_elvesinfo']['elvesInfo'] as $e)
		{
			if ($e['owner'] == $hid && empty($e['cave_status']))
			{
				self::addAttr($out, self::elveAttr($e));
				break;
			}
		}
		return $out;
	}

	/* ---------------- kinh nghiệm ---------------- */

	/** Cộng kinh nghiệm; cấp tinh linh không vượt cấp nhân vật chính (phần dư bỏ, giống client). */
	private static function addExp(&$e, $exp, $roleLevel)
	{
		$c = self::elveConf($e['elveTid']);
		$conf = self::conf();
		$table = $conf['exp'][$c['expId']];
		$e['exp'] = intval($e['exp']) + intval($exp);
		while (true)
		{
			if ($e['level'] >= $roleLevel)
			{
				$e['level'] = max(intval($e['level']), 1);
				$e['exp'] = 0;
				break;
			}
			$next = $e['level'] + 1;
			if (!isset($table[$next]) || $e['exp'] < $table[$next])
			{
				break;
			}
			$e['exp'] -= $table[$next];
			$e['level'] = $next;
		}
	}

	/** Tổng kinh nghiệm đã có (để truyền). */
	private static function totalExp($e)
	{
		$c = self::elveConf($e['elveTid']);
		$conf = self::conf();
		$table = $conf['exp'][$c['expId']];
		$sum = intval($e['exp']);
		for ($l = 2; $l <= $e['level']; $l++)
		{
			$sum += isset($table[$l]) ? $table[$l] : 0;
		}
		return $sum;
	}

	private static function checkCanGrow($uid, $e)
	{
		if ($e['level'] >= EnUser::getUserObj($uid)->getLevel())
		{
			Logger::warning('elvessystem: elve level %d >= role level', $e['level']);
			throw new Exception('fake');
		}
	}

	/** Bồi dưỡng thường (duyệt lịch) hoặc bằng vàng, $times lần. */
	public static function feed($uid, $elveid, $type, $times)
	{
		$row = self::getRow($uid);
		$elve = &self::getElve($row, $elveid);
		self::checkCanGrow($uid, $elve);
		$c = self::elveConf($elve['elveTid']);
		list($normalMax, $goldMax) = self::feedLimit($uid);
		$max = ($type == 'gold') ? $goldMax : $normalMax;
		$used = self::usedFeed($row, $type);
		$times = min(max(1, $times), $max - $used);
		if ($times <= 0)
		{
			Logger::warning('elvessystem.feed: no %s times left', $type);
			return false;
		}
		$user = EnUser::getUserObj($uid);
		if ($type == 'gold')
		{
			$cost = $c['goldCost'] * $times;
			if (!$user->subGold($cost))
			{
				return false;
			}
			$addExp = $c['goldExp'] * $times;
		}
		else
		{
			$cost = $c['normalCost'] * $times;
			if ($user->getExperience() < $cost || !$user->subExperience($cost))
			{
				return false;
			}
			$addExp = $c['normalExp'] * $times;
		}
		self::addExp($elve, $addExp, $user->getLevel());
		unset($elve);
		$row[$type . '_feed_times'] = $used + $times;
		$row[$type . '_feed_date'] = Util::getTime();
		$user->update();
		if ($type == 'gold')
		{
			Statistics::gold(StatisticsDef::ST_FUNCKEY_ELVES, $cost, Util::getTime());
		}
		self::save($row);
		Logger::info('elvessystem.feed uid:%d elve:%d %s x%d exp+%d', $uid, $elveid, $type, $times, $addExp);
		return self::toClient($row);
	}

	public static function useItemToAddExp($uid, $elveid, $itemTid, $num)
	{
		$row = self::getRow($uid);
		$elve = &self::getElve($row, $elveid);
		self::checkCanGrow($uid, $elve);
		$c = self::elveConf($elve['elveTid']);
		if (!isset($c['itemGrow'][$itemTid]))
		{
			Logger::warning('elvessystem.useItemToAddExp: bad item %d', $itemTid);
			throw new Exception('fake');
		}
		list($per, $perExp) = $c['itemGrow'][$itemTid];
		$k = intval(max(1, $num) / $per);
		$bag = BagManager::getInstance()->getBag();
		$k = min($k, intval($bag->getItemNumByTemplateID($itemTid) / $per));
		if ($k <= 0 || !$bag->deleteItemsByTemplateID(array($itemTid => $k * $per)))
		{
			Logger::warning('elvessystem.useItemToAddExp: not enough item %d', $itemTid);
			return false;
		}
		self::addExp($elve, $perExp * $k, EnUser::getUserObj($uid)->getLevel());
		unset($elve);
		$bagInfo = $bag->update();
		self::save($row);
		Logger::info('elvessystem.useItemToAddExp uid:%d elve:%d item:%d x%d', $uid, $elveid, $itemTid, $k * $per);
		return array('bagInfo' => $bagInfo, 'userElvesInfo' => self::toClient($row));
	}

	public static function heritageExp($uid, $src, $des, $cost)
	{
		if ($src == $des)
		{
			throw new Exception('fake');
		}
		$row = self::getRow($uid);
		$from = &self::getElve($row, $src);
		$to = &self::getElve($row, $des);
		$exp = self::totalExp($from);
		if ($exp <= 0)
		{
			return false;
		}
		$conf = self::conf();
		$user = EnUser::getUserObj($uid);
		$bag = BagManager::getInstance()->getBag();
		if ($cost == self::COST_ITEM)
		{
			if (!$bag->deleteItemsByTemplateID($conf['store']['heritageItem']))
			{
				Logger::warning('elvessystem.heritageExp: no heritage item');
				return false;
			}
		}
		else
		{
			if (!$user->subGold($conf['store']['heritageGold']))
			{
				return false;
			}
			Statistics::gold(StatisticsDef::ST_FUNCKEY_ELVES, $conf['store']['heritageGold'], Util::getTime());
		}
		$from['level'] = 1;
		$from['exp'] = 0;
		$from['transfer_times'] = intval($from['transfer_times']) + 1;
		$to['be_transfer_times'] = intval($to['be_transfer_times']) + 1;
		self::addExp($to, $exp, $user->getLevel());
		unset($from, $to);
		$user->update();
		$bagInfo = $bag->update();
		self::save($row);
		Logger::info('elvessystem.heritageExp uid:%d %d -> %d exp:%d', $uid, $src, $des, $exp);
		return array('bagInfo' => $bagInfo, 'userElvesInfo' => self::toClient($row));
	}

	/* ---------------- ô, rừng, hang ---------------- */

	public static function openSlot($uid, $place)
	{
		$conf = self::conf();
		$row = self::getRow($uid);
		$field = $place . '_slots';
		$prices = ($place == 'forest') ? $conf['store']['forestGold'] : $conf['store']['caveGold'];
		$max = ($place == 'forest') ? $conf['store']['forestMax'] : count($prices);
		$cur = intval($row[$field]);
		if ($cur >= $max)
		{
			Logger::warning('elvessystem.openSlot: %s full %d', $place, $cur);
			return false;
		}
		$price = isset($prices[$cur]) ? $prices[$cur] : end($prices);
		$user = EnUser::getUserObj($uid);
		if ($price > 0)
		{
			if (!$user->subGold($price))
			{
				return false;
			}
			$user->update();
			Statistics::gold(StatisticsDef::ST_FUNCKEY_ELVES, $price, Util::getTime());
		}
		$row[$field] = $cur + 1;
		self::save($row);
		Logger::info('elvessystem.openSlot uid:%d %s -> %d gold:%d', $uid, $place, $cur + 1, $price);
		return self::toClient($row);
	}

	/** Chuyển tinh linh vào hang ($toCave) hoặc ra rừng. Vào hang thì tháo khỏi tướng và dừng tìm kiếm. */
	public static function move($uid, $elveid, $toCave)
	{
		$row = self::getRow($uid);
		$elve = &self::getElve($row, $elveid);
		if (!empty($elve['cave_status']) == $toCave)
		{
			return self::toClient($row);
		}
		$limit = intval($toCave ? $row['cave_slots'] : $row['forest_slots']);
		if (self::countPlace($row, $toCave) >= $limit)
		{
			Logger::warning('elvessystem.move: %s full', $toCave ? 'cave' : 'forest');
			return false;
		}
		if ($toCave)
		{
			$elve['cave_status'] = 1;
			$elve['owner'] = 0;
			$elve['starttime'] = 0;
			$elve['rewardtime'] = 0;
			$elve['rewardItem'] = array();
		}
		else
		{
			$elve['cave_status'] = 0;
			self::startHunt($elve, Util::getTime());
		}
		unset($elve);
		self::save($row);
		return self::toClient($row);
	}

	/** Thả tinh linh: mất tinh linh, nhận release_Value (Ma phấn tinh linh). */
	public static function release($uid, $elveid)
	{
		$row = self::getRow($uid);
		$elve = self::getElve($row, $elveid);
		$c = self::elveConf($elve['elveTid']);
		$bag = BagManager::getInstance()->getBag();
		if (!empty($c['release']) && !$bag->addItemsByTemplateID($c['release']))
		{
			Logger::warning('elvessystem.release: bag full');
			return false;
		}
		unset($row['va_elvesinfo']['elvesInfo'][$elveid]);
		$bagInfo = $bag->update();
		self::save($row);
		Logger::info('elvessystem.release uid:%d elve:%d tid:%d', $uid, $elveid, $elve['elveTid']);
		return array('baginfo' => $bagInfo);
	}

	/** Dùng trứng tinh linh (Bag::useItem). Trả va_elvesinfo cho client, hoặc false nếu rừng đầy. */
	public static function addElveByItem($uid, $tid)
	{
		if (!EnSwitch::isOpen(SwitchDef::ELVES_SYSTEM, $uid) || self::elveConf($tid) === false)
		{
			Logger::warning('elvessystem.addElveByItem: switch closed or bad tid %d', $tid);
			return false;
		}
		$row = self::getRow($uid);
		if (self::countPlace($row, false) >= intval($row['forest_slots']))
		{
			Logger::warning('elvessystem.addElveByItem: forest full');
			return false;
		}
		$id = self::addElveToRow($row, $tid);
		self::save($row);
		Logger::info('elvessystem.addElveByItem uid:%d tid:%d id:%d', $uid, $tid, $id);
		$info = self::toClient($row);
		return array('va_elvesinfo' => $info['va_elvesinfo']);
	}

	/* ---------------- tìm kiếm trong rừng ---------------- */

	/** Bắt đầu một lượt: chờ reset_time rồi tìm kiếm searching_interval giây; thưởng tung trước. */
	private static function startHunt(&$e, $start)
	{
		$c = self::elveConf($e['elveTid']);
		$e['starttime'] = $start;
		$e['rewardtime'] = $start + $c['resetTime'] + $c['interval'];
		$e['rewardItem'] = self::rollReward($c);
	}

	private static function weighted($arr)
	{
		$sum = array_sum($arr);
		if ($sum <= 0)
		{
			return key($arr);
		}
		$r = mt_rand(1, $sum);
		foreach ($arr as $k => $w)
		{
			$r -= $w;
			if ($r <= 0)
			{
				return $k;
			}
		}
		return key($arr);
	}

	private static function rollReward($c)
	{
		$conf = self::conf();
		$pool = array();
		foreach ($c['rewardIds'] as $rid)
		{
			if (!isset($conf['rewards'][$rid]))
			{
				continue;
			}
			// chỉ giữ vật phẩm server có
			$ok = true;
			foreach ($conf['rewards'][$rid]['item'] as $tid => $n)
			{
				if (!isset(btstore_get()->ITEMS[$tid]))
				{
					$ok = false;
				}
			}
			if ($ok)
			{
				$pool[$rid] = $conf['rewards'][$rid]['weight'];
			}
		}
		$items = array();
		if (empty($pool))
		{
			return $items;
		}
		$n = empty($c['rewardNum']) ? 1 : self::weighted($c['rewardNum']);
		for ($i = 0; $i < $n; $i++)
		{
			$rid = self::weighted($pool);
			foreach ($conf['rewards'][$rid]['item'] as $tid => $num)
			{
				$items[$tid] = (isset($items[$tid]) ? $items[$tid] : 0) + $num;
			}
		}
		return $items;
	}

	/** Nhận thưởng của mọi tinh linh trong rừng đã tới rewardtime, rồi bắt đầu lượt mới (đang tìm kiếm luôn). */
	public static function sendReward($uid)
	{
		$row = self::getRow($uid);
		$now = Util::getTime();
		$bag = BagManager::getInstance()->getBag();
		$got = 0;
		foreach ($row['va_elvesinfo']['elvesInfo'] as $id => $e)
		{
			if (!empty($e['cave_status']) || intval($e['rewardtime']) > $now || !self::elveConf($e['elveTid']))
			{
				continue;
			}
			if (!empty($e['rewardItem']) && !$bag->addItemsByTemplateID($e['rewardItem']))
			{
				Logger::warning('elvessystem.sendReward: bag full');
				break;
			}
			$c = self::elveConf($e['elveTid']);
			self::startHunt($e, $now - $c['resetTime']);
			$row['va_elvesinfo']['elvesInfo'][$id] = $e;
			$got++;
		}
		if ($got == 0)
		{
			return false;
		}
		$bagInfo = $bag->update();
		self::save($row);
		Logger::info('elvessystem.sendReward uid:%d elves:%d', $uid, $got);
		return array('baginfo' => $bagInfo, 'userElvesInfo' => self::toClient($row));
	}
}
