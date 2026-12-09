<?php
/**
 * Tiến công hải quân (进击の海军, client AttackOnGenerals): logic viết lại cho bản offline.
 *
 * Bản server gốc chỉ còn stub boatBattleUserInfo. Phần trận đấu là chiến trường thời gian thực của lcserver
 * (CBoatBattleField, lệnh riêng createBoatBattle/enterBoatBattle/joinBoatBattle/leaveBoatBattle/freeBoatBattle);
 * PHP chỉ tạo trận, cấp dữ liệu đánh (battleData) và nhận các callback fightWin/fightLose/touchDown/battleEnd.
 *
 * Luồng (theo mã client AttackOnGeneralsTeamModule/AttackOnGeneralsFightModule/AttackTeamGroupUpMoudle):
 *   boatBattleUserInfo -> team.enter(500002) -> boatbattle.create / join -> jumpRound -> team.start
 *   -> lcserver gọi copy.groupAttack($teamList, 500002) -> onTeamStart: tạo trận cửa 1 ở lcserver,
 *      đẩy sc.boatbattle.start -> cảnh FIGHT -> getEnterInfo (enterBoatBattle) -> joinBattle (joinBoatBattle)
 *   -> lcserver tự sinh tàu Thủy Đội (npc) trên các làn, đánh nhau qua battle server, gọi callback PHP
 *   -> battleEnd: còn máu căn cứ -> sc.boatbattle.battleEnd state 1 (client gọi nextRound) / 3 (qua hết);
 *      hết máu -> state 2 (client: reload đánh lại hoặc quit)
 *   -> quit / kết thúc: cộng điểm của lượt vào t_boatbattle (left_score, total_point, week_score, best_*).
 *
 * Người chơi là phe tấn công (group 1, máu = blood), Thủy Đội là phe thủ (group 2, chỉ có npc).
 * Mỗi cửa "kiên trì passTime giây": trận ở lcserver kéo dài passTime (+ readyTime để client kịp tải cảnh).
 * Trạng thái đội lưu ở memcache theo uid đội trưởng; cấu hình sinh từ boatBattle*.xml (gen_boat_conf.py).
 */
class BoatBattleLogic
{
	const MC_TEAM = 'boat.team.';
	const MC_USER = 'boat.user.';
	const MC_BATTLE = 'boat.battle.';
	const MC_EXPIRE = 86400;
	/** làm mới tuần: 4:00 thứ 7 (giống Huyết chiến) */
	const WEEK_BASE = 1356732000;
	const GROUP_PLAYER = 1;
	const GROUP_NAVY = 2;
	const NAVY_HP = 1000000;
	const SQUAD_MAX = 5;
	/** hid tạm cho tướng ở quán trong battleData */
	const PUB_HID_BASE = 900000000;

	private static $conf = null;

	public static function conf()
	{
		if (self::$conf === null)
		{
			self::$conf = require dirname(__FILE__) . '/BoatBattleConfData.php';
		}
		return self::$conf;
	}

	public static function isBoatTeamId($id)
	{
		$conf = self::conf();
		return intval($id) == $conf['teamId'];
	}

	/* ------------------------------------------------------------------ t_boatbattle */

	private static function weekIndex($t)
	{
		return intval(floor(($t - self::WEEK_BASE) / (7 * 86400)));
	}

	private static function weekStart($t)
	{
		return self::WEEK_BASE + self::weekIndex($t) * 7 * 86400;
	}

	/** Lấy (và tạo / làm mới tuần) bản ghi t_boatbattle của $uid. */
	public static function getUserInfo($uid)
	{
		$conf = self::conf();
		$now = Util::getTime();
		$info = BoatBattleDao::get($uid);
		if ($info === false)
		{
			$info = array('uid' => $uid, 'best_passed' => 0, 'best_score' => 0, 'total_point' => 0, 'left_score' => 0,
					'left_times' => $conf['receiveTimes'], 'buy_times' => 0, 'week_score' => 0, 'refresh_time' => $now,
					'va_boat' => array('formation' => array()));
			BoatBattleDao::insert($info);
			return $info;
		}
		$weeks = self::weekIndex($now) - self::weekIndex($info['refresh_time']);
		if ($weeks > 0)
		{
			$info['left_times'] = min($conf['maxReceive'], $info['left_times'] + $weeks * $conf['receiveTimes']);
			$info['buy_times'] = 0;
			$info['week_score'] = 0;
			$info['refresh_time'] = $now;
			BoatBattleDao::update($uid, array('left_times' => $info['left_times'], 'buy_times' => 0,
					'week_score' => 0, 'refresh_time' => $now));
		}
		if (!is_array($info['va_boat']))
		{
			$info['va_boat'] = array();
		}
		$info['va_boat'] += array('formation' => array());
		return $info;
	}

