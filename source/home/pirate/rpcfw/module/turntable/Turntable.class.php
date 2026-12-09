<?php
/**
 * Thế Giới Tầm Bảo / Quay thưởng vui vẻ. Trước đây module bị thiếu hẳn trên máy chủ
 * (chỉ có tên trong Framework.cfg.php, Classes.def.php trỏ tới file không tồn tại).
 */
class Turntable implements ITurntable
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		return TurntableLogic::getInfo($this->uid);
	}

	public function refresh($type)
	{
		return TurntableLogic::refresh($this->uid, intval($type));
	}

	public function roll($type, $num = 1)
	{
		return TurntableLogic::roll($this->uid, intval($type), intval($num));
	}

	public function getBellyPond()
	{
		return TurntableLogic::getBellyPond();
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
