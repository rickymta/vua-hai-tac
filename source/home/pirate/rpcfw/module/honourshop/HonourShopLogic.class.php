<?php
/***************************************************************************
 * 
 * Copyright (c) 2010 babeltime.com, Inc. All Rights Reserved
 * $Id: HonourShopLogic.class.php 36559 2013-01-21 12:28:10Z ZhichaoJiang $
 * 
 **************************************************************************/

 /**
 * @file $HeadURL: svn://192.168.1.80:3698/C/tags/pirate/rpcfw/rpcfw_1-0-21-57/module/honourshop/HonourShopLogic.class.php $
 * @author $Author: ZhichaoJiang $(jiangzhichao@babeltime.com)
 * @date $Date: 2013-01-21 20:28:10 +0800 (一, 2013-01-21) $
 * @version $Revision: 36559 $
 * @brief 
 *  
 **/
class HonourShopLogic
{
	/**
	 * 
	 * 获取用户信息
	 * @param int $uid						用户UID
	 * @return array 'honourpoint'			荣誉积分
	 */
	public static function honourInfo($uid)
	{
		Logger::debug('HonourShop::honourInfo start.');
		// 取得该用户荣誉信息
		$honourInfo = MyHonourShop::getInstance()->getHonourInfo();
		
		Logger::debug('HonourShop::honourInfo end.');
		return array('honourpoint' => $honourInfo['honour_point'],
					 'exiteminfo' => $honourInfo['va_exchange_item_info']['iteminfo']);
	}

	/**
	 * 
	 * 兑换荣誉装备
	 * @param int $uid						用户UID
	 * @param int $exItemId					兑换物品模板id
	 * @return array 'ret'					结果信息
	 * 				 'items'				背包信息
	 */
	public static function exItemByHonour($uid, $exItemId, $num)
	{
		Logger::debug('HonourShop::exItemByHonour start.');
		$exItemId = intval($exItemId);
		$num = intval($num);
		if($exItemId <= 0 || $num <= 0)
		{
			// num <= 0 would make the cost negative and add points
			Logger::fatal('Err para:exItemId %s num %s.', $exItemId, $num);
			throw new Exception('fake');
		}
		$mHonourShopAry = btstore_get()->HONOURSHOP->toArray();
		if(!isset($mHonourShopAry[$exItemId]))
		{
			Logger::fatal('Err para:exItemId %s is not exist in conf.', $exItemId);
			throw new Exception('fake');
		}
		$honourItemInfo = $mHonourShopAry[$exItemId];
		// 取得该用户荣誉信息
		$honourInfo = MyHonourShop::getInstance()->getHonourInfo();
		$ret = self::checkExchange($honourInfo, $honourItemInfo, $exItemId, $num);
		if($ret != 'ok')
		{
			return array('ret' => $ret);
		}
		// Put every item in the bag before taking points: a full bag costs nothing
		$itemTempLateId = $honourItemInfo['itemTempLateId'];
		$itemIdAry = ItemManager::getInstance()->addItem($itemTempLateId, $honourItemInfo['itemTempLateNum']*$num);
		if(EMPTY($itemIdAry))
		{
			Logger::fatal('honourshop: can not create item %s x %s.', $itemTempLateId, $honourItemInfo['itemTempLateNum']*$num);
			return array('ret' => 'err');
		}
		$bagObj = BagManager::getInstance()->getBag();
		if($bagObj->addItems($itemIdAry, FALSE) == FALSE)
		{
			$bagObj->rollback();
			return array('ret' => 'noBag');
		}
		// 减积分, 更新兑换次数
		MyHonourShop::getInstance()->mondifyHonourPoint($honourItemInfo['consumeHonour']*$num, FALSE);
		MyHonourShop::getInstance()->mondifyItemInfo($exItemId, $num);
		MyHonourShop::getInstance()->save();
		$bagInfo = $bagObj->update();
		if($itemTempLateId != 60014)
		{
			ChatTemplate::sendHonourExItem(EnUser::getUserObj()->getTemplateUserInfo(), $itemIdAry[0]);
		}
		Logger::info('honourshop: uid %s exchanged id %s x %s, item %s, cost %s.', $uid, $exItemId, $num,
					 $itemTempLateId, $honourItemInfo['consumeHonour']*$num);
		Logger::debug('HonourShop::exItemByHonour end.');
		return array('ret' => 'ok',
					 'items' => $bagInfo);
	}
	private static function checkExchange($honourInfo, $honourItemInfo, $exItemId, $num)
	{
		Logger::debug('the honourItemInfo is %s.', $honourItemInfo);
		// 用户荣誉积分检查
		$userHonourPoint = $honourInfo['honour_point'];
		if($userHonourPoint < $honourItemInfo['consumeHonour']*$num)
		{
			Logger::debug('the point of user is not enough. point %s.', $userHonourPoint);
			return 'noPoint';
		}
		// 用户声望检查
		$userObj = EnUser::getUserObj();
		if($userObj->getPrestige() < $honourItemInfo['needPrestige']*$num)
		{
			return 'noPrestige';
		}
		// 用户等级检查
		if($userObj->getLevel() < $honourItemInfo['needLevel'])
		{
			return 'noLevel';
		}
		// 用户物品兑换次数检查 (exItemTimes 0 = unlimited)
		if($honourItemInfo['exItemTimes'] != 0)
		{
			$exTimes = 0;
			if(!EMPTY($honourInfo['va_exchange_item_info']['iteminfo'][$exItemId]))
			{
				$exTimes = $honourInfo['va_exchange_item_info']['iteminfo'][$exItemId];
			}
			if($exTimes + $num > $honourItemInfo['exItemTimes'])
			{
				return 'noExTimes';
			}
		}
		return 'ok';
	}

