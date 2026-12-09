<?php
/**
 * Thẻ tuần siêu lớn.
 *
 * Bản cũ chỉ là stub (luôn trả sum_gold = 0) nên client luôn hiện nút "Nạp" thay vì "Mua".
 * Tổng vàng nạp lấy từ t_bbpay_gold (portal "Chuyển vào game" ghi đơn qua user.addGold4BBpay).
 * Thẻ: lĩnh 1 lần mỗi ngày game (mốc 4h) trong 'days' ngày kể từ ngày mua; ngày bỏ lỡ thì mất.
 */
class WeekCard implements IWeekCard
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInfo()
	{
		return WeekCardLogic::getInfo($this->uid);
	}

	public function buy()
	{
		return WeekCardLogic::buy($this->uid);
	}

	public function reward()
	{
		return WeekCardLogic::reward($this->uid);
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
