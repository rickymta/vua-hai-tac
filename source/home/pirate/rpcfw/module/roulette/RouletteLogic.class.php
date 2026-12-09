<?php
/**
 * Vong quay kinh nghiem (client: ExperiencePlate.swf, XML: roulette.xml, vip.xml@rouletteTimes).
 * 2026-12-07: viet lai. Ban cu chep tu Vong quay danh vong:
 *  - batch() khi so lan < so lan mien phi tinh 500 * (num - freecount) < 0 -> subGold nem 'sys', client treo;
 *  - so lan 10 mien phi / 100 vang co dinh, khong lam moi theo ngay (53 nguoi choi da ket o 0/0 vinh vien),
 *    khong theo vip.xml; count tinyint unsigned am -> loi DB sau khi da tru vang;
 *  - start() khong chan het luot / dang co ket qua chua linh; recieveExp() khi areaid = 0 van tru vang.
 * Trang thai moi luu o bang t_exp_roulette (module/roulette/doc/t_exp_roulette.sql); bang cu t_roulette
 * chi con duoc doc mot lan de mang theo ket qua chua linh (areaid).
 */
class RouletteLogic
{
	const START_TIME = '20171001100000';	// roulette.xml startTime
	const END_TIME = '20991001100000';		// roulette.xml closeTime (dong thu 2)
	const GOLD = 500;						// roulette.xml gold: vang moi lan quay khi het luot mien phi
	const EXP_BASE = 2;						// expBase
	const EXP_ADD = 130;					// expAdd
	const BATCH_MAX = 100;

	// addTime: he so kinh nghiem cua 8 o (areaid 1..8)
	private static $ADD_TIME = array(50, 60, 70, 80, 90, 100, 110, 120);
	// timesGold: boi so (type) => vang them khi linh
	private static $TIMES_GOLD = array(10000 => 0, 20000 => 900, 30000 => 1800, 40000 => 2400);
	// vip.xml rouletteTimes = "mien phi|so lan vang" moi ngay, theo cap VIP
	private static $VIP_TIMES = array(
		0 => array(0, 10), 1 => array(1, 10), 2 => array(1, 10), 3 => array(1, 10), 4 => array(1, 10),
		5 => array(1, 15), 6 => array(1, 15), 7 => array(1, 15), 8 => array(1, 15),
		9 => array(1, 20), 10 => array(1, 20), 11 => array(1, 20), 12 => array(1, 20),
	);

	private static function vipTimes($vip)
	{
		$vip = max(0, min(intval($vip), count(self::$VIP_TIMES) - 1));
		return self::$VIP_TIMES[$vip];
	}

	private static function checkOpen()
	{
		$now = Util::getTime();
		// Lịch do ActivityMgr quyết định (trang admin "Hoạt động"); hằng số là mặc định.
		if (ActivityMgr::window('roulette', self::START_TIME, self::END_TIME, $now) === null)

		{
			Logger::warning('roulette: not open');
			throw new Exception('fake');
		}
	}

	/** doc trang thai; moi ngay (4h) dat lai luot mien phi theo VIP va so lan vang da dung */
	private static function load($uid, $user)
	{
		$info = RouletteDao::get($uid);
		$now = Util::getTime();
		$times = self::vipTimes($user->getVip());
		if (empty($info))
		{
			$old = RouletteDao::getOld($uid);
			$info = array('free_times' => $times[0], 'gold_times' => 0,
					'areaid' => empty($old) ? 0 : intval($old['areaid']), 'refresh_time' => $now);
			RouletteDao::insert($uid, $info);
			return $info;
		}
		if (!Util::isSameDay($info['refresh_time']))
		{
			$info['free_times'] = $times[0];
			$info['gold_times'] = 0;
			$info['refresh_time'] = $now;
			RouletteDao::update($uid, array('free_times' => $info['free_times'], 'gold_times' => 0,
					'refresh_time' => $now));
		}
		return $info;
	}

	private static function isMaxLevel($user)
	{
		return $user->getMasterHeroLevel() >= $user->getMasterHeroObj()->getMaxLevel();
	}

	/** truong client doc: freecount, count (so lan vang con lai), areaid, usefree, reachmaxlevel */
	private static function view($info, $user)
	{
		$times = self::vipTimes($user->getVip());
		return array(
				'freecount' => intval($info['free_times']),
				'count' => max(0, $times[1] - intval($info['gold_times'])),
				'areaid' => intval($info['areaid']),
				// usefree = false: client luon kiem tra du vang truoc khi linh boi so (server luon thu timesGold)
				'usefree' => false,
				'reachmaxlevel' => self::isMaxLevel($user),
		);
	}

	/** kinh nghiem 1 o (boi so 1) = (cap nhan vat chinh + expAdd) * expBase * addTime[o] */
	private static function baseExp($user, $areaid)
	{
		return ($user->getMasterHeroLevel() + self::EXP_ADD) * self::EXP_BASE * self::$ADD_TIME[$areaid - 1];
	}

	private static function checkType($type)
	{
		$type = intval($type);
		if (!isset(self::$TIMES_GOLD[$type]))
		{
			Logger::warning('roulette: invalid type:%d', $type);
			throw new Exception('fake');
		}
		return $type;
	}

