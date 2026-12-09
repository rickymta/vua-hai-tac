<?php
/**
 * Vui đoán thẻ bài: chia kỳ, đặt cược, mở thưởng, trao thưởng.
 *
 * Kỳ: mỗi ngày (giờ server Asia/Shanghai, client cũng tính theo giờ đồng hồ UTC+8) đặt cược từ
 * CardGuessConf::OPEN tới DRAW - BET_END_MIN phút, mở thưởng lúc DRAW. aid của kỳ = timestamp lúc OPEN.
 * Chỉ kỳ nằm trọn trong ActivityMgr::window('cardguess', START, END) mới có.
 *
 * Mở thưởng lười: request đầu tiên sau giờ mở thưởng (của bất kỳ ai) rút 3 thẻ và ghi t_cardguess_draw
 * (khoá chính aid, insertIgnore: chỉ một request thắng), rồi đẩy cardguess.sendPrizeOver cho người đã đặt.
 * Nhận thưởng: tiền (beri, vàng, danh vọng...) cộng thẳng vào nhân vật trong luồng của chính người chơi, lần
 * đầu họ gọi cardguess.* sau giờ mở thưởng (mở cửa sổ, hoặc client tự gọi getWinCards lúc mở thưởng);
 * vật phẩm gửi thư. Không ghi tài nguyên của người chơi khác.
 */
class CardGuessLogic
{
	/** Mốc giờ $His (vd '100000') trong ngày (giờ server) của $t. */
	public static function at($t, $His)
	{
		return mktime(intval(substr($His, 0, 2)), intval(substr($His, 2, 2)), intval(substr($His, 4, 2)),
			intval(date('n', $t)), intval(date('j', $t)), intval(date('Y', $t)));
	}

	/** Giờ mở thưởng của kỳ $aid. */
	public static function drawTime($aid)
	{
		return self::at($aid, CardGuessConf::DRAW);
	}

	/** Bộ bài của kỳ $aid: luân phiên CardGuessConf::$SERIES theo ngày. */
	public static function series($aid)
	{
		$n = count(CardGuessConf::$SERIES);
		$day = intval(round(($aid - self::at(mktime(12, 0, 0, 1, 1, 2000), CardGuessConf::OPEN)) / 86400));
		return CardGuessConf::$SERIES[(($day % $n) + $n) % $n];
	}

	/** Kỳ $aid có nằm trọn trong cửa sổ HĐ $win không. */
	private static function inWindow($aid, $win)
	{
		return $aid > 0 && $aid >= $win['start'] && self::drawTime($aid) <= $win['end'];
	}

	/**
	 * Trạng thái lúc $now: null nếu HĐ đóng, ngược lại
	 * array(win, cur: kỳ đang trong giờ đặt/chờ mở (0 nếu không), betting: còn nhận cược,
	 *       last: kỳ đã mở thưởng gần nhất (0 nếu chưa có), next: kỳ kế tiếp).
	 */
	public static function state($now = 0)
	{
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$win = ActivityMgr::window('cardguess', CardGuessConf::START, CardGuessConf::END, $now);
		if ($win === null)
		{
			return null;
		}
		$s = self::at($now, CardGuessConf::OPEN);
		$d = self::at($now, CardGuessConf::DRAW);
		$prev = self::at($s - 43200, CardGuessConf::OPEN);
		$cur = 0;
		$betting = false;
		if ($now >= $s && $now < $d)
		{
			$cur = $s;
			$betting = $now < $d - CardGuessConf::BET_END_MIN * 60;
			$last = $prev;
			$next = self::at($s + 129600, CardGuessConf::OPEN);
		}
		else if ($now >= $d)
		{
			$last = $s;
			$next = self::at($s + 129600, CardGuessConf::OPEN);
		}
		else
		{
			$last = $prev;
			$next = $s;
		}
		if (!self::inWindow($cur, $win))
		{
			$cur = 0;
			$betting = false;
		}
		if (!self::inWindow($last, $win))
		{
			$last = 0;
		}
		return array('win' => $win, 'cur' => $cur, 'betting' => $betting, 'last' => $last, 'next' => $next);
	}

	/** Hạng của tổ hợp $cards so với kết quả $key (cả hai là mảng 3 số). */
	public static function rank($key, $cards)
	{
		$same = 0;
		$hit = 0;
		foreach ($cards as $i => $c)
		{
			if (isset($key[$i]) && $key[$i] == $c)
			{
				$same++;
			}
			if (in_array($c, $key))
			{
				$hit++;
			}
		}
		if ($same == CardGuessConf::PICK)
		{
			return 0;
		}
		return array(3 => 1, 2 => 2, 1 => 3, 0 => 4)[min(3, $hit)];
	}

