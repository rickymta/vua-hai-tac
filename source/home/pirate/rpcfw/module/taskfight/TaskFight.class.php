<?php
/**
 * Đại tác chiến NV. Bản cũ là stub (getInfo trả array()), client nhận curTaskDay rỗng nên khoá mọi nút.
 */
class Taskfight implements ITaskfight
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		return TaskFightLogic::getInfo($this->uid);
	}

	public function reward($day)
	{
		return TaskFightLogic::reward($this->uid, $day);
	}

	public function finishByGold($day)
	{
		return TaskFightLogic::finishByGold($this->uid, $day);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
