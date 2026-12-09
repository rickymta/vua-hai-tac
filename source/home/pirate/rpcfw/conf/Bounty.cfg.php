<?php
/**
 * Điểm và phần thưởng Bảng Wanted Hải Tặc (bounty).
 * SINH TỰ ĐỘNG bởi docs/activities-events/gen_conf.py từ bounty_operation.xml, bounty_reward.xml (xmls.txt). Đừng sửa tay.
 */

class BountyConf
{
	/** id thao tác => điểm mỗi lần, điểm tối đa mỗi ngày, số vàng của 1 lần (thao tác tiêu vàng). */
	public static $OPERATIONS = array(
		1 => array('score' => 10, 'max' => 50000, 'gold' => 20),
		2 => array('score' => 25, 'max' => 20000, 'gold' => 0),
		3 => array('score' => 50, 'max' => 20000, 'gold' => 0),
		4 => array('score' => 15, 'max' => 1200, 'gold' => 0),
		5 => array('score' => 50, 'max' => 500, 'gold' => 0),
		6 => array('score' => 0, 'max' => 1000, 'gold' => 0),
		7 => array('score' => 20, 'max' => 200, 'gold' => 0),
		8 => array('score' => 20, 'max' => 2000, 'gold' => 0),
		9 => array('score' => 20, 'max' => 500, 'gold' => 0),
		10 => array('score' => 10, 'max' => 500, 'gold' => 0),
		11 => array('score' => 30, 'max' => 800, 'gold' => 0),
		12 => array('score' => 50, 'max' => 200, 'gold' => 0),
		13 => array('score' => 20, 'max' => 100, 'gold' => 0),
		14 => array('score' => 0, 'max' => 200, 'gold' => 0),
		15 => array('score' => 35, 'max' => 70, 'gold' => 0),
		16 => array('score' => 0, 'max' => 200, 'gold' => 0),
		17 => array('score' => 0, 'max' => 200, 'gold' => 0),
		18 => array('score' => 0, 'max' => 200, 'gold' => 0),
		19 => array('score' => 0, 'max' => 2000, 'gold' => 0),
		20 => array('score' => 0, 'max' => 2000, 'gold' => 0),
		22 => array('score' => 0, 'max' => 200, 'gold' => 0),
	);

	/** Phần thưởng xếp hạng khi kỳ HĐ kết thúc. */
	public static $RANK_REWARDS = array(
		array('top' => 1, 'bottom' => 1, 'items' => array(24000029 => 20, 24000026 => 20, 75176 => 1, 79109 => 2, 79108 => 2, 75178 => 1, 76012 => 10, 120047 => 10000, 70303 => 5, 50037 => 20, 70803 => 3)),
		array('top' => 2, 'bottom' => 2, 'items' => array(24000029 => 10, 24000026 => 10, 79108 => 1, 75178 => 1, 76012 => 5, 120047 => 5000, 70303 => 3, 50037 => 10, 70802 => 6)),
		array('top' => 3, 'bottom' => 3, 'items' => array(24000029 => 6, 24000026 => 6, 79108 => 1, 75178 => 1, 76012 => 3, 120047 => 3000, 70303 => 1, 50037 => 6, 70805 => 9)),
		array('top' => 4, 'bottom' => 5, 'items' => array(24000029 => 4, 24000026 => 4, 76012 => 2, 120047 => 2000, 70301 => 6, 50037 => 4, 70805 => 6)),
		array('top' => 6, 'bottom' => 10, 'items' => array(24000029 => 2, 24000026 => 2, 76012 => 1, 120047 => 1000, 70301 => 5, 50037 => 2, 70805 => 3)),
		array('top' => 11, 'bottom' => 20, 'items' => array(76011 => 8, 120047 => 800, 70301 => 4, 50014 => 20, 70807 => 24)),
		array('top' => 21, 'bottom' => 50, 'items' => array(76011 => 6, 120047 => 600, 70301 => 3, 50014 => 15, 70807 => 18)),
		array('top' => 51, 'bottom' => 100, 'items' => array(120047 => 400, 70301 => 2, 50014 => 10, 70807 => 12)),
		array('top' => 101, 'bottom' => 999, 'items' => array(120047 => 200, 70301 => 1, 50014 => 6, 70807 => 6)),
	);
}
