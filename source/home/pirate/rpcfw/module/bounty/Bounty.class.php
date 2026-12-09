<?php
/**
 * Bảng Wanted Hải Tặc. Module này bị thiếu hẳn trên máy chủ (rpc.log: Bounty.class.php not found).
 */
class Bounty implements IBounty
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getbounty()
	{
		return BountyLogic::getInfo($this->uid);
	}

	public function getintegrals()
	{
		return BountyLogic::getToday($this->uid);
	}

	public function exchange()
	{
		return BountyLogic::exchange($this->uid);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
