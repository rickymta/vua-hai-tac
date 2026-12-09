<?php
/**
 * Vui đoán thẻ bài (ModuleCardLucky.swf; cardguess.*).
 *
 * Mỗi ngày một kỳ: đặt cược từ OPEN tới DRAW - BET_END_MIN phút, mở thưởng lúc DRAW. Mỗi kỳ dùng một bộ bài
 * (cardguess_series.xml) theo thứ tự SERIES, luân phiên theo ngày. cardguess_activity.xml của client phải liệt
 * kê đúng các kỳ này (@betTime, @seriesId): sinh bằng CardGuessLogic::clientRow() / docs/activities-events/b3-cards.md.
 *
 * Trang quản trị ghi đè bảng thưởng qua ActivityMgr::rewards('cardguess', ...) với cùng dạng $REWARDS.
 */
class CardGuessConf
{
	/** Lịch mặc định = cardguess_activity.xml (startTime / endTime). */
	const START = '20261201100000';
	const END = '20281231220000';

	/** Giờ bắt đầu đặt và giờ mở thưởng mỗi ngày (His). */
	const OPEN = '100000';
	const DRAW = '220000';

	/** Ngừng đặt trước giờ mở thưởng (phút) = @betEndTime. */
	const BET_END_MIN = 10;

	/** Vàng mỗi lượt đặt = @betGold. */
	const BET_GOLD = 20;

	/** Lượt miễn phí mỗi kỳ và số lượt tối đa mỗi tổ hợp (vip.xml @cardguessTimes = "1|50" ở mọi cấp VIP). */
	const FREE = 1;
	const MAX_PER_ASSEM = 50;

	/** Số tổ hợp mỗi kỳ, số thẻ của bộ, số thẻ mỗi tổ hợp. */
	const ASSEM_NUM = 3;
	const CARD_NUM = 10;
	const PICK = 3;

	/** Bộ bài luân phiên theo ngày (cardguess_series.xml id). */
	public static $SERIES = array(1, 2);

	/**
	 * Thưởng mỗi lượt đặt theo hạng (cardguess_reward.xml, prizeid_1..5 = 101..105):
	 * 0 đặc biệt (đúng cả thứ tự), 1 hạng 1 (đủ 3 thẻ), 2 hạng 2 (2 thẻ), 3 hạng 3 (1 thẻ), 4 tham gia.
	 * Nhân với số lượt đã đặt của tổ hợp. belly/experience là mức cho mỗi cấp nhân vật chính (nhân thêm cấp,
	 * giống client hiển thị); gold/prestige/execution giữ nguyên. item: "tpl|số,tpl|số" (gửi thư).
	 * Đổi bảng này thì sửa cả cardguess_reward.xml cho client hiện đúng.
	 */
	public static $REWARDS = array(
		0 => array('gold' => 1000, 'belly' => 1000000, 'prestige' => 200, 'item' => ''),
		1 => array('gold' => 100, 'belly' => 300000, 'prestige' => 50, 'item' => ''),
		2 => array('belly' => 100000, 'prestige' => 20, 'item' => ''),
		3 => array('belly' => 50000, 'item' => ''),
		4 => array('belly' => 20000, 'item' => ''),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
