<?php
/**
 * Huyết chiến đến cùng (血战到底): logic viết lại cho bản offline.
 *
 * Bản server gốc chỉ còn stub: blood.create tạo đội ở lcserver, nhưng khi đội bấm "Bắt đầu" lcserver gọi
 * copy.groupAttack($teamList, 500001) và PHP lỗi (500001 không phải đội quân GROUP_ARMY), nên không có gì xảy ra.
 * Copy::groupAttack nay chuyển 500001 sang BloodLogic::onTeamStart().
 *
 * Luồng (theo mã client BloodyBattlePrepareModule.swf và BloodWar.swf):
 *   tổ đội (lcserver) -> sc.blood.start -> chọn Đ.đội (ready/cancelReady/formation/changeFormation/change)
 *   -> blood.enter -> sc.blood.enter -> cảnh BLOODY_WAR -> blood.getEnterInfo
 *   -> blood.start(cửa, độ khó) -> sc.blood.doStart -> (thuộc tính: enhanceAttr) -> ... -> endBlood/receiveScore
 *
 * Trạng thái đội lưu ở memcache (McClient) theo uid đội trưởng; thành tích và kho sao ở bảng t_blood.
 * Cấu hình sinh từ blood*.xml của client: BloodConfData.php (docs/blood-battle/gen_blood_conf.py).
 */
class BloodLogic
{
	const MC_TEAM = 'blood.team.';
	const MC_USER = 'blood.user.';
	const MC_EXPIRE = 86400;
	/** TaskOperateType 51 (血战到底, bị comment trong Task.def.php) */
	const TASK_OP_BLOOD = 51;
	/** làm mới tuần: 4:00 thứ 7 */
	const WEEK_BASE = 1356732000; // 2012-12-29 04:00 +08:00, thứ 7
	const RANK_PAGE = 3;

	private static $conf = null;

	public static function conf()
	{
		if (self::$conf === null)
		{
			self::$conf = require dirname(__FILE__) . '/BloodConfData.php';
		}
		return self::$conf;
	}

	public static function isBloodTeamId($id)
	{
		$conf = self::conf();
		return intval($id) == $conf['teamId'];
	}

	/* ------------------------------------------------------------------ t_blood */

	private static function weekIndex($t)
	{
		return intval(floor(($t - self::WEEK_BASE) / (7 * 86400)));
	}

	/** Lấy (và tạo/làm mới tuần) bản ghi t_blood của $uid. */
	public static function getUserInfo($uid)
	{
		$conf = self::conf();
		$now = Util::getTime();
		$info = BloodDao::get($uid);
		if ($info === false)
		{
			$info = array('uid' => $uid, 'max_lv' => 0, 'max_star' => 0, 'max_time' => 0, 'cur_star' => 0,
					'receive_count' => $conf['receiveTimes'], 'buy_receive_count' => 0, 'refresh_time' => $now,
					'va_blood' => array('hids_single' => array(), 'hids_mutil' => array()));
			BloodDao::insert($info);
			return $info;
		}
		$weeks = self::weekIndex($now) - self::weekIndex($info['refresh_time']);
		if ($weeks > 0)
		{
			$info['receive_count'] = min($conf['maxReceive'], $info['receive_count'] + $weeks * $conf['receiveTimes']);
			$info['buy_receive_count'] = 0;
			$info['refresh_time'] = $now;
			BloodDao::update($uid, array('receive_count' => $info['receive_count'], 'buy_receive_count' => 0,
					'refresh_time' => $now));
		}
		if (!is_array($info['va_blood']))
		{
			$info['va_blood'] = array();
		}
		$info['va_blood'] += array('hids_single' => array(), 'hids_mutil' => array());
		return $info;
	}

	public static function getInfo($uid)
	{
		$conf = self::conf();
		$info = self::getUserInfo($uid);
		return array(
			'max_lv' => intval($info['max_lv']),
			'max_star' => intval($info['max_star']),
			'cur_star' => intval($info['cur_star']),
			'receive_count' => intval($info['receive_count']),
			'already_buy_count' => intval($info['buy_receive_count']),
			'hids_mutil' => array_values($info['va_blood']['hids_mutil']),
			'hids_single' => array_values($info['va_blood']['hids_single']),
		);
	}