	public static function userInfo($uid)
	{
		$info = self::getUserInfo($uid);
		return array(
			'bestPassed' => intval($info['best_passed']),
			'bestScore' => intval($info['best_score']),
			'totalPoint' => intval($info['total_point']),
			'leftScore' => intval($info['left_score']),
			'leftTimes' => intval($info['left_times']),
			'buyTimes' => intval($info['buy_times']),
		);
	}

	public static function buyTimes($uid, $num)
	{
		$conf = self::conf();
		$num = max(1, intval($num));
		$info = self::getUserInfo($uid);
		if ($info['buy_times'] + $num > $conf['buyReceiveTimes'] || empty($conf['buyReceivePrices']))
		{
			Logger::warning('boatbattle: uid:%d buy times %d over limit', $uid, $num);
			throw new Exception('fake');
		}
		$cost = 0;
		for ($i = 0; $i < $num; $i++)
		{
			$idx = min($info['buy_times'] + $i, count($conf['buyReceivePrices']) - 1);
			$cost += $conf['buyReceivePrices'][$idx];
		}
		$user = EnUser::getUserObj($uid);
		if ($cost > 0 && !$user->subGold($cost))
		{
			throw new Exception('fake');
		}
		$user->update();
		$info['buy_times'] += $num;
		$info['left_times'] += $num;
		BoatBattleDao::update($uid, array('buy_times' => $info['buy_times'], 'left_times' => $info['left_times']));
		return self::userInfo($uid);
	}

	/* ------------------------------------------------------------------ đội hình (Biên đội) */

	/** formation: 1..5 => 9 htid (0 = trống) */
	private static function normFormation($arr)
	{
		$ret = array();
		for ($i = 1; $i <= self::SQUAD_MAX; $i++)
		{
			$row = array(0, 0, 0, 0, 0, 0, 0, 0, 0);
			if (is_array($arr) && isset($arr[$i]) && is_array($arr[$i]))
			{
				$j = 0;
				foreach ($arr[$i] as $v)
				{
					if ($j >= 9)
					{
						break;
					}
					$row[$j++] = intval($v);
				}
			}
			$ret[$i] = $row;
		}
		return $ret;
	}

	public static function formationInfo($uid)
	{
		$info = self::getUserInfo($uid);
		return array('team' => self::normFormation($info['va_boat']['formation']));
	}

	/** htid -> HeroObj của tướng đã chiêu mộ hoặc tướng ở quán (getPubHeroObj). */
	private static function heroObjByHtid($user, $htid, &$rct)
	{
		if ($rct === null)
		{
			$rct = array();
			foreach ($user->getRecruitHeroes() as $hid => $attr)
			{
				$rct[intval($attr['htid'])] = intval($hid);
			}
		}
		if (isset($rct[$htid]))
		{
			return $user->getHeroObj($rct[$htid]);
		}
		if (!in_array($htid, array_map('intval', $user->getAllHero())))
		{
			return null;
		}
		return self::pubHeroObj($user, $htid);
	}

	/**
	 * Tướng ở quán (chưa chiêu mộ): client cho xếp vào Biên đội (bản gốc dùng chỉ số riêng boatBattle_hero.xml).
	 * getPubHeroObj() trả tướng cấp 1 thiếu curHp/rebirthNum/va_hero (sinh notice khi getInfo), nên dựng
	 * OtherHeroObj chỉ để đọc, cấp bằng nhân vật chính, không trang bị. Không ghi gì vào DB.
	 */
	private static function pubHeroObj($user, $htid)
	{
		$uid = $user->getUid();
		$attr = HeroLogic::getHeroByUidHtid($uid, $htid);
		if (empty($attr) || !is_array($attr))
		{
			$attr = array();
		}
		$va = isset($attr['va_hero']) && is_array($attr['va_hero']) ? $attr['va_hero'] : array();
		$va += array('daimonApple' => array(), 'arming' => array(), 'element' => array(),
				'haki' => array(), 'master_haki_id' => 0, 'talnet_skill_level' => array());
		$attr = array_merge($attr, array('hid' => 0, 'htid' => $htid, 'uid' => $uid, 'status' => HeroDef::STATUS_PUB,
				'level' => intval($user->getMasterHeroObj()->getLevel()), 'curHp' => 0, 'rebirthNum' => 0,
				'va_hero' => $va));
		$attr += array('exp' => 0, 'all_exp' => 0, 'upgrade_time' => 0);
		return new OtherHeroObj($attr);
	}

