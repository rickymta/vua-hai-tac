<?php
/**
 * Cào trúng thưởng (lottery).
 * SINH TỰ ĐỘNG bởi docs/activities-events/gen_scratch.py từ XML client (xmls.txt). Đừng sửa tay.
 */

class LotteryConf
{
	/**
	 * Các đợt (guaguale.xml). card_cost: vàng mỗi lần đổi thẻ; gold_point: điểm phúc lợi mỗi vàng;
	 * free_card: lượt đổi thẻ miễn phí mỗi ngày; max_card: lượt đổi bằng vàng tối đa mỗi ngày;
	 * min/max: khoảng số; prize: [vật phẩm, số, trọng số] (vật phẩm 0 = không trúng);
	 * show: [vật phẩm, số, trọng số] hiện ở ô thưởng khi không trúng.
	 */
	public static $ROUNDS = array(
		array(
			'id' => 1,
			'open' => '20200430100000',
			'end' => '20990506235959',
			'card_cost' => 80,
			'gold_point' => 1,
			'free_card' => 3,
			'max_card' => 10000,
			'min' => 0,
			'max' => 50,
			'level' => 70,
			'prize' => array(
				array(1100823, 1, 250),
				array(121452, 1, 250),
				array(121451, 1, 5200),
				array(70903, 1, 5556),
				array(73012, 1, 5556),
				array(121102, 1, 3334),
				array(121202, 1, 2500),
				array(121302, 1, 1667),
				array(121402, 1, 1112),
				array(121101, 3, 11112),
				array(121201, 2, 12500),
				array(121301, 1, 16667),
				array(121401, 1, 11112),
				array(120088, 1, 4457),
				array(129101, 1, 2000),
				array(73006, 1, 1112),
				array(121454, 1, 10417),
				array(70730, 1, 20000),
				array(70727, 1, 13334),
				array(70302, 1, 667),
				array(70016, 1, 3334),
				array(70018, 1, 1429),
				array(70010, 1, 500),
				array(70011, 1, 223),
				array(70013, 1, 20),
				array(0, 0, 125000),
			),
			'show' => array(
				array(1100823, 1, 10),
				array(121452, 1, 10),
				array(121451, 1, 40),
				array(70903, 1, 40),
				array(73011, 1, 40),
				array(121101, 8, 24),
				array(121201, 5, 20),
				array(121301, 4, 24),
				array(121401, 3, 27),
				array(121102, 1, 90),
				array(121202, 1, 90),
				array(121302, 1, 90),
				array(121402, 1, 90),
				array(120088, 1, 100),
				array(129101, 1, 50),
				array(73006, 1, 80),
				array(121454, 3, 29),
				array(70302, 1, 40),
				array(70018, 1, 16),
				array(70010, 1, 40),
				array(70011, 1, 80),
				array(70013, 1, 5),
			),
		),
	);

	/** Đổi điểm phúc lợi (guaguale_shop.xml): id => item, num, point (điểm mỗi lần), level, limit (0 = không giới hạn). */
	public static $SHOP = array(
		1 => array('item' => 121451, 'num' => 1, 'point' => 625, 'level' => 0, 'limit' => 0),
		2 => array('item' => 73012, 'num' => 1, 'point' => 110, 'level' => 0, 'limit' => 0),
		3 => array('item' => 70902, 'num' => 1, 'point' => 360, 'level' => 0, 'limit' => 0),
		4 => array('item' => 120047, 'num' => 200, 'point' => 540, 'level' => 0, 'limit' => 0),
		5 => array('item' => 73006, 'num' => 1, 'point' => 540, 'level' => 0, 'limit' => 0),
		6 => array('item' => 50014, 'num' => 1, 'point' => 500, 'level' => 0, 'limit' => 0),
		7 => array('item' => 70738, 'num' => 1, 'point' => 300, 'level' => 0, 'limit' => 0),
		8 => array('item' => 70804, 'num' => 1, 'point' => 150, 'level' => 0, 'limit' => 0),
		9 => array('item' => 70200, 'num' => 1, 'point' => 120, 'level' => 0, 'limit' => 0),
		10 => array('item' => 70736, 'num' => 1, 'point' => 120, 'level' => 0, 'limit' => 0),
		11 => array('item' => 70727, 'num' => 1, 'point' => 75, 'level' => 0, 'limit' => 0),
		12 => array('item' => 121101, 'num' => 1, 'point' => 20, 'level' => 0, 'limit' => 0),
		13 => array('item' => 121201, 'num' => 1, 'point' => 25, 'level' => 0, 'limit' => 0),
		14 => array('item' => 121301, 'num' => 1, 'point' => 35, 'level' => 0, 'limit' => 0),
		15 => array('item' => 121401, 'num' => 1, 'point' => 55, 'level' => 0, 'limit' => 0),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