	public static function parseCards($cards)
	{
		if (!is_array($cards))
		{
			$cards = explode(',', (string)$cards);
		}
		return array_values(array_map('intval', $cards));
	}

	/** Kết quả mở thưởng của kỳ $aid; rút thưởng nếu chưa có (chỉ gọi khi đã qua giờ mở thưởng). */
	public static function ensureDrawn($aid, $now = 0)
	{
		$draw = CardGuessDao::getDraw($aid);
		if (!empty($draw))
		{
			return $draw;
		}
		if ($now == 0)
		{
			$now = Util::getTime();
		}
		$deck = range(1, CardGuessConf::CARD_NUM);
		shuffle($deck);
		$key = array_slice($deck, 0, CardGuessConf::PICK);

		// người trúng: hạng tốt nhất của mỗi người (chỉ tính hạng 0..3), lấy 3 người đầu
		$best = array();
		$bettors = array();
		foreach (CardGuessDao::getBetsOfPeriod($aid) as $row)
		{
			$uid = intval($row['uid']);
			$bettors[] = $uid;
			foreach ((array)$row['va_bets'] as $b)
			{
				$r = self::rank($key, self::parseCards($b['cards']));
				if ($r <= 3 && (!isset($best[$uid]) || $r < $best[$uid]['rank']))
				{
					$best[$uid] = array('uid' => $uid, 'rank' => $r, 't' => intval($row['update_time']));
				}
			}
		}
		usort($best, function ($a, $b)
		{
			return $a['rank'] != $b['rank'] ? $a['rank'] - $b['rank'] : $a['t'] - $b['t'];
		});
		$winusers = array();
		foreach (array_slice($best, 0, 3) as $w)
		{
			$u = UserDao::getUserFieldsByUid($w['uid'], array('uname'), true);
			$winusers[] = array('uid' => $w['uid'], 'name' => empty($u) ? '' : $u['uname'], 'rank' => $w['rank']);
		}
		if (CardGuessDao::insertDraw(array('aid' => $aid, 'cardkey' => implode(',', $key), 'draw_time' => $now,
			'va_winusers' => $winusers)))
		{
			Logger::info('cardguess draw: aid:%d key:%s bettors:%d winners:%d', $aid, implode(',', $key),
				count($bettors), count($winusers));
			if (!empty($bettors))
			{
				RPCContext::getInstance()->sendMsg($bettors, 'cardguess.sendPrizeOver', array());
			}
		}
		return CardGuessDao::getDraw($aid);
	}

	/** Thưởng theo hạng (ghi đè của trang quản trị hoặc CardGuessConf::$REWARDS). */
	public static function rewards()
	{
		return ActivityMgr::rewards('cardguess', CardGuessConf::$REWARDS);
	}

