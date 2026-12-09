<?php
/**
 * Bảng nhiệm vụ Đại tác chiến NV (taskfight).
 * SINH TỰ ĐỘNG bởi docs/activities-events/gen_conf.py từ task_activity_info.xml (xmls.txt). Đừng sửa tay.
 */

class TaskFightConf
{
	/** reward: 1 Beri, 2 C.tích, 3 vàng, 4 vật phẩm. type: kiểu hành động (EnActivityMgr::*). */
	public static $TASKS = array(
		1 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(73002 => 1), 'type' => 1),
		2 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70806 => 2), 'type' => 6),
		3 => array('gold_cost' => 200, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(71006 => 10), 'type' => 3),
		4 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(76013 => 1), 'type' => 8),
		5 => array('gold_cost' => 10, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 25, 'item' => array(), 'type' => 15),
		6 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(60143 => 1), 'type' => 1),
		7 => array('gold_cost' => 250, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(50036 => 1), 'type' => 10),
		8 => array('gold_cost' => 300, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(120088 => 10), 'type' => 2),
		9 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70528 => 1), 'type' => 12),
		10 => array('gold_cost' => 25, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 50, 'item' => array(), 'type' => 15),
		11 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(76013 => 1), 'type' => 1),
		12 => array('gold_cost' => 400, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70304 => 1), 'type' => 11),
		13 => array('gold_cost' => 60, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(120047 => 1000), 'type' => 4),
		14 => array('gold_cost' => 50, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(60143 => 1), 'type' => 5),
		15 => array('gold_cost' => 50, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 100, 'item' => array(), 'type' => 15),
		16 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(50036 => 1), 'type' => 1),
		17 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(120088 => 10), 'type' => 6),
		18 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70732 => 1), 'type' => 8),
		19 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(71016 => 1), 'type' => 13),
		20 => array('gold_cost' => 75, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 150, 'item' => array(), 'type' => 15),
		21 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70722 => 1), 'type' => 1),
		22 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(60024 => 20), 'type' => 7),
		23 => array('gold_cost' => 375, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(60143 => 1), 'type' => 10),
		24 => array('gold_cost' => 300, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(120018 => 15), 'type' => 2),
		25 => array('gold_cost' => 100, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 200, 'item' => array(), 'type' => 15),
		26 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70529 => 1), 'type' => 1),
		27 => array('gold_cost' => 100, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(50036 => 2), 'type' => 6),
		28 => array('gold_cost' => 150, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70803 => 1), 'type' => 8),
		29 => array('gold_cost' => 300, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70307 => 1), 'type' => 2),
		30 => array('gold_cost' => 150, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 300, 'item' => array(), 'type' => 15),
		1000 => array('gold_cost' => 50, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(50036 => 1), 'type' => 1),
		1001 => array('gold_cost' => 50, 'reward' => 4, 'belly' => 0, 'experience' => 0, 'gold' => 0, 'item' => array(70806 => 2), 'type' => 2),
		1002 => array('gold_cost' => 20, 'reward' => 3, 'belly' => 0, 'experience' => 0, 'gold' => 50, 'item' => array(), 'type' => 15),
	);
}