	/** Kiểm tra đội hình client gửi: mỗi tiểu đội <= 5 tướng, mỗi tướng chỉ ở một tiểu đội và thuộc về người chơi. */
	public static function saveFormation($uid, $arr)
	{
		$form = self::normFormation($arr);
		$user = EnUser::getUserObj($uid);
		$own = array_flip(array_map('intval', $user->getAllHero()));
		$conf = self::conf();
		$allow = array_flip($conf['heroes']);
		$seen = array();
		foreach ($form as $i => $row)
		{
			$n = 0;
			foreach ($row as $htid)
			{
				if ($htid <= 0)
				{
					continue;
				}
				if (isset($seen[$htid]) || !isset($allow[$htid])
					|| (!isset($own[$htid]) && !self::isMasterHtid($user, $htid)))
				{
					Logger::warning('boatbattle: uid:%d bad formation htid:%d', $uid, $htid);
					throw new Exception('fake');
				}
				$seen[$htid] = 1;
				$n++;
			}
			if ($n > 5)
			{
				Logger::warning('boatbattle: uid:%d squad %d has %d heroes', $uid, $i, $n);
				throw new Exception('fake');
			}
		}
		$info = self::getUserInfo($uid);
		$info['va_boat']['formation'] = $form;
		BoatBattleDao::update($uid, array('va_boat' => $info['va_boat']));
		return $form;
	}

	private static function isMasterHtid($user, $htid)
	{
		return intval($user->getMasterHeroObj()->getHtid()) == $htid;
	}

	private static function hasFormation($info)
	{
		foreach (self::normFormation($info['va_boat']['formation']) as $row)
		{
			foreach ($row as $htid)
			{
				if ($htid > 0)
				{
					return true;
				}
			}
		}
		return false;
	}

	/** Đổi đội hình trong trận: lưu như saveFormation rồi báo cho cả đội (sc.boatbattle.formationChange). */
	public static function changeFormation($uid, $arr)
	{
		$form = self::saveFormation($uid, $arr);
		$team = self::getTeamByUid($uid);
		if ($team !== null)
		{
			self::broadcast($team, 'sc.boatbattle.formationChange', array('uid' => $uid, 'formation' => $form));
		}
		return $form;
	}

