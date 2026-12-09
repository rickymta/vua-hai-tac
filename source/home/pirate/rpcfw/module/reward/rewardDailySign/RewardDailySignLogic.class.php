<?php
/***************************************************************************
 * 
 * Copyright (c) 2011 babeltime.com, Inc. All Rights Reserved
 * $Id: RewardSignLogic.class.php 27052 2012-09-12 08:52:01Z HongyuLan $
 * 
 **************************************************************************/

 /**
 * @file $HeadURL: svn://192.168.1.80:3698/C/tags/pirate/rpcfw/rpcfw_1-0-21-57/module/reward/rewardSign/RewardSignLogic.class.php $
 * @author $Author: HongyuLan $(lanhongyu@babeltime.com)
 * @date $Date: 2012-09-12 16:52:01 +0800 (三, 2012-09-12) $
 * @version $Revision: 27052 $
 * @brief 
 *  
 **/

class RewardDailySignLogic
{
	private static $arrField = array('uid', 'acc_sign_time', 'acc_fillsign_time', 'used_fill_sign_times', 'va_signInfo');
	
	const FILL_SIGN_GOLD = 50;   // vang moi lan bo sung (khop Signgold trong signDay.xml cua client)
	const FILL_SIGN_MAX = 31;    // so lan bo sung toi da trong mot su kien (SupplyTimes)

	/**
	 * Tim su kien diem danh dang dien ra trong btstore REWARD_SIGNDAY.
	 * @return array(id, data) hoac array(0, null) neu khong co su kien nao
	 */
	private static function getCurEvent()
	{
		$curTime = Util::getTime();
		foreach (btstore_get()->REWARD_SIGNDAY as $key => $value)
		{
			if ($curTime >= $value['begin'] && $curTime <= $value['end'])
			{
				return array($key, $value);
			}
		}
		return array(0, null);
	}

	public static function get($uid)
	{
		$info = self::get_($uid);
		list($eventId, $eventData) = self::getCurEvent();
		//Lan diem danh (thuong hoac bo sung) cuoi cung thuoc su kien truoc thi chuyen sang su kien moi
		$lastTime = max(intval($info['acc_sign_time']), intval($info['acc_fillsign_time']));
		if (!empty($eventData) && $lastTime > 0 && $lastTime < $eventData['begin'])
		{
			$newInfo = array();
			$newInfo['va_signInfo']['oldsign']=$info['va_signInfo']['sign'];
			$newInfo['va_signInfo']['sign']=array();
			$newInfo['va_signInfo']['oldreward']=$info['va_signInfo']['reward'];
			$newInfo['va_signInfo']['reward']=array();
			$newInfo['used_fill_sign_times']=0;
			$newInfo['acc_sign_time']=0;
			$newInfo['acc_fillsign_time']=0;
			RewardDailySignDao::update($uid, $newInfo);
			$info = $newInfo;
		}
		$arrRet['used_fill_sign_times'] = $info['used_fill_sign_times'];
		$arrRet['va_signInfo'] = $info['va_signInfo'];
		return $arrRet;
	}
	
	public static function get_($uid)
	{				
		$ret = RewardDailySignDao::get($uid, self::$arrField);
		if (empty($ret))
		{
			self::insertDefault($uid);
			$ret = RewardDailySignDao::get($uid, self::$arrField);
		}		
		
		return $ret;
	}
	
	private static function insertDefault($uid)
	{
		//这里设置默认值为最后一个
		$arrField = array('uid'=>$uid, 
			'acc_sign_time' => 0, 
			'acc_fillsign_time' => 0,
			'used_fill_sign_times' => 0,
			'va_signInfo'=> array('sign'=>array(), 'reward'=>array(), 'oldsign'=>array(), 'oldreward'=>array()));
		
		RewardDailySignDao::insert($uid, $arrField);
	}
	
	public static function dailySign($uid)
	{
		$info = self::get_($uid);
		if (!in_array(Util::todayDate(), $info['va_signInfo']['sign'])) {
			array_push($info['va_signInfo']['sign'], Util::todayDate());
			$info['acc_sign_time'] = Util::getTime();
			RewardDailySignDao::update($uid, $info);
		}
	}
	
