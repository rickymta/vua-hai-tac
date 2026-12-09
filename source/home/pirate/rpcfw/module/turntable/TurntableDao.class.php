<?php
class TurntableDao
{
	const TBL_USER = 't_turntable';
	const TBL_POND = 't_turntable_pond';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'aid', 'day', 'free_roll', 'free_refresh', 'gold_roll', 'gold_refresh',
			'last_prior', 'last_minor', 'va_wheel'))->from(self::TBL_USER)->where('uid', '=', $uid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function save($uid, $row)
	{
		$row['uid'] = $uid;
		$row['update_time'] = Util::getTime();
		$data = new CData();
		$data->insertOrUpdate(self::TBL_USER)->values($row)->query();
	}

	/** Hũ Beri của kỳ $aid: array(belly, va_winners) hoặc array() nếu chưa có. */
	public static function getPond($aid)
	{
		$data = new CData();
		$ret = $data->select(array('aid', 'belly', 'va_winners'))->from(self::TBL_POND)
			->where('aid', '=', $aid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function savePond($aid, $belly, $winners)
	{
		$data = new CData();
		$data->insertOrUpdate(self::TBL_POND)->values(array('aid' => $aid, 'belly' => $belly,
			'va_winners' => $winners, 'update_time' => Util::getTime()))->query();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