	/** Cộng thưởng mọi kỳ đã mở mà $uid chưa nhận. */
	public static function claim($uid, $now)
	{
		$table = self::rewards();
		$user = null;
		$sum = array('belly' => 0, 'experience' => 0, 'gold' => 0, 'execution' => 0, 'prestige' => 0);
		foreach (CardGuessDao::getUnrewarded($uid) as $row)
		{
			$aid = intval($row['aid']);
			if (self::drawTime($aid) > $now)
			{
				continue;
			}
			$draw = self::ensureDrawn($aid, $now);
			if (empty($draw))
			{
				continue;
			}
			$key = self::parseCards($draw['cardkey']);
			$got = array('belly' => 0, 'experience' => 0, 'gold' => 0, 'execution' => 0, 'prestige' => 0);
			$items = array();
			$ranks = array();
			foreach ((array)$row['va_bets'] as $assem => $b)
			{
				$r = self::rank($key, self::parseCards($b['cards']));
				$times = intval($b['times']);
				$ranks[] = $assem . ':' . $r . 'x' . $times;
				if (!isset($table[$r]))
				{
					continue;
				}
				foreach ($got as $k => $v)
				{
					if (!empty($table[$r][$k]))
					{
						$got[$k] += intval($table[$r][$k]) * $times;
					}
				}
				if (!empty($table[$r]['item']))
				{
					foreach (ActivityRewardUtil::normItems($table[$r]['item']) as $tpl => $n)
					{
						$items[$tpl] = (isset($items[$tpl]) ? $items[$tpl] : 0) + $n * $times;
					}
				}
			}
			// đánh dấu trước rồi mới cộng: lỗi giữa chừng thì mất thưởng thay vì nhận hai lần
			CardGuessDao::setRewarded($uid, $aid);
			if ($user === null)
			{
				$user = EnUser::getUserObj($uid);
			}
			// belly/kinh nghiệm trong bảng thưởng tính theo mỗi cấp: client (CardPrizeItem) hiển thị
			// level * reward_belly, level * reward_experience với level = cấp nhân vật chính
			$lv = max(1, intval($user->getMasterHeroLevel()));
			$got['belly'] *= $lv;
			$got['experience'] *= $lv;
			if ($got['belly'] > 0) $user->addBelly($got['belly']);
			if ($got['experience'] > 0) $user->addExperience($got['experience']);
			if ($got['gold'] > 0) $user->addGold($got['gold']);
			if ($got['execution'] > 0) $user->addExecution($got['execution']);
			if ($got['prestige'] > 0) $user->addPrestige($got['prestige']);
			foreach ($got as $k => $v)
			{
				$sum[$k] += $v;
			}
			if (!empty($items))
			{
				ActivityRewardUtil::mailItems($uid, 'Vui đoán thẻ bài',
					'Phần thưởng Vui đoán thẻ bài kỳ ' . date('d/m/Y', $aid) . '.', $items);
			}
			Logger::info('cardguess reward: aid:%d key:%s bets:%s got:%s items:%s', $aid, $draw['cardkey'],
				implode(' ', $ranks), $got, $items);
		}
		if ($user !== null)
		{
			$user->update();
			RPCContext::getInstance()->sendMsg(array($uid), 're.user.updateUser', array(
				'belly_num' => $user->getBelly(), 'gold_num' => $user->getGold(),
				'experience_num' => $user->getExperience(), 'prestige_num' => $user->getPrestige(),
				'cur_execution' => $user->getCurExecution()));
		}
		return $sum;
	}

	/** [[tổ hợp, "a,b,c", lượt], ...] theo thứ tự tổ hợp. */
	private static function betInfo($row)
	{
		$ret = array();
		if (empty($row))
		{
			return $ret;
		}
		$bets = (array)$row['va_bets'];
		ksort($bets);
		foreach ($bets as $assem => $b)
		{
			$ret[] = array(intval($assem), implode(',', self::parseCards($b['cards'])), intval($b['times']));
		}
		return $ret;
	}

	public static function getInitInfo($uid)
	{
		$now = Util::getTime();
		$st = self::state($now);
		if ($st === null)
		{
			return 'err';
		}
		self::claim($uid, $now);
		$draw = $st['last'] ? self::ensureDrawn($st['last'], $now) : array();
		$show = $st['cur'] ? $st['cur'] : $st['last'];
		$row = $show ? CardGuessDao::getBet($uid, $show) : array();
		$free = CardGuessConf::FREE;
		if ($st['cur'] && !empty($row))
		{
			$free = max(0, CardGuessConf::FREE - intval($row['free_used']));
		}
		return array(
			'serieid' => self::series($show ? $show : $st['next']),
			'freecount' => $free,
			'betinfo' => self::betInfo($row),
			'lastrewardkey' => empty($draw) ? '' : $draw['cardkey'],
			'winusers' => empty($draw) ? array() : array_values((array)$draw['va_winusers']),
		);
	}

