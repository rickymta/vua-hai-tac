<?php

/**
 * Vui vẻ Online (nút "Quà online", client SummerHolidayOnlineModule, XML summer_online_prize.xml).
 * Thưởng theo thời gian online cộng dồn trong ngày; "Nhận toàn bộ" trả vàng để nhận ngay các mốc còn lại.
 *
 * VHT (2026-12-09): bản gốc đọc btstore REWARD_SUMMER (hết hạn 25/09/2024, chỉ thứ 6/7/CN), trong khi XML
 * client mở mỗi ngày tới 2099, nên client hiện nút nhưng server trả 'no' và cửa sổ trống. Bản gốc cũng không
 * kiểm tra thời gian khi nhận, không làm mới theo ngày và không có hook đăng nhập/đăng xuất.
 * Nay cấu hình lấy theo XML client (self::$CFG), lịch vẫn do ActivityMgr ('holidays') quyết định.
 *
 * Bảng t_reward_summerholidays, một dòng (uid, id = GIFT_ID):
 *   begin_time  đầu phiên online đang mở (0 = đang offline)
 *   end_time    lúc đăng xuất gần nhất (đánh dấu ngày của dữ liệu; 0 khi đang online)
 *   accumulate_time  giây online đã đóng phiên trong ngày
 *   va_rewardInfo    chỉ số các mốc đã nhận trong ngày (0..4)
 */
class RewardHolidaysLogic
{
	const GIFT_ID = 1;
	const SESSION_KEY = 'reward.holidays';
	// Bù lệch đồng hồ giữa bộ đếm của client và server (giây).
	const GRACE = 5;

	/** Giống summer_online_prize.xml id="1" của client. prize: id trong REWARD_ONLINE_LIB. */
	private static $CFG = array(
		'start' => '2017-10-28 00:00:01',
		'end' => '2099-11-28 23:59:59',
		'weekdays' => array(1, 2, 3, 4, 5, 6, 7),
		'time' => array(600, 1200, 1800, 2400, 3600),
		'prize' => array(806, 807, 808, 809, 810),
		'allGold' => array(10000, 8000, 6000, 4000, 2000),
	);

	private static $arrField = array(
	'uid',
	'id',
	'begin_time',
	'end_time',
	'accumulate_time',
	'va_rewardInfo',
	);

	/** id đang chạy, hoặc null nếu hoạt động đóng (lịch ActivityMgr hoặc thứ trong tuần). */
	public static function getValidGiftId()
	{
		$curTime = Util::getTime();
		$week = Util::getTodayWeek();
		if ($week == 0)
		{
			$week = 7;
		}
		if (ActivityMgr::window('holidays', strtotime(self::$CFG['start']), strtotime(self::$CFG['end']), $curTime) === null
			|| !in_array($week, self::$CFG['weekdays']))
		{
			return null;
		}
		return self::GIFT_ID;
	}

	/** Đầu "ngày" chứa $t; ngày mới bắt đầu lúc 4h giờ máy chủ như các hoạt động hằng ngày khác. */
	private static function dayStart($t)
	{
		$off = FrameworkConfig::FOUR_HOURS_SECOND;
		return strtotime(date('Y-m-d', $t - $off)) + $off;
	}

	/**
	 * Dữ liệu thuộc ngày trước thì xoá giờ online và các mốc đã nhận.
	 * $online: phiên này đang mở liên tục (lấy từ session) nên tính từ đầu ngày; ngược lại tính từ bây giờ.
	 */
	private static function rollDay(&$g, $now, $online)
	{
		$today = self::dayStart($now);
		if (max($g['begin_time'], $g['end_time']) >= $today)
		{
			return false;
		}
		$g['accumulate_time'] = 0;
		$g['va_rewardInfo'] = array();
		$g['end_time'] = 0;
		$g['begin_time'] = $online && $g['begin_time'] != 0 ? $today : $now;
		return true;
	}

	/** Giây online đã cộng dồn trong ngày, tính cả phiên đang mở. */
	private static function cumulative($g, $now)
	{
		return $g['accumulate_time'] + ($g['begin_time'] != 0 ? max(0, $now - $g['begin_time']) : 0);
	}

	/** Số mốc thời gian đã đạt. */
	private static function reached($g, $now)
	{
		$cum = self::cumulative($g, $now) + self::GRACE;
		$n = 0;
		foreach (self::$CFG['time'] as $sec)
		{
			if ($cum >= $sec)
			{
				$n++;
			}
		}
		return $n;
	}

	public static function getHolidaysInfo()
	{
		$uid = RPCContext::getInstance()->getUid();
		$id = self::getValidGiftId();
		if ($id === null)
		{
			return null;
		}
		$now = Util::getTime();

		$arrGift = RPCContext::getInstance()->getSession(self::SESSION_KEY);
		if ($arrGift !== null && $arrGift['id'] == $id)
		{
			if (self::rollDay($arrGift, $now, true))
			{
				RewardHolidaysDao::update($uid, $id, $arrGift);
				RPCContext::getInstance()->setSession(self::SESSION_KEY, $arrGift);
			}
			return $arrGift;
		}

		$arrGift = RewardHolidaysDao::get($uid, $id, self::$arrField);
		if (empty($arrGift))
		{
			$arrGift = self::insertDefault($uid, $id);
		}
		else
		{
			if (!is_array($arrGift['va_rewardInfo']))
			{
				$arrGift['va_rewardInfo'] = array();
			}
			if (!self::rollDay($arrGift, $now, false))
			{
				if ($arrGift['begin_time'] != 0 && $arrGift['end_time'] != 0)
				{
					// Dữ liệu sửa tay: coi như phiên [begin, end] đã đóng.
					$arrGift['accumulate_time'] += max(0, $arrGift['end_time'] - max($arrGift['begin_time'], self::dayStart($now)));
					$arrGift['begin_time'] = $now;
					$arrGift['end_time'] = 0;
				}
				else if ($arrGift['begin_time'] == 0)
				{
					// Đăng xuất bình thường: bắt đầu phiên mới.
					$arrGift['begin_time'] = $now;
					$arrGift['end_time'] = 0;
				}
				// begin != 0, end == 0: phiên trước chưa đóng (mất session): tiếp tục tính như bản gốc.
			}
			RewardHolidaysDao::update($uid, $id, $arrGift);
		}

		RPCContext::getInstance()->setSession(self::SESSION_KEY, $arrGift);
		return $arrGift;
	}

