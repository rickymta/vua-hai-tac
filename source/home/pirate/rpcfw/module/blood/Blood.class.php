<?php
/**
 * Huyết chiến đến cùng (blood.*). Logic ở BloodLogic; xem docs/blood-battle/README.md.
 * Bản gốc (stub 2017) chỉ có getInfo/create/join và start() rỗng.
 */
class Blood implements IBlood
{
	public function getInfo()
	{
		return BloodLogic::getInfo(RPCContext::getInstance()->getUid());
	}

	public function create($enemyID, $isAutoStart, $joinLimit)
	{
		if (!BloodLogic::isBloodTeamId($enemyID))
		{
			Logger::warning('blood.create: bad id %s', $enemyID);
			throw new Exception('fake');
		}
		$conf = BloodLogic::conf();
		$user = EnUser::getUserObj();
		if ($user->getLevel() < $conf['needLevel'])
		{
			return 'level';
		}
		RPCContext::getInstance()->setSession("global.fightForce", $user->getFightForce());
		// lcserver gọi copy.groupAttack($teamList, 500001) khi bắt đầu; Copy chuyển sang BloodLogic::onTeamStart
		RPCContext::getInstance()->createTeam($isAutoStart, $joinLimit);
		RPCContext::getInstance()->getFramework()->resetCallback();
		return 'ok';
	}

	public function join($teamId)
	{
		$conf = BloodLogic::conf();
		$user = EnUser::getUserObj();
		if ($user->getLevel() < $conf['needLevel'])
		{
			return 'level';
		}
		RPCContext::getInstance()->setSession("global.fightForce", $user->getFightForce());
		RPCContext::getInstance()->joinTeam($teamId);
		RPCContext::getInstance()->getFramework()->resetCallback();
		return 'ok';
	}

	public function autoReceiveScore()
	{
		return BloodLogic::autoReceiveScore(RPCContext::getInstance()->getUid());
	}

	public function buyReceiveCount($num = 1)
	{
		return BloodLogic::buyReceiveCount(RPCContext::getInstance()->getUid(), $num);
	}

	public function ready($hids)
	{
		return BloodLogic::ready($hids);
	}

	public function cancelReady()
	{
		return BloodLogic::cancelReady();
	}

	public function formation($hids)
	{
		return BloodLogic::formation($hids);
	}

	public function changeFormation($hids)
	{
		return BloodLogic::changeFormation($hids);
	}

	public function change()
	{
		return BloodLogic::change();
	}

	public function enter()
	{
		return BloodLogic::enter();
	}

	public function leave()
	{
		return BloodLogic::leave();
	}

	public function getEnterInfo($teamId = 0)
	{
		return BloodLogic::getEnterInfo($teamId);
	}

	public function serverRank($page = 0)
	{
		return BloodLogic::serverRank($page);
	}

	public function start($level, $hardlv = 1)
	{
		return BloodLogic::start($level, $hardlv);
	}

	public function notify($arg = null)
	{
		return BloodLogic::notify($arg);
	}

	public function enhanceAttr($index)
	{
		return BloodLogic::enhanceAttr($index);
	}

	public function enhanceAttrAll()
	{
		return BloodLogic::enhanceAttrAll();
	}

	public function buyFailCount()
	{
		return BloodLogic::buyFailCount();
	}

	public function reChallenge()
	{
		return BloodLogic::reChallenge();
	}

	public function endBlood($star = 0)
	{
		return BloodLogic::endBlood($star);
	}

	public function receiveScore()
	{
		return BloodLogic::receiveScore();
	}
}
