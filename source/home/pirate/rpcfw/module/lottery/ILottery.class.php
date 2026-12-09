<?php
/**
 * Cào trúng thưởng (Sweepstakes.swf, guaguale.xml, guaguale_shop.xml).
 *
 * Thông tin chung (getInfo, reset): activityId (id dòng guaguale.xml), freeTime, goldTime (lượt đổi thẻ còn lại
 * hôm nay), pointNum (điểm phúc lợi), gameType (1 | 2), gameInfo:
 *   - cách 1: [{num1, num2 (-1 = chưa cào), num3 ([] = chưa cào | {id, num})}] x 4 hàng;
 *   - cách 2: {lucky: [số trúng 1, số trúng 2], card: [{num1 (-1 = chưa cào), num2 ([] | {id, num})}] x 6}.
 */
interface ILottery
{
	public function getInfo();

	/**
	 * Cào một ô của thẻ hiện tại.
	 * @param int $group hàng (cách 1) hoặc thẻ (cách 2), từ 0
	 * @param int $index ô: cách 1 là 0 số của tôi | 1 số hệ thống | 2 phần thưởng; cách 2 là 0 số | 1 phần thưởng
	 * @return array thông tin chung, thêm bagInfo (lưới túi) khi vừa trúng thưởng
	 */
	public function doLotteryOnce($group, $index);

	/** Cào hết thẻ hiện tại. @return array cur: thông tin chung, bagInfo khi trúng */
	public function doLotteryAll();

	/**
	 * Cào nhanh $num thẻ (dùng lượt miễn phí trước, rồi lượt vàng).
	 * @return array freeTime, goldTime, pointNum, items: {id vật phẩm: số} ([] nếu không trúng), bagInfo
	 */
	public function doLotteryTimes($num);

	/** Đổi thẻ mới (lượt miễn phí, hết thì card_cost vàng). @return array thông tin chung */
	public function reset();
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
