<?php
/**
 * Module exactivity: có trong whitelist Framework.cfg.php nhưng thiếu hẳn trên máy chủ.
 */
class ExActivity implements IExActivity
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function exchangeInfo($type)
	{
		return ExActivityLogic::exchangeInfo($this->uid, intval($type));
	}

	public function exchange($type, $id, $arg = null)
	{
		return ExActivityLogic::exchange($this->uid, intval($type), intval($id), $arg);
	}

	public function exHistory($type)
	{
		return ExActivityLogic::history(intval($type));
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
