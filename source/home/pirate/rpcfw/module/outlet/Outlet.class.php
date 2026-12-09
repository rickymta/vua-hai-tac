<?php
/**
 * Thương nhân hải tặc. Module bị thiếu hẳn trên máy chủ (rpc.log: Outlet.class.php not found).
 */
class Outlet implements IOutlet
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function enter()
	{
		return 'ok';
	}

	public function leave()
	{
		return 'ok';
	}

	public function getStock()
	{
		return OutletLogic::getStock($this->uid);
	}

	public function buy($id, $num)
	{
		return OutletLogic::buy($this->uid, $id, $num);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
