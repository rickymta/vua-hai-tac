<?php
/**
 * Tiến công hải quân (boatbattle.*). Logic ở BoatBattleLogic; xem docs/boat-battle/README.md.
 * Bản gốc (stub 2017) chỉ có boatBattleUserInfo trả số cố định.
 */
class Boatbattle implements IBoatbattle
{
	private static function uid()
	{
		return RPCContext::getInstance()->getUid();
	}

	public function boatBattleUserInfo()
	{
		return BoatBattleLogic::userInfo(self::uid());
	}

	public function buyRecivePointTimes($num = 1)
	{
		return BoatBattleLogic::buyTimes(self::uid(), $num);
	}

	public function create($enemyID, $isAutoStart, $joinLimit)
	{
		if (!BoatBattleLogic::isBoatTeamId($enemyID))
		{
			Logger::warning('boatbattle.create: bad id %s', $enemyID);
			throw new Exception('fake');
		}
		$user = EnUser::getUserObj();
		RPCContext::getInstance()->setSession("global.fightForce", $user->getFightForce());
		// lcserver gọi copy.groupAttack($teamList, 500002) khi bắt đầu; Copy chuyển sang BoatBattleLogic::onTeamStart
		RPCContext::getInstance()->createTeam($isAutoStart, $joinLimit);
		RPCContext::getInstance()->getFramework()->resetCallback();
		return 'ok';
	}

	public function join($teamId)
	{
		$user = EnUser::getUserObj();
		RPCContext::getInstance()->setSession("global.fightForce", $user->getFightForce());
		RPCContext::getInstance()->joinTeam($teamId);
		RPCContext::getInstance()->getFramework()->resetCallback();
		return 'ok';
	}

	/** Bản offline không có nhảy cửa: passed = 0 để client bấm team.start ngay. */
	public function jumpRound($arrUid = array())
	{
		return array('passed' => 0, 'passedScore' => 0);
	}

	public function chooseRound($type = 2)
	{
		return 'ok';
	}

	public function formationInfo()
	{
		return BoatBattleLogic::formationInfo(self::uid());
	}

	public function saveFormation($arr)
	{
		BoatBattleLogic::saveFormation(self::uid(), $arr);
		return 'ok';
	}

	public function changeFormation($arr)
	{
		BoatBattleLogic::changeFormation(self::uid(), $arr);
		return 'ok';
	}

	public function recruitHero($htid)
	{
		return BoatBattleLogic::recruitHero(self::uid(), $htid);
	}

	public function weekRank($offset = 0, $limit = 10)
	{
		return BoatBattleLogic::weekRank(self::uid(), $offset, $limit);
	}

	public function getEnterInfo($battleId)
	{
		// lcserver (enterBoatBattle) trả {ret, res} cho client
		BoatBattleLogic::getEnterInfo(self::uid(), $battleId);
	}

	public function joinBattle($battleId, $transferId, $boatId)
	{
		return BoatBattleLogic::joinBattle(self::uid(), $battleId, $transferId, $boatId);
	}

	/** Bắn hạ tức thì: không mở (SuperNumber/freeSuper = 0 trong boatBattle.xml). */
	public function secKill($battleId, $type, $id = 0)
	{
		return 'err';
	}

	public function nextRound($battleId)
	{
		return BoatBattleLogic::nextRound(self::uid(), $battleId);
	}

	public function reload($battleId)
	{
		return BoatBattleLogic::reload(self::uid(), $battleId);
	}

	public function recivePoint($battleId = 0)
	{
		return BoatBattleLogic::quit(self::uid());
	}

	public function quit($type = 2)
	{
		return BoatBattleLogic::quit(self::uid());
	}

	/* ---------------- callback của lcserver (ARR_PRIVATE_METHOD) ---------------- */

	public function fightWin()
	{
		return BoatBattleLogic::onFightWin(func_get_args());
	}

	public function fightLose()
	{
		return BoatBattleLogic::onFightLose(func_get_args());
	}

	public function touchDown()
	{
		return BoatBattleLogic::onTouchDown(func_get_args());
	}

	public function battleEnd()
	{
		return BoatBattleLogic::onBattleEnd(func_get_args());
	}
}
