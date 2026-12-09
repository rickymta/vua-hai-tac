<?php

class RollPrestigeLogic
{
	private static $arrField = array('freecount', 'count', 'areaid');
	
	private static function insertDefault($uid)
	{
		RollPrestigeDao::insert($uid, array(
			'freecount' => 10,
			'count' => 100,
			'areaid' => 0,
			));
	}		
	
	public static function getInitInfo($uid)
	{
		// Lịch do ActivityMgr quyết định (trang admin "Hoạt động"); mọi thao tác đều đi qua hàm này.
		if (ActivityMgr::window('rollprestige') === null)
		{
			Logger::warning('rollprestige: not open');
			throw new Exception('fake');
		}
		$ret = RollPrestigeDao::get($uid, self::$arrField);

		if (empty($ret))
		{			
			self::insertDefault($uid);
			$ret = RollPrestigeDao::get($uid, self::$arrField);
		}
		return $ret;
	}
	
	public static function start($uid)
	{
		$info = self::getInitInfo($uid);
		if ($info['freecount']==0 && $info['count']==0)
		{
			Logger::warning('rollprestige start: no times left');
			throw new Exception('fake');
		}
		if ($info['freecount']==0)
		{
			$costgold = 500;
			$user = EnUser::getInstance();
			if (!$user->subGold($costgold))
			{
				Logger::warning('rollprestige start: gold not enough');
				throw new Exception('fake');
			}
			$user->update();
			$info['count']--;
			$ret['costgold'] = $costgold;
		} else
		{
			$info['freecount']--;
			$ret['costgold'] = 0;
		}
		$info['areaid'] = rand(1,8);
		RollPrestigeDao::update($uid, $info);
		$ret = array_merge($info, $ret);
		return $ret;
	}
	
	public static function batch($uid, $type, $num)
	{
		$info = self::getInitInfo($uid);
		
		if ($info['freecount']==0 && $info['count']==0)
		{
			$ret['prestige'] = 0;
			$ret['costgold'] = 0;
			$ret = array_merge($info, $ret);
			return $ret;
		}		
		
		// FIX 2026-12-07: so luot it hon luot mien phi lam $costgold am -> subGold nem 'sys'.
		$timesGoldConf = array(10000=>0,20000=>900,30000=>1800,40000=>2500);
		$num = intval($num);
		$type = intval($type);
		if ($num <= 0 || !isset($timesGoldConf[$type]))
		{
			Logger::warning('rollprestige batch: invalid param type:%d num:%d', $type, $num);
			throw new Exception('fake');
		}
		$useFree = min($num, $info['freecount']);
		$usePaid = $num - $useFree;
		if ($usePaid > $info['count'])
		{
			Logger::warning('rollprestige batch: not enough times num:%d free:%d count:%d', $num, $info['freecount'], $info['count']);
			throw new Exception('fake');
		}
		$costgold = 500 * $usePaid;
		$info['freecount'] -= $useFree;
		$info['count'] -= $usePaid;
		
		$prestige = array(150,160,180,200,230,260,300,400);
		$timesGold = array(10000=>0,20000=>900,30000=>1800,40000=>2500);
		
		$sumPrestige = $sumGold = 0;
		$multiples = floor($type/10000);
		for ($i=1; $i<=$num; $i++)
		{
			$areaid = rand(0,7);
			$sumPrestige += $prestige[$areaid];
			$sumGold += $timesGold[$type];
		}
		
		$retPrestige = $sumPrestige * $multiples;
		$retCostGold = $timesGold[$type] * $num + $costgold;
		
		$user = EnUser::getInstance();
		if ($retCostGold > 0 && !$user->subGold($retCostGold))
		{
			Logger::warning('rollprestige batch: gold not enough, need:%d', $retCostGold);
			throw new Exception('fake');
		}
		$user->addPrestige($retPrestige);
		$user->update();
		
		$ret['prestige'] = $retPrestige;
		$ret['costgold'] = $retCostGold;
				
		RollPrestigeDao::update($uid, $info);
		
		$ret = array_merge($info, $ret);
		return $ret;
	}
	
	public static function recievePrestige($uid, $type)
	{
		$info = self::getInitInfo($uid);
		
		$prestige = array(150,160,180,200,230,260,300,400);
		$timesGold = array(10000=>0,20000=>900,30000=>1800,40000=>2500);
		$type = intval($type);
		if ($info['areaid'] < 1 || $info['areaid'] > 8 || !isset($timesGold[$type]))
		{
			Logger::warning('rollprestige recieve: invalid areaid:%d type:%d', $info['areaid'], $type);
			throw new Exception('fake');
		}
		
		$user = EnUser::getInstance();
		if ($timesGold[$type] > 0 && !$user->subGold($timesGold[$type]))
		{
			Logger::warning('rollprestige recieve: gold not enough');
			throw new Exception('fake');
		}
		$user->addPrestige($prestige[$info['areaid']-1] * $type / 10000);
		$user->update();
		
		$ret['prestige'] = $prestige[$info['areaid']-1] * $type / 10000;
		$ret['costgold'] = $timesGold[$type];
		
		$info['areaid'] = 0;
		RollPrestigeDao::update($uid, $info);
		
		$ret = array_merge($info, $ret);
		return $ret;
	}
}
