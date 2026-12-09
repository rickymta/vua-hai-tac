<?php
class ScratchCardDao
{
	const TBL = 't_scratchcard';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'aid', 'day', 'times', 'refresh_time', 'va_board'))->from(self::TBL)
			->where('uid', '=', $uid)->query();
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
