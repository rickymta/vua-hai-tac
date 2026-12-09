<?php
/**
 * Bảng Wanted Hải Tặc (bounty.xml, bounty_operation.xml, bounty_reward.xml).
 */
interface IBounty
{
	/**
	 * @return array ranks: 3 người đầu [{name, lastintegral}], myrank: {lastintegral, count (hạng)},
	 *               available: số điểm còn đổi được
	 */
	public function getbounty();

	/** @return array {id thao tác: số điểm đã nhận hôm nay} */
	public function getintegrals();

	/** Đổi hết điểm ra vật phẩm. @return array retbaginfo: {bag: lưới túi}, vailintrgrals: điểm còn lại */
	public function exchange();
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
