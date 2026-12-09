<?php
class WeekCardDao
{
	const TBL = 't_weekcard';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'buy_time', 'reward_time', 'reward_num'))->from(self::TBL)
			->where('uid', '=', $uid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function save($uid, $row)
	{
		$row['uid'] = $uid;
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values($row)->query();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
