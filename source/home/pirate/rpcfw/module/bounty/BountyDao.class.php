<?php
class BountyDao
{
	const TBL = 't_bounty';

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'aid', 'point', 'exchanged', 'va_today'))->from(self::TBL)
			->where('uid', '=', $uid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	public static function save($uid, $row)
	{
		$row['uid'] = $uid;
		$data = new CData();
		$data->insertOrUpdate(self::TBL)->values($row)->query();
	}

	/** Bảng xếp hạng của kỳ $aid. */
	public static function top($aid, $offset, $limit)
	{
		$data = new CData();
		return $data->select(array('uid', 'point'))->from(self::TBL)->where('aid', '=', $aid)
			->where('point', '>', 0)->orderBy('point', false)->orderBy('update_time', true)
			->limit($offset, $limit)->query();
	}

	/** Số người có điểm cao hơn $point trong kỳ $aid. */
	public static function countAbove($aid, $point)
	{
		$data = new CData();
		$ret = $data->selectCount()->from(self::TBL)->where('aid', '=', $aid)
			->where('point', '>', $point)->query();
		return empty($ret) ? 0 : intval($ret[0]['count']);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
