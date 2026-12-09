<?php
/**
 * Khiêu chiến cuối cùng / Điên đảo thập nhị phong (究极挑战, công tắc 62): logic viết lại cho bản offline.
 *
 * Bản server gốc chỉ còn stub getTwelveMountainInfo(). Luật lấy theo client PeakednessModule.swf, BattleModule.swf
 * (TwelveMountainResultPanel) và chuỗi help "peakedness.3":
 *  - 12 ải đi lần lượt; mỗi ải chọn độ khó 1..4 (Dễ/Thường/Khó/Địa ngục), thắng được số sao = độ khó.
 *  - Thắng xong phải nhận thưởng ải (thường, hoặc X2 tốn vàng goldlRewordCost) rồi mới đánh ải sau.
 *  - Mỗi lượt có freeChallengeNum (3) lần khiêu chiến, chỉ trừ khi thua; hết thì mua bằng vàng (ChallengeNumCost).
 *  - Reset: bắt đầu lại từ ải 1 với 3 lần; +1 lần reset mỗi 04:00 thứ 2, tối đa resetNumMax (3).
 *  - Rương sao: đủ starReward (4|15|30|45) sao trong lượt thì nhận rương.
 *  - Người chơi tự bố trí vị trí quái (doBattle gửi kèm) và trận hình riêng của mình (setFormation).
 *  - Vật phẩm 76104 "50 giá trị khiêu chiến" trong thưởng được cộng thẳng vào điểm (score) dùng ở cửa hàng
 *    exchangeshop 'mountainshop' (server không có hàm dùng vật phẩm này).
 * Thuê lính công hội (rentHero, getGuildHeroInfo…) chưa làm: trả rỗng để client không lỗi.
 *
 * Cấu hình: TwelveMountainConfData.php sinh từ xml client (docs/twelve-mountain/gen_twelvemountain_conf.py).
 */
class TwelveMountainLogic
{
	const SWITCH_TYPE = 62;
	/** GameResultModel.TWELVE_MODULE_FIGHT của client (kiểu màn kết quả trận) */
	const BATTLE_TYPE = 26;
	/** 04:00 thứ 2 2012-12-31 (+08:00): mốc tính tuần cộng lần reset */
	const WEEK_BASE = 1356904800;
	const SCORE_ITEM = 76104;
	const SCORE_PER_ITEM = 50;
	const SHOP_TYPE = 'mountainshop';
	const FORMATION_SLOTS = 9;
	const MAX_HERO = 5;

	private static $conf = null;

	public static function conf()
	{
		if (self::$conf === null)
		{
			self::$conf = require dirname(__FILE__) . '/TwelveMountainConfData.php';
		}
		return self::$conf;
	}

	/* ------------------------------------------------------------------ điều kiện */

	private static function checkOpen($uid)
	{
		$conf = self::conf();
		if (!EnSwitch::isOpen(self::SWITCH_TYPE, $uid))
		{
			Logger::warning('twelvemountain: switch %d not open uid:%d', self::SWITCH_TYPE, $uid);
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < $conf['levelLimit'])
		{
			Logger::warning('twelvemountain: uid:%d level %d < %d', $uid, $user->getLevel(), $conf['levelLimit']);
			throw new Exception('fake');
		}
		return $user;
	}

	/* ------------------------------------------------------------------ t_twelvemountain */

	private static function weekIndex($t)
	{
		return intval(floor(($t - self::WEEK_BASE) / (7 * 86400)));
	}

	private static function newRun(&$va)
	{
		$conf = self::conf();
		$va['checkpoint'] = array();
		for ($lv = 1; $lv <= $conf['totalNum']; $lv++)
		{
			$va['checkpoint'][$lv] = array('hasFinished' => 0, 'hasGotReward' => 0, 'difficult' => 0);
		}
		$va['starGot'] = array();
		foreach ($conf['starBox'] as $i => $box)
		{
			$va['starGot'][$i] = 0;
		}
		$va['reward'] = array();
		$va['enemy'] = array();
	}