	/** Nhận nhanh: dùng 1 lần lĩnh để nhận số sao bằng thành tích cao nhất. */
	public static function autoReceiveScore($uid)
	{
		$info = self::getUserInfo($uid);
		if ($info['receive_count'] <= 0 || $info['max_star'] <= 0)
		{
			return array('receive_count' => intval($info['receive_count']), 'cur_star' => intval($info['cur_star']));
		}
		$info['receive_count']--;
		$info['cur_star'] += $info['max_star'];
		BloodDao::update($uid, array('receive_count' => $info['receive_count'], 'cur_star' => $info['cur_star']));
		Logger::info('blood autoReceiveScore uid:%d star:%d', $uid, $info['max_star']);
		return array('receive_count' => intval($info['receive_count']), 'cur_star' => intval($info['cur_star']));
	}

	public static function buyReceiveCount($uid, $num)
	{
		$conf = self::conf();
		$num = max(1, intval($num));
		$info = self::getUserInfo($uid);
		if ($info['buy_receive_count'] + $num > $conf['buyReceiveTimes'] || empty($conf['buyReceivePrices']))
		{
			throw new Exception('fake');
		}
		$cost = 0;
		for ($i = 0; $i < $num; $i++)
		{
			$idx = min($info['buy_receive_count'] + $i, count($conf['buyReceivePrices']) - 1);
			$cost += $conf['buyReceivePrices'][$idx];
		}
		$user = EnUser::getUserObj($uid);
		if (!$user->subGold($cost))
		{
			throw new Exception('fake');
		}
		$user->update();
		$info['buy_receive_count'] += $num;
		$info['receive_count'] += $num;
		BloodDao::update($uid, array('buy_receive_count' => $info['buy_receive_count'],
				'receive_count' => $info['receive_count']));
		return array('receive_count' => intval($info['receive_count']), 'cost_gold' => $cost);
	}

	/* ------------------------------------------------------------------ memcache: đội */

	public static function getTeam($leader)
	{
		$team = McClient::get(self::MC_TEAM . intval($leader));
		return empty($team) ? null : $team;
	}

	public static function saveTeam($team)
	{
		McClient::set(self::MC_TEAM . $team['leader'], $team, self::MC_EXPIRE);
	}

	public static function getTeamByUid($uid)
	{
		$leader = McClient::get(self::MC_USER . intval($uid));
		if (empty($leader))
		{
			return null;
		}
		$team = self::getTeam($leader);
		if ($team === null || !in_array(intval($uid), $team['members']))
		{
			return null;
		}
		return $team;
	}

