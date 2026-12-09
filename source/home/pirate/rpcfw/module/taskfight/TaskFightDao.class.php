<?php
class TaskFightDao
{
	const TBL = 't_taskfight';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'aid', 'cur_day', 'cur_times', 'va_finished'))->from(self::TBL)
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
