<?php
class CardGuessDao
{
	const TBL_BET = 't_cardguess_bet';
	const TBL_DRAW = 't_cardguess_draw';

	private static $BET_FIELDS = array('uid', 'aid', 'free_used', 'va_bets', 'rewarded', 'update_time');

	/** Lượt đặt của $uid trong kỳ $aid (array() nếu chưa đặt). */
	public static function getBet($uid, $aid)
	{
		$data = new CData();
		$ret = $data->select(self::$BET_FIELDS)->from(self::TBL_BET)
			->where('uid', '=', $uid)->where('aid', '=', $aid)->query();
		return empty($ret) ? array() : $ret[0];
	}

	/** Mọi lượt đặt của kỳ $aid. */
	public static function getBetsOfPeriod($aid)
	{
		$data = new CData();
		$ret = $data->select(self::$BET_FIELDS)->from(self::TBL_BET)->where('aid', '=', $aid)
			->noCache()->query();
		return is_array($ret) ? $ret : array();
	}

	/** Các kỳ $uid đã đặt mà chưa nhận thưởng. */
	public static function getUnrewarded($uid)
	{
		$data = new CData();
		$ret = $data->select(self::$BET_FIELDS)->from(self::TBL_BET)
			->where('uid', '=', $uid)->where('rewarded', '=', 0)->query();
		return is_array($ret) ? $ret : array();
	}

	public static function saveBet($row)
	{
		$data = new CData();
		$data->insertOrUpdate(self::TBL_BET)->values($row)->query();
	}

	public static function setRewarded($uid, $aid)
	{
		$data = new CData();
		$data->update(self::TBL_BET)->set(array('rewarded' => 1))
			->where('uid', '=', $uid)->where('aid', '=', $aid)->query();
	}

	/** Kết quả mở thưởng của kỳ $aid (array() nếu chưa mở). */
	public static function getDraw($aid)
	{
		$data = new CData();
		$ret = $data->select(array('aid', 'cardkey', 'draw_time', 'va_winusers'))->from(self::TBL_DRAW)
			->where('aid', '=', $aid)->noCache()->query();
		return empty($ret) ? array() : $ret[0];
	}

	/** Ghi kết quả mở thưởng; true nếu request này là người ghi (chỉ một request thắng nhờ khoá chính). */
	public static function insertDraw($row)
	{
		$data = new CData();
		$ret = $data->insertIgnore(self::TBL_DRAW)->values($row)->query();
		return isset($ret['affected_rows']) && $ret['affected_rows'] > 0;
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
