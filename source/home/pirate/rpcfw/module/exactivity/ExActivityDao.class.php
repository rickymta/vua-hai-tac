<?php
class ExActivityDao
{
	const TBL = 't_exactivity';
	const TBL_BLESSING = 't_exactivity_blessing';

	public static function get($uid, $type)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'type', 'aid', 'day_time', 'day_num', 'total_num'))->from(self::TBL)
			->where('uid', '=', $uid)->where('type', '=', $type)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function save($uid, $type, $row)
	{
		$row['uid'] = $uid;
		$row['type'] = $type;
		$row['update_time'] = Util::getTime();
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values($row)->query();
	}

	public static function addBlessing($aid, $uid, $uname, $msg, $items)
	{
		$data = new CData();
		$data->insertOrUpdate(self::TBL_BLESSING)->values(array('uid' => $uid, 'time' => Util::getTime(),
			'aid' => $aid, 'uname' => $uname, 'msg' => $msg, 'va_items' => $items))->query();
	}

	/** $limit lời chúc mới nhất của kỳ $aid, mới nhất trước. */
	public static function blessings($aid, $limit)
	{
		$data = new CData();
		return $data->select(array('uid', 'time', 'uname', 'msg', 'va_items'))->from(self::TBL_BLESSING)
			->where('aid', '=', $aid)->orderBy('time', false)->limit(0, $limit)->query();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
