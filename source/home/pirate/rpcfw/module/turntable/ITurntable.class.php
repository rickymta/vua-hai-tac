<?php
/**
 * Thế Giới Tầm Bảo (NewHappyBigWheelModule) / Quay thưởng vui vẻ (HappyBigWheelModule), turntable.xml.
 *
 * $type: 1 / 2 = vòng cao cấp / vòng thường của bản cũ, 3 / 4 = vòng cao cấp (có ô hũ Beri) / vòng thường của bản mới.
 */
interface ITurntable
{
	/**
	 * @return array free_refreash_times, free_roll_times, gold_refreash_times, gold_roll_times (lượt còn lại hôm nay),
	 *  va_rewardlist {type: [12 id thưởng]}, last_prior_rewardid, last_minor_rewardid,
	 *  high_roll_times, low_roll_times, spirit_opened; false nếu HĐ đóng / chưa đủ cấp
	 */
	public function getInfo();

	/** Làm mới vòng $type (miễn phí trước, hết thì tốn vàng). @return array gold, rewardList [12 id] | false */
	public function refresh($type);

	/**
	 * Quay vòng $type $num lần (miễn phí trước, hết thì tốn vàng).
	 * @return array gold, item [{item_template_id, item_num}], rewardList {id thưởng trúng: Beri nếu id = 1},
	 *  baginfo, info {free_roll_times, spirit_opened, high_roll_times, low_roll_times} | false
	 */
	public function roll($type, $num = 1);

	/** Hũ Beri. @return array value_1: số Beri trong hũ, va_rewardList {turntable: [{uname, bellyNum}]} */
	public function getBellyPond();
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
