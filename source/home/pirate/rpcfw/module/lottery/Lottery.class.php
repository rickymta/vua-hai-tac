<?php
/**
 * Cào trúng thưởng. Client có nút, whitelist và def/Classes.def.php có tên, nhưng máy chủ thiếu hẳn module này.
 */
class Lottery implements ILottery
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		return LotteryLogic::getInfo($this->uid);
	}

	public function doLotteryOnce($group, $index)
	{
		return LotteryLogic::doOnce($this->uid, intval($group), intval($index));
	}

	public function doLotteryAll()
	{
		return LotteryLogic::doAll($this->uid);
	}

	public function doLotteryTimes($num)
	{
		return LotteryLogic::doTimes($this->uid, intval($num));
	}

	public function reset()
	{
		return LotteryLogic::reset($this->uid);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