	public static function holidaysReward($uid, $step)
	{
		$arrGift = self::getHolidaysInfo();
		if (empty($arrGift))
		{
			Logger::warning('fail to get gift, no holiday gift is running');
			throw new Exception('fake');
		}

		$step = intval($step);
		if (!isset(self::$CFG['prize'][$step]))
		{
			Logger::warning('fail to get gift, invalid step %d', $step);
			throw new Exception('fake');
		}
		if (in_array($step, $arrGift['va_rewardInfo']))
		{
			Logger::warning('fail to get gift, rewarded');
			throw new Exception('fake');
		}
		$now = Util::getTime();
		if (self::reached($arrGift, $now) <= $step)
		{
			Logger::warning('fail to get gift %d, online %d s < %d s', $step,
				self::cumulative($arrGift, $now), self::$CFG['time'][$step]);
			throw new Exception('fake');
		}

		$reward = RewardUtil::rewardById($uid, self::$CFG['prize'][$step], true);

		$arrGift['va_rewardInfo'][] = $step;
		RPCContext::getInstance()->setSession(self::SESSION_KEY, $arrGift);
		RewardHolidaysDao::update($uid, $arrGift['id'], $arrGift);
		Logger::info('holidays online gift: uid:%d step:%d prize:%d', $uid, $step, self::$CFG['prize'][$step]);
		return $reward;
	}

	/**
	 * "Nhận toàn bộ": nhận mọi mốc chưa nhận. Giá theo số mốc thời gian đã đạt, như client
	 * (allGold[đã đạt]; đạt đủ cả 5 mốc thì miễn phí).
	 */
	public static function allHolidaysReward($uid)
	{
		$arrGift = self::getHolidaysInfo();
		if (empty($arrGift))
		{
			Logger::warning('fail to get all gifts, no holiday gift is running');
			throw new Exception('fake');
		}
		$left = array();
		foreach (self::$CFG['prize'] as $key => $rewardId)
		{
			if (!in_array($key, $arrGift['va_rewardInfo']))
			{
				$left[$key] = $rewardId;
			}
		}
		if (empty($left))
		{
			Logger::warning('fail to get all gifts, all rewarded');
			throw new Exception('fake');
		}

		$reached = self::reached($arrGift, Util::getTime());
		$cost = isset(self::$CFG['allGold'][$reached]) ? self::$CFG['allGold'][$reached] : 0;
		if ($cost > 0)
		{
			$user = EnUser::getUserObj($uid);
			if (!$user->subGold($cost))
			{
				Logger::warning('fail to get all gifts, gold not enough for %d', $cost);
				throw new Exception('fake');
			}
			$user->update();
		}

		$reward = array();
		foreach ($left as $key => $rewardId)
		{
			$reward[] = RewardUtil::rewardById($uid, $rewardId, true);
			$arrGift['va_rewardInfo'][] = $key;
		}
		RPCContext::getInstance()->setSession(self::SESSION_KEY, $arrGift);
		RewardHolidaysDao::update($uid, $arrGift['id'], $arrGift);
		Logger::info('holidays online gift all: uid:%d cost:%d steps:%s', $uid, $cost, implode(',', array_keys($left)));
		return $reward;
	}

	// Người chơi đăng xuất: đóng phiên. Đọc thẳng session để vẫn đóng được khi hoạt động vừa bị tắt.
	public static function logoff()
	{
		$arrGift = RPCContext::getInstance()->getSession(self::SESSION_KEY);
		if (empty($arrGift) || $arrGift['begin_time'] == 0)
		{
			return;
		}
		$now = Util::getTime();
		self::rollDay($arrGift, $now, true);
		$arrGift['accumulate_time'] = self::cumulative($arrGift, $now);
		$arrGift['begin_time'] = 0;
		$arrGift['end_time'] = $now;
		RewardHolidaysDao::update($arrGift['uid'], $arrGift['id'], $arrGift);
		RPCContext::getInstance()->setSession(self::SESSION_KEY, $arrGift);
	}

	// Người chơi đăng nhập: mở phiên.
	public static function login()
	{
		self::getHolidaysInfo();
	}

	private static function insertDefault($uid, $id)
	{
		$arrField = array(
		'uid'=>$uid,
		'id'=>$id,
		'begin_time'=>Util::getTime(),
		'end_time'=>0,
		'accumulate_time'=>0,
		'va_rewardInfo'=>array(),
		);
		RewardHolidaysDao::insert($uid, $id, $arrField);
		return $arrField;
	}
}
