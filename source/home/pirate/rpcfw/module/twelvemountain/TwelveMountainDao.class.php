<?php
/**
 * Khiêu chiến cuối cùng: bảng t_twelvemountain (DDL ở docs/twelve-mountain/t_twelvemountain.sql).
 * Bản gốc không có file này; viết lại cho bản offline.
 */
class TwelveMountainDao
{
	const TBL = 't_twelvemountain';

	public static $FIELDS = array('uid', 'challenge_num_rest', 'challenge_num_bought', 'reset_num_rest',
			'current_star_num', 'score', 'max_level', 'refresh_time', 'va_info');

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
