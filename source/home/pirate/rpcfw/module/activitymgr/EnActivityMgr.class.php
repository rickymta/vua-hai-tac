<?php
/**
 * Hook hành động của người chơi cho các hoạt động sự kiện.
 *
 * Các module game gọi EnActivityMgr::on(<hành động>, <số lần>) (phần lớn qua EnFestival, vốn đã
 * được gọi đúng chỗ trong ra khơi, nấu ăn, đấu trường...). Hook chuyển cho Đại tác chiến NV
 * (taskfight) và Bảng Wanted (bounty). Lỗi trong hook chỉ ghi log, không làm hỏng hành động gốc.
 *
 * Mã 1..15 trùng với "type" trong task_activity_info.xml.
 */
class EnActivityMgr
{
	const SAIL = 1;			// ra khơi
	const COOK = 2;			// nấu ăn (nhà bếp sản xuất)
	const DAYTASK = 3;		// hoàn thành NV hàng ngày
	const SLAVE = 4;		// dạy thuộc hạ
	const REINFORCE = 5;	// cường hoá trang bị
	const ELITECOPY = 6;	// thách đấu PB tinh anh (逆袭副本)
	const ARENA = 7;		// chiến đấu đấu trường
	const ROB = 8;			// cướp tầm bảo
	const DONATE = 9;		// quyên góp công hội
	const ALLBLUE = 10;		// thu thập AllBlue
	const IMPELDOWN = 11;	// lĩnh thưởng Impel Down
	const RAPID = 12;		// tăng tốc (突飞) đồng đội
	const SMELTING = 13;	// chế đồ
	const WORSHIP = 14;		// tôn thờ hàng ngày
	const SPEND_GOLD = 15;	// tiêu vàng (num = số vàng)

	const ORDER = 101;		// đặt hàng (nhà bếp)
	const SALARY = 102;		// lĩnh tiền lương
	const EXPLORE = 103;	// tìm kiếm bảo thạch
	const ATKPORT = 104;	// tấn công cảng
	const RESOURCE = 105;	// chiếm mỏ
	const TALK = 106;		// hội đàm
	const TREASURE = 107;	// tầm bảo
	const GIFT_GOLD = 108;	// tặng vàng
	const ASTRO = 109;		// lĩnh chúc phúc tinh bàn

	private static $inHook = false;

	/**
	 * @param int $action	hằng số ở trên
	 * @param int $num		số lần (với SPEND_GOLD: số vàng)
	 * @param int $uid		mặc định: người chơi của phiên hiện tại
	 */
	public static function on($action, $num = 1, $uid = 0)
	{
		if ($num <= 0 || self::$inHook)
		{
			return;
		}
		if ($uid == 0)
		{
			$uid = RPCContext::getInstance()->getUid();
		}
		if (empty($uid))
		{
			return;
		}
		self::$inHook = true;
		try
		{
			TaskFightLogic::onAction($uid, $action, $num);
		}
		catch (Exception $e)
		{
			Logger::warning('activitymgr taskfight hook action:%d err:%s', $action, $e->getMessage());
		}
		try
		{
			BountyLogic::onAction($uid, $action, $num);
		}
		catch (Exception $e)
		{
			Logger::warning('activitymgr bounty hook action:%d err:%s', $action, $e->getMessage());
		}
		self::$inHook = false;
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
