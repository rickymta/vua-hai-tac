<?php
/**
 * Thu thập thẻ bài (CardActivityModule.swf; festival.buyCard / getAreadyBuyInfo / sellCards).
 * Bộ thẻ lấy từ card_set.xml, lịch từ card_activity.xml của client: đổi ở đây thì đổi cả XML.
 *
 * Trang quản trị ghi đè 'sets' qua ActivityMgr::rewards('cardactivity', ...) với cùng dạng.
 */
class CardActivityConf
{
	/** Lịch mặc định = card_activity.xml (startTime / endTime). */
	const START = '20230821100000';
	const END = '20990822220000';

	/** Cấp mở (card_activity.xml @openLevel). */
	const LEVEL = 50;

	/** card_activity.xml @cardSetId: các bộ thẻ của đợt. */
	public static $ACTIVE_SETS = array(1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12);

	/**
	 * Cơ hội rơi 1 thẻ khi thắng một trận PB thường (phần vạn), như mô tả trong card_activity.xml.
	 * Thẻ rơi chọn đều trong mọi thẻ của các bộ đang mở.
	 */
	const DROP_RATE = 2000;

	/**
	 * id bộ => cards: tpl thẻ => giá bổ sung (vàng), max: số lần bổ sung mỗi kỳ, prize: id gói REWARD_ONLINE_LIB.
	 * Đổi thưởng cần đủ 1 lá mỗi thẻ của bộ (card_prize = số thẻ).
	 */
	public static $SETS = array(
		1 => array('max' => 4, 'prize' => 908,
			'cards' => array(2308001 => 20, 2308002 => 100, 2308003 => 30, 2308004 => 60, 2308005 => 50)),
		2 => array('max' => 8, 'prize' => 901,
			'cards' => array(2301001 => 150, 2301002 => 40, 2301003 => 50, 2301004 => 100, 2301005 => 100,
				2301006 => 70, 2301007 => 20, 2301008 => 10, 2301009 => 10)),
		3 => array('max' => 4, 'prize' => 902,
			'cards' => array(2302001 => 120, 2302002 => 100, 2302003 => 10, 2302004 => 40, 2302005 => 50,
				2302006 => 70, 2302007 => 10, 2302008 => 5)),
		4 => array('max' => 5, 'prize' => 903,
			'cards' => array(2303001 => 50, 2303002 => 80, 2303003 => 130, 2303004 => 20, 2303005 => 20, 2303006 => 10)),
		5 => array('max' => 2, 'prize' => 904,
			'cards' => array(2304001 => 60, 2304002 => 50, 2304003 => 30)),
		6 => array('max' => 6, 'prize' => 905,
			'cards' => array(2305001 => 10, 2305002 => 10, 2305003 => 15, 2305004 => 80, 2305005 => 100,
				2305006 => 70, 2305007 => 20)),
		7 => array('max' => 3, 'prize' => 906,
			'cards' => array(2306001 => 40, 2306002 => 30, 2306003 => 40, 2306004 => 50)),
		8 => array('max' => 4, 'prize' => 907,
			'cards' => array(2307001 => 80, 2307002 => 100, 2307003 => 70, 2307004 => 70, 2307005 => 50)),
		9 => array('max' => 8, 'prize' => 909,
			'cards' => array(2308101 => 180, 2308102 => 50, 2308103 => 60, 2308104 => 120, 2308105 => 120,
				2308106 => 80, 2308107 => 30, 2308108 => 20, 2308109 => 20)),
		10 => array('max' => 6, 'prize' => 910,
			'cards' => array(2308201 => 20, 2308202 => 150, 2308203 => 50, 2308204 => 25, 2308205 => 60,
				2308206 => 80, 2308207 => 30)),
		11 => array('max' => 2, 'prize' => 911,
			'cards' => array(2308301 => 100, 2308302 => 50, 2308303 => 200)),
		12 => array('max' => 4, 'prize' => 912,
			'cards' => array(2308401 => 150, 2308402 => 80, 2308403 => 60, 2308404 => 40, 2308405 => 20)),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