	/**
	 * 
	 * 增加荣誉积分
	 * @param int $uid						用户UID
	 * @return int $honourPoint				荣誉积分
	 */
	public static function addHonourPoint($uid, $honourPoint)
	{
		Logger::debug('HonourShop::addHonourPoint start.');
		$point = intval($honourPoint);
		if($point <= 0)
		{
			return 'pointiszero';
		}
		if(EMPTY($uid))
		{
			return 'noUser';
		}
	    Logger::debug('HonourShop::addHonourPoint end.');
		return self::modifyHonourPoint($uid, $honourPoint);
	}
	public static function modifyHonourPoint($uid, $honourPoint)
	{
		// 增加积分
		$honourInfo = HonourShopDao::getHonourInfo($uid);
	    if ($honourInfo === false)
	    {
	        // 初始化人信息
	        $honourInfo = HonourShopDao::addNewHonourInfo($uid, $honourPoint);
	    }
	    else 
	    {
	    	$honourInfo['honour_point'] = $honourInfo['honour_point'] + $honourPoint;
	        HonourShopDao::updateHonourInfo($uid, $honourInfo);
	    }
	    // 荣誉积分检测
	    self::chectPoint($uid, $honourInfo, $honourPoint);
	    return 'ok';
	}
	private static function chectPoint($uid, $honourInfo, $honourPoint)
	{
	    if (!Util::isSameDay($honourInfo['add_honour_point_time']))
	    {
	        $honourInfo['daily_honour_point'] = $honourPoint;
	    }
	    else 
	    {
	        $honourInfo['daily_honour_point'] += $honourPoint;
	    }
	    $honourInfo['add_honour_point_time'] = Util::getTime();
	    HonourShopDao::updateHonourInfo($uid, $honourInfo);
	    if($honourInfo['daily_honour_point'] >= 1500)
	    {
	        Logger::warning('the honour point of user is too much, please check the user. uid:[%s]', $uid);
	    }
	    RPCContext::getInstance()->setSession('honourshop.list', $honourInfo);
	}
        
	/**
	 * 
	 * 获取当前用户荣誉积分
	 * @param int $uid						用户UID
	 * @return int $honourPoint				荣誉积分
	 */
	public static function getUserHonourPoint()
	{
		Logger::debug('HonourShop::getUserHonourPoint start.');
		$userInfo = MyHonourShop::getInstance()->getHonourInfo();
		Logger::debug('HonourShop::getUserHonourPoint end.');
		return $userInfo['honour_point'];
	}
	
	/**
	 * 
	 * 增加荣誉积分(异步执行,扔到用户线程上执行)
	 * @param int $uid						用户UID
	 * @return int $honourPoint				荣誉积分
	 */
	public static function addFinallyHonourPoint($uid, $honourPoint)
	{
		Logger::debug('HonourShop::addHonourPoint start.');
		$point = intval($honourPoint);
		if($point <= 0)
		{
			return 'pointiszero';
		}
		if(EMPTY($uid))
		{
			return 'noUser';
		}
		Logger::info('the user %s get honour point is %d.', $uid, $honourPoint);
		RPCContext::getInstance()->executeTask($uid, 
		                                       'honourshop.modifyHonourPoint',
		                                       array($uid, $honourPoint));	
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */