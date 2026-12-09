<?php
/**
 * 4 hoạt động trong chrismasWelfare.xml (Giáng sinh, Pháo hoa, Hộp ngẫu nhiên, Đơn quà).
 * Giao thức: docs/activities-events/b3-exactivity.md.
 */
interface IExActivity
{
	/**
	 * Số lần còn lại hôm nay của type (2: số lần chúc phúc còn được thưởng, 3: số pháo hoa còn đổi được).
	 * @return int
	 */
	public function exchangeInfo($type);

	/**
	 * Đổi / mở / ghép.
	 *  type 1: $id = 1 (Tất Noel) | 2 (Xe Noel)
	 *  type 3: $id = 1..3 (loại pháo hoa), $arg = số lượng
	 *  type 4: $id = 1..3, $arg = array(1 mở rương | 2 ghép chìa, số lượng, 1)
	 *  type 5: $id = 1, $arg = số lượng
	 * @return array {baginfo, reward?: [{item_template_id, item_num}]} | 'full' | 'err'
	 */
	public function exchange($type, $id, $arg = null);

	/**
	 * Lời chúc gần đây (type 2): [{userinfo: {uname}, msg, iteminfo: [{item_template_id, item_num}]}]
	 */
	public function exHistory($type);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
