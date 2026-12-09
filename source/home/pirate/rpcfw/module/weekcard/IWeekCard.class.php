<?php
/**
 * Thẻ tuần siêu lớn (week_rewards.xml).
 */
interface IWeekCard
{
	/**
	 * @return array left: số ngày còn lĩnh, buytime, isbuyed, isrewarded (đã lĩnh hôm nay),
	 *               sum_gold: tổng vàng đã nạp trong thời gian HĐ
	 */
	public function getInfo();

	/** Mua thẻ: cần đã nạp đủ need_gold trong HĐ, trừ cost_gold. Trả về như getInfo. */
	public function buy();

	/** Lĩnh thưởng hôm nay. @return array baginfo */
	public function reward();
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
