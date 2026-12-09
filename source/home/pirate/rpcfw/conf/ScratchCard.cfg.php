<?php
/**
 * H.tặc cào trúng thưởng (scratchcard).
 * SINH TỰ ĐỘNG bởi docs/activities-events/gen_scratch.py từ XML client (xmls.txt). Đừng sửa tay.
 */

class ScratchCardConf
{
	/**
	 * Các đợt (Scratch.xml). open/end: mốc của dòng XML; refresh: giờ làm mới bảng thưởng (His);
	 * item: thẻ cào; cost[nhóm]: số thẻ cho lần cào thứ 1..5 của nhóm; types[nhóm][ô]: loại thưởng (type);
	 * max: số lần cào tối đa mỗi ngày; gold: số vàng thay 1 thẻ; level: cấp tối thiểu.
	 */
	public static $ROUNDS = array(
		array(
			'id' => 1,
			'open' => '20190213100000',
			'end' => '20990227200000',
			'refresh' => array('100000', '200000'),
			'item' => 120043,
			'cost' => array(
				array(10, 11, 12, 13, 14),
				array(20, 21, 22, 23, 24),
				array(100, 101, 102, 103, 104),
			),
			'types' => array(
				array(1, 2, 3, 4, 5),
				array(6, 7, 8, 9, 10),
				array(11, 12, 13, 14, 15),
			),
			'max' => 500,
			'gold' => 2,
			'level' => 50,
		),
	);

	/** id => type, item, num, refresh (trọng số khi làm mới), drop (trọng số khi cào) (Scratch_reward.xml). */
	public static $REWARDS = array(
		1 => array('type' => 1, 'item' => 200009, 'num' => 1, 'refresh' => 100, 'drop' => 200),
		2 => array('type' => 1, 'item' => 120025, 'num' => 2, 'refresh' => 120, 'drop' => 300),
		3 => array('type' => 1, 'item' => 120018, 'num' => 2, 'refresh' => 140, 'drop' => 240),
		4 => array('type' => 1, 'item' => 60086, 'num' => 1, 'refresh' => 160, 'drop' => 180),
		5 => array('type' => 1, 'item' => 60053, 'num' => 3, 'refresh' => 180, 'drop' => 230),
		6 => array('type' => 1, 'item' => 120017, 'num' => 3, 'refresh' => 200, 'drop' => 310),
		7 => array('type' => 1, 'item' => 121402, 'num' => 2, 'refresh' => 220, 'drop' => 220),
		8 => array('type' => 1, 'item' => 70802, 'num' => 1, 'refresh' => 100, 'drop' => 300),
		9 => array('type' => 2, 'item' => 120402, 'num' => 2, 'refresh' => 120, 'drop' => 200),
		10 => array('type' => 2, 'item' => 120013, 'num' => 3, 'refresh' => 140, 'drop' => 300),
		11 => array('type' => 2, 'item' => 120017, 'num' => 4, 'refresh' => 160, 'drop' => 240),
		12 => array('type' => 2, 'item' => 60097, 'num' => 1, 'refresh' => 180, 'drop' => 180),
		13 => array('type' => 2, 'item' => 50013, 'num' => 2, 'refresh' => 200, 'drop' => 230),
		14 => array('type' => 2, 'item' => 120502, 'num' => 3, 'refresh' => 220, 'drop' => 310),
		15 => array('type' => 3, 'item' => 120014, 'num' => 4, 'refresh' => 100, 'drop' => 220),
		16 => array('type' => 3, 'item' => 121302, 'num' => 1, 'refresh' => 120, 'drop' => 300),
		17 => array('type' => 3, 'item' => 60098, 'num' => 2, 'refresh' => 100, 'drop' => 200),
		18 => array('type' => 3, 'item' => 60030, 'num' => 3, 'refresh' => 120, 'drop' => 300),
		19 => array('type' => 4, 'item' => 120021, 'num' => 4, 'refresh' => 100, 'drop' => 240),
		20 => array('type' => 4, 'item' => 121202, 'num' => 1, 'refresh' => 120, 'drop' => 180),
		21 => array('type' => 4, 'item' => 120102, 'num' => 2, 'refresh' => 140, 'drop' => 230),
		22 => array('type' => 5, 'item' => 120018, 'num' => 3, 'refresh' => 160, 'drop' => 310),
		23 => array('type' => 5, 'item' => 120017, 'num' => 4, 'refresh' => 180, 'drop' => 220),
		24 => array('type' => 5, 'item' => 50022, 'num' => 5, 'refresh' => 200, 'drop' => 300),
		25 => array('type' => 6, 'item' => 121102, 'num' => 1, 'refresh' => 220, 'drop' => 200),
		26 => array('type' => 6, 'item' => 120202, 'num' => 2, 'refresh' => 100, 'drop' => 300),
		27 => array('type' => 6, 'item' => 120022, 'num' => 3, 'refresh' => 120, 'drop' => 240),
		28 => array('type' => 7, 'item' => 120010, 'num' => 4, 'refresh' => 140, 'drop' => 180),
		29 => array('type' => 7, 'item' => 50013, 'num' => 5, 'refresh' => 160, 'drop' => 230),
		30 => array('type' => 8, 'item' => 50023, 'num' => 1, 'refresh' => 180, 'drop' => 310),
		31 => array('type' => 8, 'item' => 120023, 'num' => 2, 'refresh' => 200, 'drop' => 220),
		32 => array('type' => 8, 'item' => 120019, 'num' => 3, 'refresh' => 220, 'drop' => 300),
		33 => array('type' => 9, 'item' => 120302, 'num' => 4, 'refresh' => 100, 'drop' => 200),
		34 => array('type' => 9, 'item' => 120039, 'num' => 5, 'refresh' => 120, 'drop' => 300),
		35 => array('type' => 10, 'item' => 129100, 'num' => 6, 'refresh' => 100, 'drop' => 240),
		36 => array('type' => 10, 'item' => 50024, 'num' => 1, 'refresh' => 120, 'drop' => 180),
		37 => array('type' => 11, 'item' => 60109, 'num' => 2, 'refresh' => 100, 'drop' => 230),
		38 => array('type' => 11, 'item' => 120024, 'num' => 3, 'refresh' => 120, 'drop' => 310),
		39 => array('type' => 11, 'item' => 120014, 'num' => 4, 'refresh' => 140, 'drop' => 220),
		40 => array('type' => 12, 'item' => 76009, 'num' => 1, 'refresh' => 160, 'drop' => 300),
		41 => array('type' => 12, 'item' => 71006, 'num' => 2, 'refresh' => 180, 'drop' => 200),
		42 => array('type' => 13, 'item' => 60110, 'num' => 3, 'refresh' => 200, 'drop' => 300),
		43 => array('type' => 14, 'item' => 200009, 'num' => 4, 'refresh' => 220, 'drop' => 240),
		44 => array('type' => 14, 'item' => 120025, 'num' => 1, 'refresh' => 100, 'drop' => 180),
		45 => array('type' => 15, 'item' => 120018, 'num' => 2, 'refresh' => 120, 'drop' => 230),
		46 => array('type' => 15, 'item' => 70802, 'num' => 3, 'refresh' => 140, 'drop' => 310),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