	public static function getInitInfo($uid)
	{
		self::checkOpen();
		$user = EnUser::getUserObj($uid);
		$info = self::load($uid, $user);
		return self::view($info, $user);
	}

	public static function start($uid)
	{
		self::checkOpen();
		$user = EnUser::getUserObj($uid);
		$info = self::load($uid, $user);
		if (intval($info['areaid']) > 0)
		{
			Logger::warning('roulette: areaid:%d not recieved yet', $info['areaid']);
			throw new Exception('fake');
		}
		if (self::isMaxLevel($user))
		{
			Logger::warning('roulette: max level');
			throw new Exception('fake');
		}
		$times = self::vipTimes($user->getVip());
		$costGold = 0;
		if (intval($info['free_times']) > 0)
		{
			$info['free_times'] = intval($info['free_times']) - 1;
		}
		else
		{
			if (intval($info['gold_times']) >= $times[1])
			{
				Logger::warning('roulette: no times left, gold_times:%d', $info['gold_times']);
				throw new Exception('fake');
			}
			$costGold = self::GOLD;
			if (!$user->subGold($costGold))
			{
				Logger::warning('roulette: gold not enough need:%d', $costGold);
				throw new Exception('fake');
			}
			$info['gold_times'] = intval($info['gold_times']) + 1;
			$user->update();
		}
		$info['areaid'] = mt_rand(1, count(self::$ADD_TIME));
		RouletteDao::update($uid, array('free_times' => $info['free_times'], 'gold_times' => $info['gold_times'],
				'areaid' => $info['areaid']));
		Logger::info('roulette.start uid:%d areaid:%d costgold:%d', $uid, $info['areaid'], $costGold);

		$ret = self::view($info, $user);
		$ret['costgold'] = $costGold;
		return $ret;
	}

	public static function recieveExp($uid, $type)
	{
		self::checkOpen();
		$type = self::checkType($type);
		$user = EnUser::getUserObj($uid);
		$info = self::load($uid, $user);
		$areaid = intval($info['areaid']);
		if ($areaid < 1 || $areaid > count(self::$ADD_TIME))
		{
			Logger::warning('roulette: nothing to recieve, areaid:%d', $areaid);
			throw new Exception('fake');
		}
		$costGold = self::$TIMES_GOLD[$type];
		if ($costGold > 0 && !$user->subGold($costGold))
		{
			Logger::warning('roulette: gold not enough need:%d', $costGold);
			throw new Exception('fake');
		}
		$exp = intval(self::baseExp($user, $areaid) * $type / 10000);
		$user->addExp($exp);
		$user->update();
		$info['areaid'] = 0;
		RouletteDao::update($uid, array('areaid' => 0));
		Logger::info('roulette.recieveExp uid:%d areaid:%d type:%d exp:%d costgold:%d',
				$uid, $areaid, $type, $exp, $costGold);

		$ret = self::view($info, $user);
		$ret['exp'] = $exp;
		$ret['costgold'] = $costGold;
		$ret['cur_exp'] = $user->getMasterHeroObj()->getExp();
		$ret['curuserlevel'] = $user->getMasterHeroLevel();
		return $ret;
	}

	/** quay nhieu lan va linh ngay voi boi so $type; dung luot mien phi truoc */
	public static function batch($uid, $type, $num)
	{
		self::checkOpen();
		$type = self::checkType($type);
		$num = intval($num);
		if ($num <= 0 || $num > self::BATCH_MAX)
		{
			Logger::warning('roulette: invalid num:%d', $num);
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj($uid);
		if (self::isMaxLevel($user))
		{
			Logger::warning('roulette: max level');
			throw new Exception('fake');
		}
		$info = self::load($uid, $user);
		$times = self::vipTimes($user->getVip());
		$useFree = min($num, intval($info['free_times']));
		$useGold = $num - $useFree;
		if ($useGold > $times[1] - intval($info['gold_times']))
		{
			Logger::warning('roulette: times not enough num:%d free:%d gold_times:%d', $num,
					$info['free_times'], $info['gold_times']);
			throw new Exception('fake');
		}
		$costGold = $useGold * self::GOLD + $num * self::$TIMES_GOLD[$type];
		if ($costGold > 0 && !$user->subGold($costGold))
		{
			Logger::warning('roulette: gold not enough need:%d', $costGold);
			throw new Exception('fake');
		}
		$exp = 0;
		for ($i = 0; $i < $num; $i++)
		{
			$exp += self::baseExp($user, mt_rand(1, count(self::$ADD_TIME)));
		}
		$exp = intval($exp * $type / 10000);
		$user->addExp($exp);
		$user->update();
		$info['free_times'] = intval($info['free_times']) - $useFree;
		$info['gold_times'] = intval($info['gold_times']) + $useGold;
		RouletteDao::update($uid, array('free_times' => $info['free_times'], 'gold_times' => $info['gold_times']));
		Logger::info('roulette.batch uid:%d type:%d num:%d free:%d gold:%d exp:%d costgold:%d',
				$uid, $type, $num, $useFree, $useGold, $exp, $costGold);

		$ret = self::view($info, $user);
		$ret['exp'] = $exp;
		$ret['costgold'] = $costGold;
		$ret['cur_exp'] = $user->getMasterHeroObj()->getExp();
		$ret['curuserlevel'] = $user->getMasterHeroLevel();
		return $ret;
	}
}