	private static function getMyTeam()
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getTeamByUid($uid);
		if ($team === null)
		{
			Logger::warning('blood: uid:%d not in team', $uid);
			throw new Exception('fake');
		}
		return $team;
	}

	private static function broadcast($team, $method, $arg)
	{
		RPCContext::getInstance()->sendMsg($team['members'], $method, $arg);
	}

	private static function dismiss($team)
	{
		McClient::del(self::MC_TEAM . $team['leader']);
		foreach ($team['members'] as $uid)
		{
			$leader = McClient::get(self::MC_USER . $uid);
			if (intval($leader) == $team['leader'])
			{
				McClient::del(self::MC_USER . $uid);
			}
		}
	}

	/**
	 * lcserver gọi copy.groupAttack($teamList, 500001) khi đội bấm bắt đầu.
	 * Tạo trạng thái đội rồi đẩy sc.blood.start cho mọi thành viên để mở cửa sổ chọn Đ.đội.
	 */
	public static function onTeamStart($teamList)
	{
		$conf = self::conf();
		$members = array();
		foreach ($teamList as $uid)
		{
			$members[] = intval($uid);
		}
		$members = array_values(array_unique($members));
		if (empty($members) || !in_array(count($members), $conf['teamNum']))
		{
			Logger::warning('blood: bad team size %s', $members);
			throw new Exception('fake');
		}
		$users = array();
		$unames = array();
		foreach ($members as $uid)
		{
			$user = EnUser::getUserObj($uid);
			$unames[$uid] = $user->getUname();
			$users[] = array('uid' => $uid, 'uname' => $unames[$uid]);
			// đội cũ của thành viên (nếu còn) bị huỷ
			$old = self::getTeamByUid($uid);
			if ($old !== null && $old['leader'] != $members[0])
			{
				self::dismiss($old);
			}
		}
		$team = array(
			'leader' => $members[0],
			'members' => $members,
			'unames' => $unames,
			'ready' => array(),
			'formation' => array(0, 0, 0, 0, 0, 0, 0, 0, 0),
			'inFormation' => false,
			'entered' => false,
			'war' => null,
			'time' => Util::getTime(),
		);
		self::saveTeam($team);
		foreach ($members as $uid)
		{
			McClient::set(self::MC_USER . $uid, $team['leader'], self::MC_EXPIRE);
		}
		Logger::info('blood team start leader:%d members:%s', $team['leader'], $members);
		RPCContext::getInstance()->sendMsg($members, 'sc.blood.start',
				array('teamid' => $team['leader'], 'users' => $users));
		return 'ok';
	}

	/* ------------------------------------------------------------------ chọn Đ.đội */

	private static function maxHeroPerUser($team)
	{
		return count($team['members']) == 1 ? 5 : 2;
	}

	public static function ready($hids)
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getMyTeam();
		$arr = array();
		foreach ((array) $hids as $hid)
		{
			$hid = intval($hid);
			if ($hid > 0 && !in_array($hid, $arr))
			{
				$arr[] = $hid;
			}
		}
		if (count($arr) < 1 || count($arr) > self::maxHeroPerUser($team))
		{
			Logger::warning('blood ready: bad hero num %s', $arr);
			throw new Exception('fake');
		}
		// Đ.đội trùng với thành viên khác
		foreach ($team['ready'] as $other => $otherHids)
		{
			if ($other != $uid && count(array_intersect($otherHids, $arr)) > 0)
			{
				return 'repeat';
			}
		}
		// lấy dữ liệu tướng đúng định dạng client (HeroDetailData)
		$hero = new Hero();
		$all = $hero->getRecruitHeroes($uid);
		$byHid = array();
		foreach ($all as $h)
		{
			$byHid[intval($h['hid'])] = $h;
		}
		$heros = array();
		foreach ($arr as $hid)
		{
			if (!isset($byHid[$hid]))
			{
				Logger::warning('blood ready: hero %d not recruited by %d', $hid, $uid);
				throw new Exception('fake');
			}
			$heros[] = $byHid[$hid];
		}
		$team['ready'][$uid] = $arr;
		// đổi Đ.đội thì đội hình cũ không còn đúng
		$team['inFormation'] = false;
		self::saveTeam($team);

		$info = self::getUserInfo($uid);
		$va = $info['va_blood'];
		$va[count($team['members']) == 1 ? 'hids_single' : 'hids_mutil'] = $arr;
		BloodDao::update($uid, array('va_blood' => $va));

		self::broadcast($team, 'sc.blood.ready', array('uid' => $uid, 'uname' => $team['unames'][$uid], 'heros' => $heros));
		return 'ok';
	}

	public static function cancelReady()
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getMyTeam();
		if ($team['inFormation'])
		{
			return 'formation';
		}
		unset($team['ready'][$uid]);
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.cancelReady', array($uid));
		return 'ok';
	}

	private static function readyHids($team)
	{
		$all = array();
		foreach ($team['members'] as $uid)
		{
			if (!isset($team['ready'][$uid]))
			{
				return false;
			}
			$all = array_merge($all, $team['ready'][$uid]);
		}
		return $all;
	}

	private static function checkFormationArr($team, $arr)
	{
		$all = self::readyHids($team);
		if ($all === false)
		{
			return false;
		}
		$f = array();
		for ($i = 0; $i < 9; $i++)
		{
			$f[$i] = isset($arr[$i]) ? intval($arr[$i]) : 0;
		}
		$used = array_values(array_filter($f));
		sort($used);
		sort($all);
		if ($used != $all)
		{
			Logger::warning('blood formation mismatch %s vs %s', $f, $all);
			throw new Exception('fake');
		}
		return $f;
	}

	private static function checkLeader($team)
	{
		if (RPCContext::getInstance()->getUid() != $team['leader'])
		{
			Logger::warning('blood: not leader');
			throw new Exception('fake');
		}
	}

	public static function formation($arr)
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$f = self::checkFormationArr($team, $arr);
		if ($f === false)
		{
			return 'notready';
		}
		$team['formation'] = $f;
		$team['inFormation'] = true;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.changeFormation', $f);
		return 'ok';
	}

	public static function changeFormation($arr)
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$f = self::checkFormationArr($team, $arr);
		if ($f === false)
		{
			return 'notready';
		}
		$team['formation'] = $f;
		$team['inFormation'] = true;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.changeFormation', $f);
		return 'ok';
	}

	/** Đội trưởng mở lại bước chọn Đ.đội. */
	public static function change()
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$team['inFormation'] = false;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.change', array());
		return 'ok';
	}

	public static function enter()
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		if (!$team['inFormation'] || self::readyHids($team) === false)
		{
			return 'notready';
		}
		if (empty($team['war']))
		{
			$team['war'] = self::newWar($team);
		}
		$team['entered'] = true;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.enter', array());
		return 'ok';
	}

	/** Rời đội (đóng cửa sổ chọn Đ.đội hoặc thoát cảnh Huyết chiến): giải tán đội. */
	public static function leave()
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getTeamByUid($uid);
		if ($team === null)
		{
			return 'ok';
		}
		$uname = isset($team['unames'][$uid]) ? $team['unames'][$uid] : '';
		self::dismiss($team);
		$others = array_values(array_diff($team['members'], array($uid)));
		if (!empty($others))
		{
			RPCContext::getInstance()->sendMsg($others, 'sc.blood.leave', array($uname));
		}
		Logger::info('blood leave uid:%d leader:%d', $uid, $team['leader']);
		return 'ok';
	}

	/* ------------------------------------------------------------------ chiến trường */

	private static function pickArmies($lv)
	{
		$conf = self::conf();
		$p = $conf['points'][$lv];
		$ret = array();
		foreach ($p['army'] as $hard => $list)
		{
			$ret[$hard] = intval($list[array_rand($list)]);
		}
		return $ret;
	}

	/** Chọn 3 lựa chọn thuộc tính (mỗi bậc 1 cái, theo weight) cho cửa $lv. */
	private static function pickAttr($lv)
	{
		$conf = self::conf();
		$groups = $conf['points'][$lv]['properties'];
		$ret = array();
		foreach ($groups as $group)
		{
			$sum = 0;
			foreach ($group as $id)
			{
				$sum += $conf['properties'][$id]['weight'];
			}
			$r = rand(1, max(1, $sum));
			$pick = $group[0];
			foreach ($group as $id)
			{
				$r -= $conf['properties'][$id]['weight'];
				if ($r <= 0)
				{
					$pick = $id;
					break;
				}
			}
			$ret[] = array($pick, $conf['properties'][$pick]['needStars']);
		}
		return $ret;
	}

	/** Lựa chọn chỉ có ý nghĩa khi đủ 3 mục và mua được ít nhất 1 (cửa sổ client không đóng được). */
	private static function attrUsable($attr, $remain)
	{
		if (count($attr) != 3)
		{
			return false;
		}
		foreach ($attr as $a)
		{
			if ($a[1] <= $remain)
			{
				return true;
			}
		}
		return false;
	}

	private static function newWar($team)
	{
		$conf = self::conf();
		$leaderInfo = self::getUserInfo($team['leader']);
		$startLv = 1;
		$maxLv = intval($leaderInfo['max_lv']);
		if ($maxLv > 0 && isset($conf['points'][$maxLv]) && $conf['points'][$maxLv]['fastId'] > 1)
		{
			$startLv = min($conf['points'][$maxLv]['fastId'], $conf['lastLevel']);
		}
		// nhảy cửa: các cửa bỏ qua tính như qua ở độ khó trung bình
		$star = 0;
		$attr = array();
		for ($lv = 1; $lv < $startLv; $lv++)
		{
			$star += $conf['levelStars'][2] + $conf['points'][$lv]['addStars'];
			if (!empty($conf['points'][$lv]['properties']))
			{
				$attr = self::pickAttr($lv);
			}
		}
		if (!self::attrUsable($attr, $star))
		{
			$attr = array();
		}
		return array(
			'start_lv' => $startLv,
			'cur_lv' => $startLv,
			'star' => $star,
			'remain' => $star,
			'fail_left' => $conf['failTimes'],
			'fail_bought' => 0,
			'allattr' => array(0, 0, 0, 0),
			'armyids' => self::pickArmies($startLv),
			'attr' => $attr,
			'cont' => !empty($attr),
			'finished' => false,
			'ended' => false,
			'tasked' => array(),
		);
	}

	public static function getEnterInfo($teamId)
	{
		$conf = self::conf();
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getTeamByUid($uid);
		if ($team === null || empty($team['war']))
		{
			// client hiện "Mạng bất thường, đã thoát khỏi Huyết chiến" rồi đóng cảnh
			Logger::warning('blood getEnterInfo: no war for uid:%d team:%d', $uid, $teamId);
			RPCContext::getInstance()->sendMsg(array($uid), 'sc.blood.exception', array());
			return array('cur_lv' => 1, 'cur_star' => 0, 'remainstar' => 0, 'max_lv' => 0, 'max_star' => 0,
					'remain_fail_count' => 0, 'receive_count' => 0, 'buy_count' => 0,
					'armyids' => array(), 'uidlist' => array());
		}
		$war = $team['war'];
		$me = self::getUserInfo($uid);
		$uidlist = array();
		foreach ($team['members'] as $m)
		{
			$user = EnUser::getUserObj($m);
			$uidlist[$m] = array('uname' => $user->getUname(), 'utid' => $user->getUtid(), 'level' => $user->getLevel());
		}
		$ret = array(
			'cur_lv' => $war['cur_lv'],
			'cur_star' => $war['star'],
			'remainstar' => $war['remain'],
			'max_lv' => intval($me['max_lv']),
			'max_star' => intval($me['max_star']),
			'remain_fail_count' => $war['fail_left'],
			'receive_count' => intval($me['receive_count']),
			'buy_count' => max(0, $conf['buyReceiveTimes'] - $me['buy_receive_count']),
			'armyids' => $war['armyids'],
			'uidlist' => $uidlist,
		);
		if ($war['cont'] && !empty($war['attr']))
		{
			$ret['attr'] = $war['attr'];
		}
		return $ret;
	}

	public static function serverRank($page)
	{
		$uid = RPCContext::getInstance()->getUid();
		$page = max(0, intval($page));
		// trang 0: 1 quán quân + 3 người; các trang sau: 3 người (client tự bỏ người đầu ở trang 1)
		$offset = $page == 0 ? 0 : 1 + $page * self::RANK_PAGE;
		$limit = $page == 0 ? 1 + self::RANK_PAGE : self::RANK_PAGE;
		$rows = BloodDao::getRank($offset, $limit);
		$users = array();
		foreach ($rows as $row)
		{
			$user = EnUser::getUserObj($row['uid']);
			$users[] = array('uid' => intval($row['uid']), 'uname' => $user->getUname(), 'utid' => $user->getUtid(),
					'level' => $user->getLevel(), 'max_lv' => intval($row['max_lv']), 'max_star' => intval($row['max_star']));
		}
		$me = self::getUserInfo($uid);
		$selfrank = $me['max_lv'] > 0 ? BloodDao::countAbove($me) + 1 : 0;
		return array('users' => $users, 'count' => BloodDao::getRankCount(), 'selfrank' => $selfrank);
	}

	private static function applyAttr(&$heroArr, $allattr)
	{
		foreach ($heroArr as &$h)
		{
			if ($allattr[0] > 0)
			{
				foreach (array('physicalAttackAddition', 'killAttackAddition', 'magicAttackAddition') as $k)
				{
					$h[$k] = (isset($h[$k]) ? $h[$k] : 0) + $allattr[0];
				}
			}
			if ($allattr[1] > 0)
			{
				foreach (array('physicalDefendAddition', 'killDefendAddition', 'magicDefendAddition') as $k)
				{
					$h[$k] = (isset($h[$k]) ? $h[$k] : 0) + $allattr[1];
				}
			}
			if ($allattr[2] > 0)
			{
				$h['maxHp'] = intval($h['maxHp'] * (10000 + $allattr[2]) / 10000);
				$h['currHp'] = $h['maxHp'];
			}
			if ($allattr[3] > 0)
			{
				$h['currRage'] = (isset($h['currRage']) ? intval($h['currRage']) : 0) + $allattr[3];
			}
		}
		unset($h);
	}

	/**
	 * Toàn bộ 1771 quái Huyết chiến (CREATURES 1201011…2211324) có hp = 0 và hpIcs = 0: bản gốc truyền máu lúc
	 * chạy (Creature extAttr) nhưng phần đó không còn. Battle server từ chối hp 0 ("originHp is zero").
	 * Máu = max(1000, công cao nhất × 25) × hệ số độ khó (tỉ lệ máu/công của quái thường cùng tầm cấp).
	 * Công/thủ của quái vẫn lấy từ CREATURES (tăng dần theo cửa: cấp 70 ở cửa 1 tới cấp 170 ở cửa 110).
	 */
	private static $HARD_HP = array(1 => 1.0, 2 => 1.3, 3 => 1.6);
	const MONSTER_HP_PER_ATK = 25;

	private static function fillMonsterHp(&$enemyArr, $hardlv)
	{
		$mul = isset(self::$HARD_HP[$hardlv]) ? self::$HARD_HP[$hardlv] : 1.0;
		foreach ($enemyArr as &$e)
		{
			if (intval($e['maxHp']) > 0)
			{
				continue;
			}
			$atk = max(intval($e['physicalAttackBase']), intval($e['killAttackBase']), intval($e['magicAttackBase']));
			$e['maxHp'] = intval(max(1000, $atk * self::MONSTER_HP_PER_ATK) * $mul);
			$e['currHp'] = $e['maxHp'];
		}
		unset($e);
	}

	/** Đánh một trận: đội hình ghép từ Đ.đội của các thành viên với đội quân $armyId. */
	private static function fight($team, $armyId, $hardlv)
	{
		$conf = self::conf();
		$owner = array();
		foreach ($team['ready'] as $uid => $hids)
		{
			foreach ($hids as $hid)
			{
				$owner[$hid] = $uid;
			}
		}
		$byUser = array();
		foreach ($team['formation'] as $pos => $hid)
		{
			if ($hid > 0)
			{
				$byUser[$owner[$hid]][$pos] = $hid;
			}
		}
		$creatures = array();
		foreach ($byUser as $uid => $posHid)
		{
			$user = EnUser::getUserObj($uid);
			$user->prepareItem(array_values($posHid));
			foreach ($posHid as $pos => $hid)
			{
				$creatures[$pos] = $user->getHeroObj($hid);
			}
		}
		$heroArr = EnFormation::changeForObjToInfo($creatures, true);
		self::applyAttr($heroArr, $team['war']['allattr']);

		$army = btstore_get()->ARMY[$armyId];
		$teamId = intval($army['monster_list_id']);
		$enemyArr = EnFormation::changeForObjToInfo(EnFormation::getBossFormationInfo($teamId));
		self::fillMonsterHp($enemyArr, $hardlv);

		$leader = EnUser::getUserObj($team['leader']);
		$bt = new Battle();
		$ret = $bt->doHero(array('name' => $leader->getUname(),
					'level' => $leader->getLevel(),
					'isPlayer' => true,
					'flag' => 0,
					'formation' => $leader->getCurFormation(),
					'uid' => $team['leader'],
					'arrHero' => $heroArr),
				array('name' => $army['name'],
					'level' => $army['lv'],
					'isPlayer' => false,
					'flag' => 0,
					'formation' => btstore_get()->TEAM[$teamId]['fid'],
					'uid' => $armyId,
					'arrHero' => $enemyArr),
				0,
				null,
				null,
				array('bgid' => intval($army['background_id']),
					'musicId' => $army['music_path'],
					'type' => BattleType::COPY));
		return $ret['server'];
	}

	public static function start($level, $hardlv)
	{
		$conf = self::conf();
		$team = self::getMyTeam();
		self::checkLeader($team);
		$war = $team['war'];
		$hardlv = intval($hardlv);
		if (empty($war) || $war['ended'] || $war['finished'] || $war['fail_left'] <= 0 || !isset($war['armyids'][$hardlv]))
		{
			Logger::warning('blood start: bad state lv:%d hard:%d war:%s', $level, $hardlv, $war);
			throw new Exception('fake');
		}
		if (intval($level) != $war['cur_lv'])
		{
			Logger::warning('blood start: client lv:%d server lv:%d', $level, $war['cur_lv']);
		}
		$lv = $war['cur_lv'];
		$armyId = $war['armyids'][$hardlv];
		$srv = self::fight($team, $armyId, $hardlv);
		$appraisal = $srv['appraisal'];
		$win = BattleDef::$APPRAISAL[$appraisal] <= BattleDef::$APPRAISAL['D'];
		$msg = array('success' => $win, 'hardlv' => $hardlv, 'brid' => $srv['brid'], 'income' => 0,
				'belly' => 0, 'experience' => 0, 'prestige' => 0, 'baginfo' => array(), 'appraisal' => $appraisal);
		$war['attr'] = array();
		$war['cont'] = false;
		if ($win)
		{
			$judge = isset($conf['judgeStars'][$appraisal]) ? $conf['judgeStars'][$appraisal] : 1;
			$income = $conf['levelStars'][$hardlv] * $judge + $conf['points'][$lv]['addStars'];
			$war['star'] += $income;
			$war['remain'] += $income;
			$msg['income'] = $income;
			if (!empty($conf['points'][$lv]['properties']))
			{
				$attr = self::pickAttr($lv);
				if (self::attrUsable($attr, $war['remain']))
				{
					$war['attr'] = $attr;
					$msg['attr'] = $attr;
				}
			}
			if ($lv >= $conf['lastLevel'])
			{
				$war['finished'] = true;
			}
			else
			{
				$war['cur_lv'] = $lv + 1;
				$war['armyids'] = self::pickArmies($war['cur_lv']);
			}
			$msg['amyids'] = $war['armyids'];
			// thành tích: mọi thành viên
			foreach ($team['members'] as $m)
			{
				$info = self::getUserInfo($m);
				if ($lv > $info['max_lv'] || ($lv == $info['max_lv'] && $war['star'] > $info['max_star']))
				{
					BloodDao::update($m, array('max_lv' => max($lv, $info['max_lv']),
							'max_star' => max($war['star'], $lv > $info['max_lv'] ? 0 : $info['max_star']),
							'max_time' => Util::getTime()));
				}
			}
		}
		else
		{
			$war['fail_left']--;
		}
		$team['war'] = $war;
		self::saveTeam($team);
		Logger::info('blood start leader:%d lv:%d hard:%d army:%d brid:%d appraisal:%s win:%d star:%d fail_left:%d',
				$team['leader'], $lv, $hardlv, $armyId, $srv['brid'], $appraisal, $win, $war['star'], $war['fail_left']);
		self::broadcast($team, 'sc.blood.doStart', $msg);
		return 'ok';
	}

	/** Đồng bộ hiệu ứng: [1, brid, index] từ đội trưởng được phát lại cho cả đội. */
	public static function notify($arg)
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getMyTeam();
		if (!empty($team['war']) && !in_array($uid, $team['war']['tasked']))
		{
			TaskNotify::operate(self::TASK_OP_BLOOD);
			$team = self::getMyTeam();
			$team['war']['tasked'][] = $uid;
			self::saveTeam($team);
		}
		if ($uid == $team['leader'])
		{
			self::broadcast($team, 'sc.blood.notify', array($arg));
		}
		return 'ok';
	}

	private static function buyOne(&$war, $propId)
	{
		$conf = self::conf();
		$p = $conf['properties'][$propId];
		if ($war['remain'] < $p['needStars'])
		{
			return false;
		}
		$vt = $p['viewType'];
		if ($war['allattr'][$vt] >= $conf['maxProperties'][$vt])
		{
			return false;
		}
		$war['allattr'][$vt] = min($conf['maxProperties'][$vt], $war['allattr'][$vt] + $p['num']);
		$war['remain'] -= $p['needStars'];
		return $p['needStars'];
	}

	public static function enhanceAttr($index)
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$war = $team['war'];
		$index = intval($index);
		if (empty($war) || !isset($war['attr'][$index]))
		{
			Logger::warning('blood enhanceAttr: no attr %d', $index);
			throw new Exception('fake');
		}
		$propId = $war['attr'][$index][0];
		$cost = self::buyOne($war, $propId);
		if ($cost === false)
		{
			throw new Exception('fake');
		}
		if (!$war['cont'])
		{
			$war['attr'] = array();
		}
		$team['war'] = $war;
		self::saveTeam($team);
		$msg = array('cost' => $cost, 'allattr' => $war['allattr'], 'cur_arr' => $propId);
		if ($war['cont'])
		{
			$msg['attr'] = $war['attr'];
		}
		self::broadcast($team, 'sc.blood.enhanceAttr', $msg);
		return 'ok';
	}

	/** Phân phối nhanh (khi bắt đầu từ cửa giữa chừng): mua lần lượt các lựa chọn tới khi hết sao. */
	public static function enhanceAttrAll()
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$war = $team['war'];
		if (empty($war) || empty($war['attr']))
		{
			throw new Exception('fake');
		}
		$cost = 0;
		do
		{
			$bought = false;
			foreach ($war['attr'] as $a)
			{
				$c = self::buyOne($war, $a[0]);
				if ($c !== false)
				{
					$cost += $c;
					$bought = true;
				}
			}
		} while ($bought);
		$war['attr'] = array();
		$war['cont'] = false;
		$team['war'] = $war;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.enhanceAttrAll', array('cost' => $cost, 'allattr' => $war['allattr']));
		return 'ok';
	}

	public static function buyFailCount()
	{
		$conf = self::conf();
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getMyTeam();
		$war = $team['war'];
		if (empty($war) || $war['ended'])
		{
			return array('errcode' => 1);
		}
		if ($war['fail_bought'] >= count($conf['buyFailPrice']))
		{
			return array('errcode' => 2);
		}
		$price = $conf['buyFailPrice'][$war['fail_bought']];
		$user = EnUser::getUserObj($uid);
		if (!$user->subGold($price))
		{
			throw new Exception('fake');
		}
		$user->update();
		$war['fail_bought']++;
		$war['fail_left']++;
		$team['war'] = $war;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.buyFailCount', array());
		return array('errcode' => 0, 'gold' => $user->getGold());
	}

	public static function reChallenge()
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		$team['war'] = self::newWar($team);
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.reChallenge', array());
		return 'ok';
	}

	/** Kết thúc lượt Huyết chiến (hết lần thua và bỏ cuộc): mở cửa sổ lĩnh sao cho cả đội. */
	public static function endBlood($star)
	{
		$team = self::getMyTeam();
		self::checkLeader($team);
		if (empty($team['war']) || $team['war']['ended'])
		{
			return 'ok';
		}
		$team['war']['ended'] = true;
		self::saveTeam($team);
		self::broadcast($team, 'sc.blood.endBlood', array($team['war']['star']));
		return 'ok';
	}

	/** Lĩnh sao: tốn 1 lần lĩnh, nhận toàn bộ sao kiếm được trong lượt (kể cả sao đã tiêu cho thuộc tính). */
	public static function receiveScore()
	{
		$uid = RPCContext::getInstance()->getUid();
		$team = self::getMyTeam();
		$war = $team['war'];
		if (empty($war) || !($war['ended'] || $war['finished']))
		{
			throw new Exception('fake');
		}
		if (isset($war['received']) && in_array($uid, $war['received']))
		{
			return 'ok';
		}
		$info = self::getUserInfo($uid);
		if ($info['receive_count'] <= 0)
		{
			throw new Exception('fake');
		}
		BloodDao::update($uid, array('receive_count' => $info['receive_count'] - 1,
				'cur_star' => $info['cur_star'] + $war['star']));
		$team['war']['received'][] = $uid;
		self::saveTeam($team);
		Logger::info('blood receiveScore uid:%d star:%d', $uid, $war['star']);
		return 'ok';
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
