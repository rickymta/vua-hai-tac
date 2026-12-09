<?php
/**
 * Khiêu chiến cuối cùng (究极挑战, công tắc 62). Bản gốc chỉ là stub; logic ở TwelveMountainLogic.
 */
class TwelveMountain implements ITwelveMountain
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getTwelveMountainInfo()
	{
		return TwelveMountainLogic::getInfo($this->uid);
	}

	public function getCheckpointInfo($level)
	{
		return TwelveMountainLogic::getCheckpointInfo($this->uid, $level);
	}

	public function doBattle($level, $difficult, $enemy = array())
	{
		return TwelveMountainLogic::doBattle($this->uid, $level, $difficult, $enemy);
	}

	public function getCommonBattleReward($level)
	{
		return TwelveMountainLogic::getCommonBattleReward($this->uid, $level);
	}

	public function getGoldBattleReward($level)
	{
		return TwelveMountainLogic::getGoldBattleReward($this->uid, $level);
	}

	public function getStarReward($type)
	{
		return TwelveMountainLogic::getStarReward($this->uid, $type);
	}

	public function buyChallengeTimes()
	{
		return TwelveMountainLogic::buyChallengeTimes($this->uid);
	}

	public function reset()
	{
		return TwelveMountainLogic::reset($this->uid);
	}

	public function getFormationInfo()
	{
		return TwelveMountainLogic::getFormationInfo($this->uid);
	}

	public function setFormation($formation)
	{
		return TwelveMountainLogic::setFormation($this->uid, $formation);
	}

	/* Thuê lính công hội (cần thành viên công hội khác): chưa làm. Client bỏ qua khi data rỗng/false. */

	public function getUserUploadInfo()
	{
		return false;
	}

	public function getGuildHeroInfo($page = 1)
	{
		return false;
	}

	public function getHeroDetailInfo($hid = 0)
	{
		return false;
	}

	public function rentHero($a = 0, $b = 0)
	{
		return 'hreodisappear';
	}

	public function replaceHero($a = 0, $b = 0)
	{
		return false;
	}

	public function buyNewSlot($a = 0)
	{
		return false;
	}

	public function getHeroReward()
	{
		return false;
	}

	public function setMessage($a = 0, $b = '')
	{
		return false;
	}

	public function resetHeroTime($a = 0)
	{
		return 'haveIncome';
	}
}
