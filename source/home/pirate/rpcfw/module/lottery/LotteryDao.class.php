<?php
class LotteryDao
{
	const TBL = 't_lottery';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'aid', 'day', 'free_used', 'gold_used', 'point', 'va_card', 'va_shop'))
			->from(self::TBL)->where('uid', '=', $uid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function save($uid, $row)
	{
		$row['uid'] = $uid;
		$row['update_time'] = Util::getTime();
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values($row)->query();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