	/**
	 * Diem danh bo sung mot ngay da qua trong su kien hien tai.
	 * @return string 'ok' neu thanh cong, 'err' neu ngay khong hop le / het luot / thieu vang
	 */
	public static function dailyFillSign($uid, $date)
	{
		$date = strval($date);
		list($eventId, $eventData) = self::getCurEvent();
		if (empty($eventData) || !preg_match('/^\d{8}$/', $date)
			|| !checkdate(intval(substr($date, 4, 2)), intval(substr($date, 6, 2)), intval(substr($date, 0, 4))))
		{
			Logger::warning('dailyFillSign uid:%d invalid date:%s or no event', $uid, $date);
			return 'err';
		}
		$firstDay = strftime('%Y%m%d', $eventData['begin'] - FrameworkConfig::FOUR_HOURS_SECOND);
		if (strcmp($date, $firstDay) < 0 || strcmp($date, Util::todayDate()) >= 0)
		{
			Logger::warning('dailyFillSign uid:%d date:%s out of event %d range [%s, today)', $uid, $date, $eventId, $firstDay);
			return 'err';
		}
		self::get($uid);	//chuyen su kien neu can
		$info = self::get_($uid);
		if (in_array($date, $info['va_signInfo']['sign']))
		{
			Logger::warning('dailyFillSign uid:%d date:%s already signed', $uid, $date);
			return 'err';
		}
		if ($info['used_fill_sign_times'] >= self::FILL_SIGN_MAX)
		{
			Logger::warning('dailyFillSign uid:%d no fill times left', $uid);
			return 'err';
		}
		$user = EnUser::getUserObj();
		if ($user->getGold() < self::FILL_SIGN_GOLD || !$user->subGold(self::FILL_SIGN_GOLD))
		{
			Logger::warning('dailyFillSign uid:%d not enough gold', $uid);
			return 'err';
		}
		$user->update();
		array_push($info['va_signInfo']['sign'], $date);
		$info['acc_fillsign_time'] = Util::getTime();
		$info['used_fill_sign_times']++;
		RewardDailySignDao::update($uid, $info);
		return 'ok';
	}
	
	/**
	 * Nhan thuong moc diem danh tich luy.
	 * @param int $event 1 = su kien truoc (oldsign/oldreward), 2 = su kien hien tai (sign/reward)
	 * @param int $step  moc so ngay (khoa trong signmenuprize)
	 * @return array phan thuong, hoac 'err' neu chua du ngay / da nhan / moc khong hop le
	 */
	public static function dailySignReward($uid, $event, $step)
	{
		$event = intval($event);
		$step = intval($step);
		list($eventId, $eventData) = self::getCurEvent();
		if (empty($eventData) || ($event != 1 && $event != 2))
		{
			Logger::warning('dailySignReward uid:%d invalid event:%d or no event', $uid, $event);
			return 'err';
		}
		if ($event == 1)
		{
			$rewardEventId = $eventId - 1;
			$signKey = 'oldsign';
			$rewardKey = 'oldreward';
		}
		else
		{
			$rewardEventId = $eventId;
			$signKey = 'sign';
			$rewardKey = 'reward';
		}
		$arrayDailySignGainInfo = btstore_get()->REWARD_SIGNDAY;
		if (!isset($arrayDailySignGainInfo[$rewardEventId]))
		{
			Logger::warning('dailySignReward uid:%d no config for event id %d', $uid, $rewardEventId);
			return 'err';
		}
		$reward = null;
		foreach ($arrayDailySignGainInfo[$rewardEventId]['signmenuprize'] as $key => $val)
		{
			if ($step == $key)
			{
				$reward = $val;
				break;
			}
		}
		if (empty($reward) || $step <= 0)
		{
			Logger::warning('dailySignReward uid:%d event id %d has no step %d', $uid, $rewardEventId, $step);
			return 'err';
		}

		self::get($uid);	//chuyen su kien neu can
		$info = self::get_($uid);
		$arrSign = isset($info['va_signInfo'][$signKey]) ? $info['va_signInfo'][$signKey] : array();
		$arrGot = isset($info['va_signInfo'][$rewardKey]) ? $info['va_signInfo'][$rewardKey] : array();
		if (isset($arrGot[$step]))
		{
			Logger::warning('dailySignReward uid:%d %s step %d already received', $uid, $rewardKey, $step);
			return 'err';
		}
		if (count($arrSign) < $step)
		{
			Logger::warning('dailySignReward uid:%d %s count %d < step %d', $uid, $signKey, count($arrSign), $step);
			return 'err';
		}

		//ghi da nhan truoc khi phat thuong de goi lap khong nhan duoc 2 lan
		$info['va_signInfo'][$rewardKey][$step] = $step;
		RewardDailySignDao::update($uid, $info);
		return RewardUtil::rewardById($uid, $reward);
	}

}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */