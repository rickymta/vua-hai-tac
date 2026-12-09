<?php
/**
 * H.tặc cào trúng thưởng. Client có nút và whitelist có tên, nhưng máy chủ thiếu hẳn module này.
 */
class ScratchCard implements IScratchCard
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		return ScratchCardLogic::getInfo($this->uid);
	}

	public function roll($kindType, $cType)
	{
		return ScratchCardLogic::roll($this->uid, intval($kindType), intval($cType));
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
