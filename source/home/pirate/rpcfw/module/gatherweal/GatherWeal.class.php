<?php
/**
 * Thu thập lời chúc. Trước đây thiếu cả module (client gọi gatherweal.exchange nhưng server không có).
 * Lịch: ActivityMgr::window('gatherweal', GatherWealConf::START, GatherWealConf::END).
 */
class GatherWeal implements IGatherWeal
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function exchange($id, $all = 0)
	{
		return GatherWealLogic::exchange($this->uid, intval($id), intval($all));
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