	public static function recruitHero($uid, $htid)
	{
		$conf = self::conf();
		$htid = intval($htid);
		if (!isset($conf['recruit'][$htid]))
		{
			throw new Exception('fake');
		}
		$info = self::getUserInfo($uid);
		if ($info['total_point'] < $conf['recruit'][$htid])
		{
			Logger::warning('boatbattle: uid:%d recruit htid:%d need %d have %d', $uid, $htid,
					$conf['recruit'][$htid], $info['total_point']);
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj($uid);
		$user->addNewHeroToPub($htid);
		$user->update();
		Logger::info('boatbattle: uid:%d recruit htid:%d', $uid, $htid);
		return 'ok';
	}

	public static function weekRank($uid, $offset, $limit)
	{
		$offset = max(0, intval($offset));
		$limit = min(50, max(1, intval($limit)));
		$min = self::weekStart(Util::getTime());
		$rows = BoatBattleDao::getWeekRank($min, $offset, $limit);
		$data = array();
		$rank = $offset;
		foreach ($rows as $r)
		{
			$rank++;
			$u = EnUser::getUserObj(intval($r['uid']));
			$data[] = array('rank' => $rank, 'uid' => intval($r['uid']), 'uname' => $u->getUname(),
					'week_score' => intval($r['week_score']));
		}
		$info = self::getUserInfo($uid);
		$my = intval($info['week_score']);
		$myRank = $my > 0 ? BoatBattleDao::countAbove($min, $my) + 1 : 0;
		return array('count' => BoatBattleDao::getWeekRankCount($min), 'data' => $data,
				'myData' => array('rank' => $myRank, 'point' => $my));
	}

	/* ------------------------------------------------------------------ memcache: đội */

	public static function getTeam($leader)
	{
		$team = McClient::get(self::MC_TEAM . intval($leader));
		return empty($team) ? null : $team;
	}

	private static function saveTeam($team)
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

	public static function getTeamByBattle($battleId)
	{
		$leader = McClient::get(self::MC_BATTLE . intval($battleId));
		if (empty($leader))
		{
			return null;
		}
		$team = self::getTeam($leader);
		if ($team === null || $team['battleId'] != intval($battleId))
		{
			return null;
		}
		return $team;
	}

	private static function activeMembers($team)
	{
		$ret = array();
		foreach ($team['members'] as $uid)
		{
			if (empty($team['left'][$uid]))
			{
				$ret[] = $uid;
			}
		}
		return $ret;
	}

	private static function broadcast($team, $method, $arg)
	{
		$to = self::activeMembers($team);
		if (!empty($to))
		{
			RPCContext::getInstance()->sendMsg($to, $method, $arg);
		}
	}

	private static function dismiss($team)
	{
		McClient::del(self::MC_TEAM . $team['leader']);
		McClient::del(self::MC_BATTLE . $team['battleId']);
		foreach ($team['members'] as $uid)
		{
			$leader = McClient::get(self::MC_USER . $uid);
			if (intval($leader) == $team['leader'])
			{
				McClient::del(self::MC_USER . $uid);
			}
		}
	}

	/* ------------------------------------------------------------------ bắt đầu, các cửa */

	/**
	 * lcserver gọi copy.groupAttack($teamList, 500002) khi đội bấm bắt đầu.
	 * Trừ 1 lượt mỗi người (người hết lượt vẫn đánh được nhưng không nhận điểm), tạo trận cửa 1.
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
		if (empty($members) || count($members) < $conf['teamNum'][0] || count($members) > end($conf['teamNum']))
		{
			Logger::warning('boatbattle: bad team size %s', $members);
			throw new Exception('fake');
		}
		$infos = array();
		foreach ($members as $uid)
		{
			$infos[$uid] = self::getUserInfo($uid);
			if (!self::hasFormation($infos[$uid]))
			{
				// client: data là chuỗi -> "Hãy xem 'Biên đội' trước"
				Logger::info('boatbattle: uid:%d has no formation', $uid);
				RPCContext::getInstance()->sendMsg($members, 'sc.boatbattle.start', 'formation');
				return 'ok';
			}
		}
		$team = array(
			'leader' => $members[0],
			'members' => $members,
			'round' => $conf['firstStage'],
			'battleId' => 0,
			'state' => 'fight',
			'point' => array(),
			'kill' => array(),
			'counted' => array(),
			'banked' => array(),
			'left' => array(),
			'passed' => 0,
			'time' => Util::getTime(),
		);
		foreach ($members as $uid)
		{
			$old = self::getTeamByUid($uid);
			if ($old !== null)
			{
				self::bankAll($old);
				self::dismiss($old);
			}
			$team['point'][$uid] = 0;
			$team['kill'][$uid] = 0;
			$team['banked'][$uid] = false;
			$team['counted'][$uid] = $infos[$uid]['left_times'] > 0;
			if ($team['counted'][$uid])
			{
				BoatBattleDao::update($uid, array('left_times' => $infos[$uid]['left_times'] - 1));
			}
		}
		foreach ($members as $uid)
		{
			McClient::set(self::MC_USER . $uid, $team['leader'], self::MC_EXPIRE);
		}
		Logger::info('boatbattle team start leader:%d members:%s', $team['leader'], $members);
		self::startRound($team);
		return 'ok';
	}

	private static function newBattleId()
	{
		return (Util::getTime() % 10000000) * 100 + mt_rand(0, 99);
	}

	/** Tạo trận cho $team['round'] ở lcserver rồi đẩy sc.boatbattle.start cho cả đội. */
	private static function startRound(&$team)
	{
		$conf = self::conf();
		if ($team['battleId'] > 0)
		{
			McClient::del(self::MC_BATTLE . $team['battleId']);
		}
		$team['battleId'] = self::newBattleId();
		$team['state'] = 'fight';
		$team['roundTime'] = Util::getTime();
		self::saveTeam($team);
		McClient::set(self::MC_BATTLE . $team['battleId'], $team['leader'], self::MC_EXPIRE);

		self::createBattle($team);

		$userinfo = array();
		foreach ($team['members'] as $uid)
		{
			$user = EnUser::getUserObj($uid);
			$info = self::getUserInfo($uid);
			$userinfo[$uid] = array(
				'uid' => $uid,
				'uname' => $user->getUname(),
				'level' => $user->getLevel(),
				'killNum' => intval($team['kill'][$uid]),
				'point' => intval($team['point'][$uid]),
				'formation' => self::normFormation($info['va_boat']['formation']),
				'killOneNpcFreeTimes' => 0,
				'killOneNpcTimes' => 0,
				'killAllNpcFreeTimes' => 0,
				'killAllNpcTimes' => 0,
			);
		}
		self::broadcast($team, 'sc.boatbattle.start', array(
			'round' => $team['round'],
			'teamid' => $team['battleId'],
			'captainId' => $team['leader'],
			'userinfo' => $userinfo,
		));
	}

	private static function createBattle($team)
	{
		$conf = self::conf();
		$stage = $conf['stages'][$team['round']];
		$duration = $stage['passTime'] + $conf['readyTime'];
		$fieldConf = array(
			'refreshTimeMs' => $conf['interval'],
			'refreshOutMs' => $conf['interval'],
			'roadNum' => $stage['lineNumber'],
			'maxGroupSize' => 10,
			'maxGroupOnlineSize' => 10,
			'addRoadThr' => 1000,
			'battleEndCondition' => array('attackRound' => 15),
			'replayConf' => array('bgId' => $stage['battleBG'], 'type' => 14, 'musicId' => 0),
			'battleDuration' => $duration,
			'prepareTime' => 0,
			'presenceIntervalMs' => 1000,
			'joinCdTime' => 0,
			'joinReadyTime' => 0,
			'maxWaitQueue' => $conf['entranceMax'],
			'joinMinLevel' => 0,
			'speed' => $conf['unitSpeed'],
			// lcserver đọc roadLength là mảng, mỗi làn một độ dài
			'roadLength' => array_fill(0, $stage['lineNumber'], $conf['distance']),
			'collisionRange' => $conf['crashDistance'],
			'touchDownHp' => $conf['cutblood'],
		);
		$arrNpc = array();
		foreach ($stage['army'] as $i => $armyId)
		{
			$army = $conf['army'][$armyId];
			$arrNpc[] = array(
				'id' => $armyId,
				'speed' => $army['speed'],
				'touchDownHp' => $army['cutblood'],
				'weight' => isset($stage['weight'][$i]) ? $stage['weight'][$i] : 1000,
				'battleData' => self::npcBattleData($armyId, $stage),
			);
		}
		$battleInfo = array(
			'attacker' => array('id' => self::GROUP_PLAYER, 'hp' => $conf['blood']),
			'defender' => array(
				'id' => self::GROUP_NAVY,
				'hp' => self::NAVY_HP,
				'npc' => array(
					'minNpcTime' => $stage['min'],
					'maxNpcTime' => $stage['max'],
					'arrMass' => $stage['eliteNum'] > 0 ? array(array($stage['eliteTime'], $stage['eliteNum'])) : array(),
					'arrNpc' => $arrNpc,
				),
			),
			'fieldConf' => $fieldConf,
			'callMethods' => array(
				'fightWin' => 'boatbattle.fightWin',
				'fightLose' => 'boatbattle.fightLose',
				'touchDown' => 'boatbattle.touchDown',
				'battleEnd' => 'boatbattle.battleEnd',
			),
			// điểm (sc.boatbattle.score) do PHP tự gửi cho cả đội, nên kết quả trả về của fightWin/touchDown
			// đi vào một callback client không đăng ký.
			'frontCallbacks' => array(
				'refresh' => 'sc.boatbattle.refresh',
				'fightResult' => 'sc.boatbattle.fightResult',
				'fightWin' => 'sc.boatbattle.fightWinAck',
				'touchDown' => 'sc.boatbattle.touchDownAck',
				'seckill' => 'sc.boatbattle.secKill',
			),
			'arrTimer' => array(),
		);
		$proxy = new PHPProxy('lcserver');
		$proxy->setDummyReturn(true);
		$proxy->createBoatBattle($team['battleId'], Util::getTime(), $battleInfo);
		Logger::info('boatbattle create battle:%d round:%d leader:%d duration:%d', $team['battleId'], $team['round'],
				$team['leader'], $duration);
	}

	/** battleData của một tàu Thủy Đội: đội TEAM của boatBattle_army, chỉ số lấy theo cửa (CREATURES có hp = 0). */
	private static function npcBattleData($armyId, $stage)
	{
		$conf = self::conf();
		$army = $conf['army'][$armyId];
		$teamId = $army['teamId'];
		$enemyArr = EnFormation::changeForObjToInfo(EnFormation::getBossFormationInfo($teamId));
		foreach ($enemyArr as &$e)
		{
			$e['physicalAttackBase'] = $stage['phyAtt'];
			$e['killAttackBase'] = $stage['kilAtt'];
			$e['magicAttackBase'] = $stage['migAtt'];
			$e['physicalDefendBase'] = $stage['phyDef'];
			$e['killDefendBase'] = $stage['kilDef'];
			$e['magicDefendBase'] = $stage['migDef'];
			$e['maxHp'] = $stage['life'];
			$e['currHp'] = $stage['life'];
			$e['level'] = $army['level'];
		}
		unset($e);
		$formation = BattleUtil::prepareClientFormation(array(
			'name' => $army['name'],
			'level' => $army['level'],
			'isPlayer' => false,
			'flag' => 0,
			'formation' => intval(btstore_get()->TEAM[$teamId]['fid']),
			'uid' => $armyId,
			'arrHero' => $enemyArr), array());
		return array('formation' => $formation, 'arrHero' => BattleUtil::prepareBattleFormation($enemyArr));
	}

	/** battleData của tiểu đội $boatId (1..5) của người chơi, đầy máu. false nếu tiểu đội trống. */
	public static function userBattleData($uid, $boatId)
	{
		$info = self::getUserInfo($uid);
		$form = self::normFormation($info['va_boat']['formation']);
		if (!isset($form[$boatId]))
		{
			return false;
		}
		$user = EnUser::getUserObj($uid);
		$rct = null;
		$creatures = array();
		$hids = array();
		foreach ($form[$boatId] as $pos => $htid)
		{
			if ($htid <= 0)
			{
				continue;
			}
			$obj = self::isMasterHtid($user, $htid) ? $user->getMasterHeroObj() : self::heroObjByHtid($user, $htid, $rct);
			if ($obj === null)
			{
				Logger::warning('boatbattle: uid:%d htid:%d not found', $uid, $htid);
				continue;
			}
			$creatures[$pos] = $obj;
			if (intval($obj->getHid()) > 0)
			{
				$hids[] = $obj->getHid();
			}
		}
		if (empty($creatures))
		{
			return false;
		}
		if (!empty($hids))
		{
			$user->prepareItem($hids);
		}
		$heroArr = EnFormation::changeForObjToInfo($creatures, true);
		foreach ($heroArr as &$h)
		{
			$h['currHp'] = $h['maxHp'];
			// tướng ở quán (chưa chiêu mộ) có hid 0: battle server cần hid riêng cho từng tướng
			if (intval($h['hid']) <= 0)
			{
				$h['hid'] = self::PUB_HID_BASE + intval($h['htid']);
			}
		}
		unset($h);
		$heroArr = BattleUtil::unsetEmpty($heroArr);
		$formation = BattleUtil::prepareClientFormation(array(
			'name' => $user->getUname(),
			'level' => $user->getLevel(),
			'isPlayer' => true,
			'flag' => 0,
			'formation' => $user->getCurFormation(),
			'uid' => $uid,
			'arrHero' => $heroArr), array());
		return array('formation' => $formation, 'arrHero' => BattleUtil::prepareBattleFormation($heroArr));
	}

	/* ------------------------------------------------------------------ trong trận */

	private static function myTeamForBattle($uid, $battleId)
	{
		$team = self::getTeamByUid($uid);
		if ($team === null || $team['battleId'] != intval($battleId))
		{
			Logger::warning('boatbattle: uid:%d not in battle:%d', $uid, $battleId);
			throw new Exception('fake');
		}
		return $team;
	}

	public static function getEnterInfo($uid, $battleId)
	{
		$team = self::myTeamForBattle($uid, $battleId);
		$user = EnUser::getUserObj($uid);
		RPCContext::getInstance()->enterBoatBattle(intval($battleId), array(
			'uid' => $uid,
			'uname' => $user->getUname(),
			'level' => $user->getLevel(),
			'groupId' => self::GROUP_PLAYER,
			'master_htid' => intval($user->getMasterHeroObj()->getHtid()),
		));
	}

	public static function joinBattle($uid, $battleId, $transferId, $boatId)
	{
		$team = self::myTeamForBattle($uid, $battleId);
		if ($team['state'] != 'fight')
		{
			return 'end';
		}
		$boatId = intval($boatId);
		$conf = self::conf();
		$squads = count($team['members']) > 1 ? $conf['teamUnitNumber'] : $conf['unitNumber'];
		if ($boatId < 1 || $boatId > $squads)
		{
			throw new Exception('fake');
		}
		$battleData = self::userBattleData($uid, $boatId);
		if ($battleData === false)
		{
			return 'empty';
		}
		$proxy = new PHPProxy('lcserver');
		$ret = $proxy->joinBoatBattle($uid, intval($battleId), intval($transferId), $boatId, $battleData);
		if (!is_array($ret) || $ret['ret'] != 'ok')
		{
			Logger::info('boatbattle: uid:%d join battle:%d failed: %s', $uid, $battleId, $ret);
			return is_array($ret) && isset($ret['ret']) ? $ret['ret'] : 'err';
		}
		Logger::debug('boatbattle: uid:%d join battle:%d transfer:%d boat:%d', $uid, $battleId, $transferId, $boatId);
		return intval($ret['outTime']);
	}

	private static function addScore(&$team, $uid, $point, $kill, $winnerUnit)
	{
		if (!isset($team['point'][$uid]))
		{
			return;
		}
		$team['point'][$uid] += $point;
		$team['kill'][$uid] += $kill;
		self::saveTeam($team);
		self::broadcast($team, 'sc.boatbattle.score', array('uid' => $uid, 'killNum' => $kill, 'point' => $point,
				'winner' => $winnerUnit));
	}

	/** Tìm uid thành viên đội trong danh sách tham số callback của lcserver. */
	private static function memberInArgs($team, $args, $from = 1)
	{
		for ($i = $from; $i < count($args); $i++)
		{
			if (is_numeric($args[$i]) && in_array(intval($args[$i]), $team['members']))
			{
				return array($i, intval($args[$i]));
			}
		}
		return array(-1, 0);
	}

	/**
	 * lcserver: một trận đơn kết thúc, chạy trên kết nối của người thắng.
	 * Tham số thực tế ghi ở docs/boat-battle/README.md; chỉ dựa vào battleId (đầu tiên) và uid người thắng.
	 */
	public static function onFightWin($args)
	{
		Logger::info('boatbattle fightWin args:%s', $args);
		$battleId = intval($args[0]);
		$team = self::getTeamByBattle($battleId);
		if ($team === null || $team['state'] != 'fight')
		{
			return array('ret' => 'ok');
		}
		list($idx, $uid) = self::memberInArgs($team, $args);
		if ($uid > 0)
		{
			$conf = self::conf();
			$stage = $conf['stages'][$team['round']];
			$armyId = self::npcArmyInArgs($args, $idx);
			$kill = isset($conf['army'][$armyId]) ? $conf['army'][$armyId]['killIntegral'] : 5;
			$winnerUnit = isset($args[$idx + 2]) && is_numeric($args[$idx + 2]) ? intval($args[$idx + 2]) : 0;
			self::addScore($team, $uid, $kill + $stage['extraIntegral'], 1, $winnerUnit);
		}
		return array('ret' => 'ok');
	}

	/** id loại tàu (1..10) của npc thua nếu có trong tham số; 0 nếu không đoán được. */
	private static function npcArmyInArgs($args, $idx)
	{
		$conf = self::conf();
		foreach ($args as $i => $v)
		{
			if ($i > $idx && is_array($v) && isset($v['tid']) && isset($conf['army'][intval($v['tid'])]))
			{
				return intval($v['tid']);
			}
		}
		return 0;
	}

	public static function onFightLose($args)
	{
		Logger::info('boatbattle fightLose args:%s', $args);
		return array('ret' => 'ok');
	}

	/**
	 * lcserver: một tàu chạm bờ đối phương. args = (battleId, uid, boatId, máu phe người chơi, máu phe Thủy Đội);
	 * tàu Thủy Đội chạm bờ thì uid = 5 (uid hệ thống), boatId = 0.
	 * Tàu người chơi chạm bờ: cộng điểm integral. Máu phe người chơi về 0: thua cửa ngay.
	 */
	public static function onTouchDown($args)
	{
		Logger::info('boatbattle touchDown args:%s', $args);
		$battleId = intval($args[0]);
		$team = self::getTeamByBattle($battleId);
		if ($team === null || $team['state'] != 'fight')
		{
			return array('ret' => 'ok');
		}
		$uid = intval($args[1]);
		if (in_array($uid, $team['members']))
		{
			$conf = self::conf();
			self::addScore($team, $uid, $conf['integral'], 0, 0);
		}
		elseif (isset($args[3]) && intval($args[3]) <= 0)
		{
			self::finishRound($team, 0);
			self::freeBattle($battleId);
		}
		return array('ret' => 'ok');
	}

	/**
	 * lcserver: hết thời gian của cửa. args = (battleId, {groupId:1, hp, maxHp, killNum}, {groupId:2, ...}).
	 */
	public static function onBattleEnd($args)
	{
		Logger::info('boatbattle battleEnd args:%s', $args);
		$battleId = intval($args[0]);
		$team = self::getTeamByBattle($battleId);
		if ($team === null || $team['state'] != 'fight')
		{
			return array('ret' => 'ok');
		}
		$hp = 0;
		foreach (array_slice($args, 1) as $g)
		{
			if (is_array($g) && isset($g['groupId']) && intval($g['groupId']) == self::GROUP_PLAYER)
			{
				$hp = intval($g['hp']);
			}
		}
		// lcserver tự huỷ trận sau battleEnd
		self::finishRound($team, $hp);
		return array('ret' => 'ok');
	}

	/**
	 * Kết thúc cửa hiện tại: còn máu -> qua cửa (state 1, cửa cuối state 3); hết máu -> thua (state 2).
	 */
	private static function finishRound(&$team, $hp)
	{
		$conf = self::conf();
		$battleId = $team['battleId'];
		$stage = $conf['stages'][$team['round']];
		if ($hp > 0)
		{
			$team['passed'] = $team['round'];
			$state = ($stage['next'] > 0 && isset($conf['stages'][$stage['next']])) ? 1 : 3;
			$team['state'] = $state == 1 ? 'win' : 'done';
		}
		else
		{
			$state = 2;
			$team['state'] = 'lose';
		}
		self::saveTeam($team);
		$point = array();
		foreach ($team['members'] as $uid)
		{
			$point[$uid] = intval($team['point'][$uid]);
		}
		// hp = 1: client vẽ máu bên thua về 0 (thắng: căn cứ Thủy Đội, thua: căn cứ người chơi)
		self::broadcast($team, 'sc.boatbattle.battleEnd', array('state' => $state, 'point' => $point, 'hp' => 1));
		Logger::info('boatbattle battle:%d round:%d end state:%d hp:%d', $battleId, $team['round'], $state, $hp);
		if ($state == 3)
		{
			// client không gọi quit khi state 3: cộng điểm luôn
			self::bankAll($team);
			self::saveTeam($team);
		}
	}

	private static function freeBattle($battleId)
	{
		try
		{
			$proxy = new PHPProxy('lcserver');
			$proxy->setDummyReturn(true);
			$proxy->freeBoatBattle(intval($battleId));
		}
		catch (Exception $e)
		{
			Logger::warning('boatbattle: free battle:%d failed: %s', $battleId, $e->getMessage());
		}
	}

	/** Sau state 1: sang cửa kế (lần gọi đầu tiên của đội tạo trận, các lần sau bỏ qua). */
	public static function nextRound($uid, $battleId)
	{
		$team = self::getTeamByUid($uid);
		if ($team === null)
		{
			throw new Exception('fake');
		}
		if ($team['battleId'] != intval($battleId) || $team['state'] != 'win')
		{
			return 'ok';
		}
		$conf = self::conf();
		$team['round'] = $conf['stages'][$team['round']]['next'];
		self::startRound($team);
		return 'ok';
	}

	/** Sau state 2: đánh lại cửa vừa thua (buyFailPrice = 0, không giới hạn số lần ngoài client). */
	public static function reload($uid, $battleId)
	{
		$team = self::getTeamByUid($uid);
		if ($team === null)
		{
			throw new Exception('fake');
		}
		if ($team['battleId'] != intval($battleId) || $team['state'] != 'lose')
		{
			return 'ok';
		}
		$conf = self::conf();
		$price = intval($conf['buyFailPrice']);
		if ($price > 0)
		{
			$user = EnUser::getUserObj($uid);
			if (!$user->subGold($price))
			{
				throw new Exception('fake');
			}
			$user->update();
		}
		self::startRound($team);
		return 'ok';
	}

	/** Cộng điểm lượt này của $uid vào t_boatbattle (một lần). */
	private static function bank(&$team, $uid)
	{
		if (!empty($team['banked'][$uid]))
		{
			return;
		}
		$team['banked'][$uid] = true;
		$point = intval($team['point'][$uid]);
		$info = self::getUserInfo($uid);
		$upd = array();
		if ($team['passed'] > $info['best_passed'])
		{
			$upd['best_passed'] = $team['passed'];
		}
		if (!empty($team['counted'][$uid]) && $point > 0)
		{
			$upd['left_score'] = $info['left_score'] + $point;
			$upd['total_point'] = $info['total_point'] + $point;
			$upd['week_score'] = $info['week_score'] + $point;
			if ($point > $info['best_score'])
			{
				$upd['best_score'] = $point;
			}
		}
		if (!empty($upd))
		{
			BoatBattleDao::update($uid, $upd);
		}
		Logger::info('boatbattle bank uid:%d point:%d passed:%d counted:%d', $uid, $point, $team['passed'],
				empty($team['counted'][$uid]) ? 0 : 1);
	}

	private static function bankAll(&$team)
	{
		foreach ($team['members'] as $uid)
		{
			self::bank($team, $uid);
		}
	}

	/** Rời cảnh trận (client gọi quit(2) khi đóng cảnh): nhận điểm, rời chiến trường; ai cũng rời thì huỷ đội. */
	public static function quit($uid)
	{
		$team = self::getTeamByUid($uid);
		if ($team === null)
		{
			return 'ok';
		}
		self::bank($team, $uid);
		$team['left'][$uid] = true;
		self::saveTeam($team);
		McClient::del(self::MC_USER . $uid);
		self::broadcast($team, 'sc.boatbattle.leave', array($uid));
		try
		{
			RPCContext::getInstance()->leaveBoatBattle();
		}
		catch (Exception $e)
		{
			Logger::warning('boatbattle: leave failed: %s', $e->getMessage());
		}
		if (count(self::activeMembers($team)) == 0)
		{
			if ($team['state'] == 'fight')
			{
				self::freeBattle($team['battleId']);
			}
			self::dismiss($team);
		}
		return 'ok';
	}
}
