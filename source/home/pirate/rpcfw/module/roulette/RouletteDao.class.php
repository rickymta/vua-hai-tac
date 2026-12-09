<?php

class RouletteDao
{
	const tblName = 't_exp_roulette';	// doc/t_exp_roulette.sql (2026-12-07)
	const tblOld = 't_roulette';		// bang cu, chi doc

	private static $arrField = array('uid', 'free_times', 'gold_times', 'areaid', 'refresh_time');

	public static function get($uid)
	{
		$data = new CData();
		$ret = $data->select(self::$arrField)->from(self::tblName)->where('uid', '=', $uid)->query();
		if (!empty($ret))
		{
			return $ret[0];
		}
		return array();
	}

	public static function getOld($uid)
	{
		$data = new CData();
		$ret = $data->select(array('uid', 'areaid'))->from(self::tblOld)->where('uid', '=', $uid)->query();
		if (!empty($ret))
		{
			return $ret[0];
		}
		return array();
	}

	public static function insert($uid, $arrField)
	{
		$arrField['uid'] = $uid;
		$data = new CData();
		$data->insertInto(self::tblName)->values($arrField)->query();
	}

	public static function update($uid, $values)
	{
		$data = new CData();
		$data->update(self::tblName)->set($values)->where('uid', '=', $uid)->query();
	}
}
