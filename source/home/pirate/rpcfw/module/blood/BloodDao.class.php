<?php
/**
 * Huyết chiến đến cùng: bảng t_blood (thành tích, kho sao, lần lĩnh).
 * Bản gốc không có file này; viết lại cho bản offline (xem docs/blood-battle/README.md).
 */
class BloodDao
{
	const TBL = 't_blood';

	public static $FIELDS = array('uid', 'max_lv', 'max_star', 'max_time', 'cur_star', 'receive_count',
			'buy_receive_count', 'refresh_time', 'va_blood');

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

	/** Bảng xếp hạng: max_lv giảm dần, max_star giảm dần. */
	public static function getRank($offset, $limit)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'max_lv', 'max_star', 'max_time'))->from(self::TBL)
			->where(array('max_lv', '>', 0))
			->orderBy('max_lv', false)->orderBy('max_star', false)->orderBy('max_time', true)
			->limit($offset, $limit)->query();
		return empty($ret) ? array() : $ret;
	}

	public static function getRankCount()
	{
		$data = new CData();
		$ret = $data->selectcount()->from(self::TBL)->where(array('max_lv', '>', 0))->query();
		return empty($ret) ? 0 : intval($ret[0]['count']);
	}

	/** Số người xếp trên $info (để tính hạng của mình). */
	public static function countAbove($info)
	{
		$data = new CData();
		$ret = $data->selectcount()->from(self::TBL)->where(array('max_lv', '>', $info['max_lv']))->query();
		$n = empty($ret) ? 0 : intval($ret[0]['count']);
		$data = new CData();
		$ret = $data->selectcount()->from(self::TBL)->where(array('max_lv', '=', $info['max_lv']))
			->where(array('max_star', '>', $info['max_star']))->query();
		$n += empty($ret) ? 0 : intval($ret[0]['count']);
		return $n;
	}
}
