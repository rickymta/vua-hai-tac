<?php
class OutletDao
{
	const TBL_USER = 't_user_outlet';

	public static function getUser($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'va_purchased'))->from(self::TBL_USER)->where('uid', '=', $uid)->query();
		return empty($ret) ? array() : $ret[0]['va_purchased'];
	}

	public static function saveUser($uid, $purchased)
	{
		$data = new CData();
		$data->insertOrUpdate(self::TBL_USER)->values(array('uid' => $uid, 'va_purchased' => $purchased))->query();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
