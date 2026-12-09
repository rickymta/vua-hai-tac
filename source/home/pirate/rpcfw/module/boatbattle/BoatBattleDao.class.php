<?php
/**
 * Tiến công hải quân: bảng t_boatbattle (thành tích, điểm, lượt, đội hình).
 * Bản gốc không có file này; viết lại cho bản offline (xem docs/boat-battle/README.md).
 */
class BoatBattleDao
{
	const TBL = 't_boatbattle';

	public static $FIELDS = array('uid', 'best_passed', 'best_score', 'total_point', 'left_score', 'left_times',
			'buy_times', 'week_score', 'refresh_time', 'va_boat');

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

	/** Bảng xếp hạng tuần: week_score giảm dần (chỉ bản ghi đã làm mới trong tuần này). */
	public static function getWeekRank($minRefresh, $offset, $limit)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'week_score'))->from(self::TBL)
			->where(array('week_score', '>', 0))->where(array('refresh_time', '>=', $minRefresh))
			->orderBy('week_score', false)->orderBy('uid', true)
			->limit($offset, $limit)->query();
		return empty($ret) ? array() : $ret;
	}

	public static function getWeekRankCount($minRefresh)
	{
		$data = new CData();
		$ret = $data->selectcount()->from(self::TBL)->where(array('week_score', '>', 0))
			->where(array('refresh_time', '>=', $minRefresh))->query();
		return empty($ret) ? 0 : intval($ret[0]['count']);
	}

	public static function countAbove($minRefresh, $score)
	{
		$data = new CData();
		$ret = $data->selectcount()->from(self::TBL)->where(array('week_score', '>', $score))
			->where(array('refresh_time', '>=', $minRefresh))->query();
		return empty($ret) ? 0 : intval($ret[0]['count']);
	}
}
