<?php
/**
 * Rừng Tinh Linh: bảng t_elves_system (một dòng mỗi người chơi).
 * Bản gốc không có file này; viết lại cho bản offline (xem docs/elves-system/README.md).
 */
class ElvesSystemDao
{
	const TBL = 't_elves_system';

	public static $FIELDS = array('uid', 'forest_slots', 'cave_slots', 'normal_feed_date', 'normal_feed_times',
			'gold_feed_date', 'gold_feed_times', 'va_elvesinfo');

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(self::$FIELDS)->from(self::TBL)->where('uid', '=', $uid)->query();
		return empty($ret) ? false : $ret[0];
	}

	public static function insert($arrField)
	{
		$data = new CData();
		$data->insertInto(self::TBL)->values($arrField)->query();
	}

	public static function update($uid, $arrField)
	{
		unset($arrField['uid']);
		$data = new CData();
		$data->update(self::TBL)->set($arrField)->where('uid', '=', $uid)->query();
	}
}