	/** Trận hình mặc định: trận hình đang dùng của người chơi (tối đa 5 tướng, có nhân vật chính). */
	private static function defaultFormation($uid)
	{
		$f = array_fill(0, self::FORMATION_SLOTS, 0);
		try
		{
			$objs = EnFormation::getFormationInfo($uid);
			foreach ($objs as $pos => $obj)
			{
				if ($obj instanceof Creature && $pos < self::FORMATION_SLOTS)
				{
					$f[$pos] = intval($obj->getHid());
				}
			}
		}
		catch (Exception $e)
		{
			Logger::warning('twelvemountain: default formation uid:%d %s', $uid, $e->getMessage());
		}
		return $f;
	}

	/** Lấy (tạo mới / cộng lần reset theo tuần) bản ghi của $uid. */
	public static function getUserInfo($uid)
	{
		$conf = self::conf();
		$now = Util::getTime();
		$info = TwelveMountainDao::get($uid);
		if ($info === false)
		{
			$va = array('formation' => self::defaultFormation($uid), 'shop' => array());
			self::newRun($va);
			$info = array('uid' => $uid, 'challenge_num_rest' => $conf['freeChallengeNum'],
					'challenge_num_bought' => 0, 'reset_num_rest' => $conf['resetNum'], 'current_star_num' => 0,
					'score' => 0, 'max_level' => 0, 'refresh_time' => $now, 'va_info' => $va);
			TwelveMountainDao::insert($info);
			Logger::info('twelvemountain new record uid:%d', $uid);
			return $info;
		}
		foreach (array('challenge_num_rest', 'challenge_num_bought', 'reset_num_rest', 'current_star_num', 'score',
				'max_level', 'refresh_time') as $k)
		{
			$info[$k] = intval($info[$k]);
		}
		$weeks = self::weekIndex($now) - self::weekIndex($info['refresh_time']);
		if ($weeks > 0)
		{
			$info['reset_num_rest'] = min($conf['resetNumMax'], $info['reset_num_rest'] + $weeks * $conf['resetNum']);
			$info['refresh_time'] = $now;
			TwelveMountainDao::update($uid, array('reset_num_rest' => $info['reset_num_rest'], 'refresh_time' => $now));
		}
		if (!is_array($info['va_info']))
		{
			$info['va_info'] = array();
		}
		$va = &$info['va_info'];
		if (empty($va['checkpoint']))
		{
			self::newRun($va);
		}
		$va += array('formation' => array_fill(0, self::FORMATION_SLOTS, 0), 'shop' => array(), 'enemy' => array(),
				'reward' => array(), 'starGot' => array());
		unset($va);
		return $info;
	}

	private static function save($info, $fields)
	{
		$arr = array();
		foreach ($fields as $f)
		{
			$arr[$f] = $info[$f];
		}
		TwelveMountainDao::update($info['uid'], $arr);
	}

	/** Ải đang đánh: ải đầu tiên chưa qua; 0 nếu đã qua hết. */
	private static function currentLevel($va)
	{
		foreach ($va['checkpoint'] as $lv => $cp)
		{
			if ($cp['hasFinished'] != 1)
			{
				return intval($lv);
			}
		}
		return 0;
	}

	/** Ải đã thắng nhưng chưa nhận thưởng; 0 nếu không có. */
	private static function pendingRewardLevel($va)
	{
		foreach ($va['checkpoint'] as $lv => $cp)
		{
			if ($cp['hasFinished'] == 1 && $cp['hasGotReward'] == 0)
			{
				return intval($lv);
			}
		}
		return 0;
	}

	private static function itemList($pairs, $mul = 1)
	{
		$ret = array();
		foreach ($pairs as $p)
		{
			$ret[] = array('item_template_id' => intval($p[0]), 'item_num' => intval($p[1]) * $mul);
		}
		return $ret;
	}

	/* ------------------------------------------------------------------ thông tin */