	public static function bet($uid, $assemId, $cards, $num, $isBet)
	{
		$now = Util::getTime();
		$st = self::state($now);
		if ($st === null || !$st['betting'])
		{
			Logger::warning('cardguess bet: not in betting time');
			return false;
		}
		$cards = self::parseCards($cards);
		if ($assemId < 1 || $assemId > CardGuessConf::ASSEM_NUM || $num < 1 || $num > CardGuessConf::MAX_PER_ASSEM
			|| count($cards) != CardGuessConf::PICK || count(array_unique($cards)) != CardGuessConf::PICK
			|| min($cards) < 1 || max($cards) > CardGuessConf::CARD_NUM)
		{
			Logger::warning('cardguess bet: bad args assem:%d cards:%s num:%d', $assemId, $cards, $num);
			return false;
		}
		$aid = $st['cur'];
		$row = CardGuessDao::getBet($uid, $aid);
		if (empty($row))
		{
			$row = array('uid' => $uid, 'aid' => $aid, 'free_used' => 0, 'va_bets' => array(), 'rewarded' => 0);
		}
		$bets = (array)$row['va_bets'];
		$key = implode(',', $cards);
		if (isset($bets[$assemId]))
		{
			if (implode(',', self::parseCards($bets[$assemId]['cards'])) != $key)
			{
				Logger::warning('cardguess bet: assem %d already has other cards', $assemId);
				return false;
			}
			$times = intval($bets[$assemId]['times']) + $num;
		}
		else
		{
			if (count($bets) >= CardGuessConf::ASSEM_NUM)
			{
				Logger::warning('cardguess bet: all assemblies used');
				return false;
			}
			$times = $num;
		}
		if ($times > CardGuessConf::MAX_PER_ASSEM)
		{
			Logger::warning('cardguess bet: assem %d would have %d bets > %d', $assemId, $times,
				CardGuessConf::MAX_PER_ASSEM);
			return false;
		}
		$free = min(max(0, CardGuessConf::FREE - intval($row['free_used'])), $num);
		$gold = ($num - $free) * CardGuessConf::BET_GOLD;
		if ($gold > 0)
		{
			$user = EnUser::getUserObj($uid);
			if (!$user->subGold($gold))
			{
				Logger::warning('cardguess bet: not enough gold, need %d', $gold);
				return false;
			}
			$user->update();
		}
		$bets[$assemId] = array('cards' => $key, 'times' => $times);
		CardGuessDao::saveBet(array('uid' => $uid, 'aid' => $aid, 'free_used' => intval($row['free_used']) + $free,
			'va_bets' => $bets, 'rewarded' => 0, 'update_time' => $now));
		Logger::info('cardguess bet: aid:%d assem:%d cards:%s num:%d free:%d gold:%d', $aid, $assemId, $key, $num,
			$free, $gold);
		return 'ok';
	}

	public static function getWinCards($uid)
	{
		$now = Util::getTime();
		$st = self::state($now);
		if ($st === null)
		{
			return 'err';
		}
		if (!$st['last'])
		{
			return array('cardkey' => '', 'rank' => array());
		}
		$draw = self::ensureDrawn($st['last'], $now);
		self::claim($uid, $now);
		$key = self::parseCards($draw['cardkey']);
		$rank = array();
		foreach (self::betInfo(CardGuessDao::getBet($uid, $st['last'])) as $b)
		{
			$rank[$b[0]] = self::rank($key, self::parseCards($b[1]));
		}
		return array('cardkey' => $draw['cardkey'], 'rank' => $rank);
	}

	public static function getWinUsers($uid)
	{
		$st = self::state();
		if ($st === null)
		{
			return 'err';
		}
		if (!$st['last'])
		{
			return array();
		}
		$draw = self::ensureDrawn($st['last']);
		return array_values((array)$draw['va_winusers']);
	}

	/**
	 * Nội dung cardguess_activity.xml cho các kỳ từ ngày $from tới mốc $to (YmdHis hoặc timestamp):
	 * @betTime liệt kê từng kỳ "OPEN|DRAW", @seriesId bộ bài từng kỳ (cùng thứ tự). Client đọc dòng chứa giờ
	 * hiện tại (startTime < giờ < endTime) và tìm kỳ trong @betTime, nên danh sách phải phủ hết startTime..endTime.
	 */
	public static function clientXml($from, $to)
	{
		$first = self::at(ActivityMgr::toTime($from), CardGuessConf::OPEN);
		$end = ActivityMgr::toTime($to);
		// client chỉ hiện nút khi ngày mở server <= openNeedTime (server mở 2017): đặt bằng ngày đầu
		$gate = date('Ymd', $first) . '040000';
		$times = array();
		$series = array();
		for ($s = $first; self::drawTime($s) <= $end; $s = self::at($s + 129600, CardGuessConf::OPEN))
		{
			$times[] = date('YmdHis', $s) . '|' . date('YmdHis', self::drawTime($s));
			$series[] = self::series($s);
		}
		return "<root>\n  <cardguess_activity id=\"1\" startTime=\"" . date('YmdHis', $first)
			. '" endTime="' . date('YmdHis', $end) . '" openNeedTime="' . $gate
			. '" betTime="' . implode(',', $times) . '" betEndTime="' . CardGuessConf::BET_END_MIN
			. '" seriesId="' . implode('|', $series) . '" betGold="' . CardGuessConf::BET_GOLD . "\"/>\n</root>\n";
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
