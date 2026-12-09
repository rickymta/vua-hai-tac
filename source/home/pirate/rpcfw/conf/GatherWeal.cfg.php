<?php
/**
 * Thu thập lời chúc (gatherweal): bảng đổi lấy từ collection_rewards.xml của client.
 * Đổi ở đây thì phải đổi cả collection_rewards.xml (client tự vẽ danh sách và kiểm tra đủ chữ).
 *
 * Trang quản trị ghi đè cả bảng qua ActivityMgr::rewards('gatherweal', ...) với cùng dạng:
 *   id => array('need' => array(tpl => số), 'reward' => array(tpl => số))
 */
class GatherWealConf
{
	/** Lịch mặc định = collection_words.xml (opentime / endtime). */
	const START = '20230207100000';
	const END = '20990214235959';

	/** Cấp tối thiểu (collection_words.xml @Level). */
	const LEVEL = 1;

	/** Số lần đổi tối đa của một lần bấm "Đổi hết" (chặn vòng lặp quá dài). */
	const MAX_BATCH = 999;

	public static $REWARDS = array(
		1 => array('need' => array(129213 => 1, 129214 => 1, 129215 => 1, 129216 => 1), 'reward' => array(50065 => 1)),
		2 => array('need' => array(129209 => 1, 129210 => 1, 129211 => 1, 129212 => 1), 'reward' => array(50066 => 1)),
		3 => array('need' => array(129201 => 1, 129202 => 1, 129203 => 1, 129204 => 1), 'reward' => array(50067 => 1)),
		4 => array('need' => array(129201 => 1, 129202 => 1, 129205 => 1, 129206 => 1), 'reward' => array(50068 => 1)),
		5 => array('need' => array(129201 => 1, 129202 => 1, 129207 => 1, 129208 => 1), 'reward' => array(50069 => 1)),
		6 => array('need' => array(129205 => 1, 129206 => 1, 129207 => 1, 129208 => 1), 'reward' => array(50070 => 1)),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