	public static function getInfo($uid)
	{
		self::checkOpen($uid);
		$conf = self::conf();
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		$starReward = array();
		foreach ($conf['starBox'] as $i => $box)
		{
			$starReward[$i] = array(
				'canGet' => $info['current_star_num'] >= $box['needStar'] ? 1 : 0,
				'hasGotReward' => empty($va['starGot'][$i]) ? 0 : 1,
				'reward' => self::itemList($box['reward']),
			);
		}
		$checkpoint = array();
		foreach ($va['checkpoint'] as $lv => $cp)
		{
			$checkpoint[$lv] = array('hasFinished' => intval($cp['hasFinished']),
					'hasGotReward' => intval($cp['hasGotReward']), 'difficult' => intval($cp['difficult']));
		}
		return array(
			'challenge_num_rest' => $info['challenge_num_rest'],
			'challenge_num_bought' => $info['challenge_num_bought'],
			'reset_num_rest' => $info['reset_num_rest'],
			'current_star_num' => $info['current_star_num'],
			'score' => $info['score'],
			'va_info' => array(
				'formation' => array_values(array_map('intval', $va['formation'])),
				'reward' => empty($va['reward']) ? array() : array('common' => $va['reward']['common']),
				'starReward' => $starReward,
				'checkpoint_info' => $checkpoint,
			),
		);
	}

	public static function getCheckpointInfo($uid, $level)
	{
		self::checkOpen($uid);
		$conf = self::conf();
		$level = intval($level);
		if (!isset($conf['levels'][$level]))
		{
			throw new Exception('fake');
		}
		$lc = $conf['levels'][$level];
		return array('teamId' => $lc['teamId'], 'winType' => $lc['winType']);
	}

	/* ------------------------------------------------------------------ trận hình */

	public static function getFormationInfo($uid)
	{
		self::checkOpen($uid);
		$info = self::getUserInfo($uid);
		return array('formation' => array_values(array_map('intval', $info['va_info']['formation'])),
				'battleinfo' => array());
	}

	/** Kiểm tra trận hình 9 ô: tướng đã chiêu mộ, không trùng, ≤ 5, có nhân vật chính. Trả mảng 9 hid. */
	private static function checkFormation($uid, $arr)
	{
		$arr = array_values((array) $arr);
		if (count($arr) != self::FORMATION_SLOTS)
		{
			Logger::warning('twelvemountain formation: %d slots', count($arr));
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj($uid);
		$recruit = array();
		foreach ($user->getRecruitHeroes() as $h)
		{
			$recruit[intval($h['hid'])] = true;
		}
		$master = intval($user->getMasterHeroObj()->getHid());
		$f = array();
		$seen = array();
		foreach ($arr as $hid)
		{
			$hid = intval($hid);
			if ($hid > 0)
			{
				if (!isset($recruit[$hid]) || isset($seen[$hid]))
				{
					Logger::warning('twelvemountain formation: bad hero %d uid:%d', $hid, $uid);
					throw new Exception('fake');
				}
				$seen[$hid] = true;
			}
			$f[] = $hid;
		}
		if (count($seen) < 1 || count($seen) > self::MAX_HERO || !isset($seen[$master]))
		{
			Logger::warning('twelvemountain formation: %d heroes, master %d in:%d', count($seen), $master,
					isset($seen[$master]));
			throw new Exception('fake');
		}
		return $f;
	}

	public static function setFormation($uid, $arr)
	{
		self::checkOpen($uid);
		$info = self::getUserInfo($uid);
		$info['va_info']['formation'] = self::checkFormation($uid, $arr);
		self::save($info, array('va_info'));
		return true;
	}

	/* ------------------------------------------------------------------ đánh */

	/** Bố trí quái client gửi: phải đúng các quái của đội (chỉ đổi chỗ). Sai thì dùng bố trí gốc. */
	private static function enemyLayout($teamId, $arr)
	{
		$fmt = btstore_get()->TEAM[$teamId]['fmt']->toArray();
		$fmt = array_map('intval', $fmt);
		$arr = array_map('intval', array_values((array) $arr));
		if (count($arr) == self::FORMATION_SLOTS)
		{
			$a = array_values(array_filter($arr));
			$b = array_values(array_filter($fmt));
			sort($a);
			sort($b);
			if ($a === $b)
			{
				return $arr;
			}
		}
		if (!empty($arr) && array_filter($arr))
		{
			Logger::warning('twelvemountain: enemy layout %s does not match team %d, use default', $arr, $teamId);
		}
		return $fmt;
	}

	/**
	 * Quái gốc (TEAM 60701…60712, CREATURES 1607011…) đều cấp 110, máu 240000, công ~32.6k, thủ ~16.2k
	 * (hp > 0 sẵn). Sức mạnh nhân theo hệ số của xml: eachCopyRate[ải] × starLevelRate[độ khó]
	 * (ải 1 Dễ = 0.25, ải 12 Địa ngục = 139.4). Máu và công × hệ số; thủ × căn bậc hai của hệ số
	 * (nhân thẳng thì ải cao không ai phá được thủ). Thử mô phỏng: tài khoản cấp 121 thắng ải 1–5 mọi độ khó,
	 * thua từ ải 6 Khó, không qua ải 12. Xem docs/twelve-mountain/README.md.
	 */
	private static $ATK_KEYS = array('physicalAttackBase', 'killAttackBase', 'magicAttackBase');
	private static $DEF_KEYS = array('physicalDefendBase', 'killDefendBase', 'magicDefendBase');

	public static function monsterRate($level, $diff)
	{
		$conf = self::conf();
		return $conf['eachCopyRate'][$level] * $conf['starLevelRate'][$diff];
	}

	private static function enemyArr($teamId, $layout, $rate)
	{
		$team = btstore_get()->TEAM[$teamId];
		$attr = FormationLogic::getFormationAtterByLv($team['fid'], $team['fmtLevel']);
		$objs = array();
		foreach ($layout as $pos => $cid)
		{
			if ($cid > 0)
			{
				$objs[$pos] = ($attr === false) ? new Creature($cid, 0) : new Creature($cid, 0, $attr);
			}
		}
		$arr = EnFormation::changeForObjToInfo($objs);
		$sq = sqrt($rate);
		foreach ($arr as &$e)
		{
			// CREATURES 1607xxx có arrSkill [1,142,112,0,50]: 1 là đòn thường, 142 kỹ năng tàu, 50/112 không có
			// trong skill.csv của battle server, nên battle từ chối ("skill:1 act weight can't be zero").
			// Quái thường có arrSkill rỗng; kỹ năng đánh/nộ vẫn lấy từ attackSkill/rageSkill.
			$e['arrSkill'] = array();
			$hp = max(1, intval(round(intval($e['maxHp']) * $rate)));
			$e['maxHp'] = $hp;
			$e['currHp'] = $hp;
			foreach (self::$ATK_KEYS as $k)
			{
				$e[$k] = max(1, intval(round(intval($e[$k]) * $rate)));
			}
			foreach (self::$DEF_KEYS as $k)
			{
				$e[$k] = max(0, intval(round(intval($e[$k]) * $sq)));
			}
		}
		unset($e);
		return $arr;
	}

	private static function endCondition($lc)
	{
		$end = array();
		if (!empty($lc['end']['attackRound']))
		{
			$end['attackRound'] = $lc['end']['attackRound'];
		}
		if (!empty($lc['end']['defendRound']))
		{
			$end['defendRound'] = $lc['end']['defendRound'];
		}
		if (!empty($lc['end']['killMonster']))
		{
			$end['team2'] = array(array($lc['end']['killMonster'], 0));
		}
		return $end;
	}

	public static function doBattle($uid, $level, $diff, $enemy)
	{
		$user = self::checkOpen($uid);
		$conf = self::conf();
		$level = intval($level);
		$diff = intval($diff);
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		if (!isset($conf['levels'][$level]) || !isset($conf['starLevelRate'][$diff]))
		{
			Logger::warning('twelvemountain doBattle: bad level %d diff %d', $level, $diff);
			throw new Exception('fake');
		}
		$cur = self::currentLevel($va);
		if ($cur != $level || self::pendingRewardLevel($va) > 0)
		{
			Logger::warning('twelvemountain doBattle: level %d, current %d, pending reward %d', $level, $cur,
					self::pendingRewardLevel($va));
			throw new Exception('fake');
		}
		if ($info['challenge_num_rest'] <= 0)
		{
			Logger::warning('twelvemountain doBattle: no challenge left uid:%d', $uid);
			throw new Exception('fake');
		}
		// trận hình của mình (kiểm tra lại: tướng có thể đã bị sa thải)
		$formation = self::checkFormation($uid, $va['formation']);
		$hids = array_values(array_filter($formation));
		$user->prepareItem($hids);
		$creatures = array();
		foreach ($formation as $pos => $hid)
		{
			if ($hid > 0)
			{
				$creatures[$pos] = $user->getHeroObj($hid);
			}
		}
		$heroArr = EnFormation::changeForObjToInfo($creatures, true);
		if (empty($heroArr))
		{
			throw new Exception('fake');
		}

		$lc = $conf['levels'][$level];
		$layout = self::enemyLayout($lc['teamId'], $enemy);
		$rate = self::monsterRate($level, $diff);
		$enemyArr = self::enemyArr($lc['teamId'], $layout, $rate);
		foreach ($enemyArr as $e)
		{
			if (intval($e['maxHp']) <= 0)
			{
				Logger::fatal('twelvemountain: monster %d hp 0', $e['hid']);
				throw new Exception('fake');
			}
		}
		if (empty($enemyArr))
		{
			throw new Exception('fake');
		}

		$reward = array('checkpoint_id' => $level, 'difficult' => $diff, 'uid' => $uid,
				'dropid' => array('common' => array()), 'team1' => array());
		$common = self::itemList($lc['reward'][$diff]);
		$cb = function ($srv) use (&$reward, $common)
		{
			$win = BattleDef::$APPRAISAL[$srv['appraisal']] <= BattleDef::$APPRAISAL['D'];
			if ($win)
			{
				$reward['dropid']['common'] = $common;
			}
			foreach ($srv['team1'] as $h)
			{
				$reward['team1'][] = array('hid' => $h['hid'], 'hp' => $h['hp'],
						'rage' => isset($h['rage']) ? $h['rage'] : 0);
			}
			return $reward;
		};

		$bt = new Battle();
		$ret = $bt->doHero(array('name' => $user->getUname(),
					'level' => $user->getLevel(),
					'isPlayer' => true,
					'flag' => 0,
					'formation' => $user->getCurFormation(),
					'uid' => $uid,
					'arrHero' => $heroArr),
				array('name' => btstore_get()->TEAM[$lc['teamId']]['display_name'],
					'level' => $user->getLevel(),
					'isPlayer' => false,
					'flag' => 0,
					'formation' => btstore_get()->TEAM[$lc['teamId']]['fid'],
					'uid' => $lc['teamId'],
					'arrHero' => $enemyArr),
				0,
				$cb,
				self::endCondition($lc),
				array('bgid' => 0, 'musicId' => 0, 'type' => self::BATTLE_TYPE));
		$srv = $ret['server'];
		$win = BattleDef::$APPRAISAL[$srv['appraisal']] <= BattleDef::$APPRAISAL['D'];

		$va['enemy'][$level] = $layout;
		if ($win)
		{
			$va['checkpoint'][$level] = array('hasFinished' => 1, 'hasGotReward' => 0, 'difficult' => $diff);
			$va['reward'] = array('level' => $level, 'difficult' => $diff, 'common' => $common);
			$info['current_star_num'] += $diff;
			$info['max_level'] = max($info['max_level'], $level);
		}
		else
		{
			$va['checkpoint'][$level]['hasFinished'] = -1;
			$info['challenge_num_rest']--;
		}
		$info['va_info'] = $va;
		self::save($info, array('va_info', 'current_star_num', 'max_level', 'challenge_num_rest'));
		Logger::info('twelvemountain doBattle uid:%d lv:%d diff:%d rate:%s brid:%d appraisal:%s win:%d star:%d rest:%d',
				$uid, $level, $diff, $rate, $srv['brid'], $srv['appraisal'], $win, $info['current_star_num'],
				$info['challenge_num_rest']);
		return array('fight_ret' => $ret['client'], 'appraisal' => $srv['appraisal'], 'success' => $win);
	}

	/* ------------------------------------------------------------------ thưởng */

	/** Cho vật phẩm vào ba lô; 76104 đổi thẳng thành điểm. Trả grid ba lô đổi (client cập nhật). */
	private static function giveItems(&$info, $items)
	{
		$bag = BagManager::getInstance()->getBag();
		foreach ($items as $it)
		{
			$tpl = intval($it['item_template_id']);
			$num = intval($it['item_num']);
			if ($num <= 0)
			{
				continue;
			}
			if ($tpl == self::SCORE_ITEM)
			{
				$info['score'] += $num * self::SCORE_PER_ITEM;
				continue;
			}
			if (!$bag->addItemByTemplateID($tpl, $num))
			{
				Logger::warning('twelvemountain: bag full uid:%d item %d x%d', $info['uid'], $tpl, $num);
				throw new Exception('fake');
			}
		}
		return $bag->update();
	}

	private static function getBattleReward($uid, $level, $double)
	{
		$user = self::checkOpen($uid);
		$conf = self::conf();
		$level = intval($level);
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		if (empty($va['reward']) || intval($va['reward']['level']) != $level
				|| $va['checkpoint'][$level]['hasFinished'] != 1 || $va['checkpoint'][$level]['hasGotReward'] != 0)
		{
			Logger::warning('twelvemountain reward: nothing for level %d uid:%d reward:%s', $level, $uid, $va['reward']);
			throw new Exception('fake');
		}
		$diff = intval($va['reward']['difficult']);
		$items = $va['reward']['common'];
		$gold = 0;
		if ($double)
		{
			$gold = intval($conf['levels'][$level]['goldCost'][$diff]);
			if (!$user->subGold($gold))
			{
				Logger::warning('twelvemountain reward x2: not enough gold %d uid:%d', $gold, $uid);
				throw new Exception('fake');
			}
			$items = self::itemList(array_map(function ($it) {
				return array($it['item_template_id'], $it['item_num']);
			}, $items), 2);
		}
		$ret = self::giveItems($info, $items);
		if ($gold > 0)
		{
			$user->update();
			Statistics::gold(StatisticsDef::ST_FUNCKEY_COPY_FORCEFIGHT, $gold, Util::getTime());
		}
		$va['checkpoint'][$level]['hasGotReward'] = 1;
		$va['reward'] = array();
		$info['va_info'] = $va;
		self::save($info, array('va_info', 'score'));
		Logger::info('twelvemountain reward uid:%d lv:%d diff:%d double:%d gold:%d score:%d', $uid, $level, $diff,
				$double, $gold, $info['score']);
		return $ret;
	}

	public static function getCommonBattleReward($uid, $level)
	{
		return self::getBattleReward($uid, $level, false);
	}

	public static function getGoldBattleReward($uid, $level)
	{
		return self::getBattleReward($uid, $level, true);
	}

	public static function getStarReward($uid, $type)
	{
		self::checkOpen($uid);
		$conf = self::conf();
		$type = intval($type);
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		if (!isset($conf['starBox'][$type]) || !empty($va['starGot'][$type])
				|| $info['current_star_num'] < $conf['starBox'][$type]['needStar'])
		{
			Logger::warning('twelvemountain star box %d: star %d got:%s', $type, $info['current_star_num'], $va['starGot']);
			throw new Exception('fake');
		}
		$ret = self::giveItems($info, self::itemList($conf['starBox'][$type]['reward']));
		$va['starGot'][$type] = 1;
		$info['va_info'] = $va;
		self::save($info, array('va_info', 'score'));
		Logger::info('twelvemountain star box uid:%d box:%d star:%d score:%d', $uid, $type, $info['current_star_num'],
				$info['score']);
		return $ret;
	}

	/* ------------------------------------------------------------------ lần khiêu chiến / reset */

	public static function buyChallengeTimes($uid)
	{
		$user = self::checkOpen($uid);
		$conf = self::conf();
		$info = self::getUserInfo($uid);
		if ($info['challenge_num_rest'] >= $conf['freeChallengeNum'])
		{
			return false;
		}
		$idx = min($info['challenge_num_bought'], count($conf['challengeNumCost']) - 1);
		$gold = intval($conf['challengeNumCost'][$idx]);
		if (!$user->subGold($gold))
		{
			return false;
		}
		$user->update();
		Statistics::gold(StatisticsDef::ST_FUNCKEY_COPY_FORCEFIGHT, $gold, Util::getTime());
		$info['challenge_num_bought']++;
		$info['challenge_num_rest']++;
		self::save($info, array('challenge_num_bought', 'challenge_num_rest'));
		Logger::info('twelvemountain buy challenge uid:%d gold:%d bought:%d rest:%d', $uid, $gold,
				$info['challenge_num_bought'], $info['challenge_num_rest']);
		return true;
	}

	public static function reset($uid)
	{
		self::checkOpen($uid);
		$conf = self::conf();
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		if ($info['reset_num_rest'] <= 0 || self::pendingRewardLevel($va) > 0)
		{
			Logger::warning('twelvemountain reset: rest %d pending %d', $info['reset_num_rest'], self::pendingRewardLevel($va));
			return false;
		}
		foreach ($conf['starBox'] as $i => $box)
		{
			if ($info['current_star_num'] >= $box['needStar'] && empty($va['starGot'][$i]))
			{
				Logger::warning('twelvemountain reset: star box %d not taken', $i);
				return false;
			}
		}
		self::newRun($va);
		$info['va_info'] = $va;
		$info['reset_num_rest']--;
		$info['challenge_num_rest'] = $conf['freeChallengeNum'];
		$info['challenge_num_bought'] = 0;
		$info['current_star_num'] = 0;
		self::save($info, array('va_info', 'reset_num_rest', 'challenge_num_rest', 'challenge_num_bought',
				'current_star_num'));
		Logger::info('twelvemountain reset uid:%d reset_rest:%d', $uid, $info['reset_num_rest']);
		return true;
	}

	/* ------------------------------------------------------------------ cửa hàng mountainshop */

	public static function shopInfo($uid)
	{
		$info = self::getUserInfo($uid);
		return array('resource' => $info['score'], 'exiteminfo' => $info['va_info']['shop']);
	}

	public static function shopExchange($uid, $id, $num)
	{
		$conf = self::conf();
		$id = intval($id);
		$num = max(1, intval($num));
		if (!isset($conf['shop'][$id]))
		{
			throw new Exception('fake');
		}
		$it = $conf['shop'][$id];
		if (!$it['canBatch'])
		{
			$num = 1;
		}
		$user = EnUser::getUserObj($uid);
		if ($user->getLevel() < $it['needLevel'])
		{
			return 'noLevel';
		}
		$info = self::getUserInfo($uid);
		$va = $info['va_info'];
		$done = isset($va['shop'][$id]) ? intval($va['shop'][$id]) : 0;
		if ($it['limitTime'] > 0 && $done + $num > $it['limitTime'])
		{
			return 'noExTimes';
		}
		$cost = $it['consumeScore'] * $num;
		if ($info['score'] < $cost)
		{
			return 'noPoint';
		}
		$bag = BagManager::getInstance()->getBag();
		if (!$bag->addItemByTemplateID($it['itemTempId'], $it['getNum'] * $num))
		{
			throw new Exception('fake');
		}
		$ret = $bag->update();
		$info['score'] -= $cost;
		$va['shop'][$id] = $done + $num;
		$info['va_info'] = $va;
		self::save($info, array('score', 'va_info'));
		Logger::info('twelvemountain shop uid:%d id:%d num:%d cost:%d score:%d', $uid, $id, $num, $cost, $info['score']);
		return $ret;
	}
}
