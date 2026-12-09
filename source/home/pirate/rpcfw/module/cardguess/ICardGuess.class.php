<?php
/**
 * Vui đoán thẻ bài (ModuleCardLucky.swf, cardguess_activity.xml / cardguess_series.xml / cardguess_reward.xml).
 * Thẻ đánh số 1..10 trong bộ bài của kỳ. Mỗi kỳ người chơi xếp tối đa 3 tổ hợp, mỗi tổ hợp 3 thẻ khác nhau
 * theo thứ tự, đặt nhiều lượt cho mỗi tổ hợp. Mở thưởng: rút 3 thẻ; hạng của tổ hợp:
 * 0 đúng cả thứ tự, 1 có đủ 3 thẻ, 2 có 2 thẻ, 3 có 1 thẻ, 4 không trúng thẻ nào.
 */
interface ICardGuess
{
	/**
	 * @return array|string serieid: bộ bài của kỳ đang hiện; freecount: lượt miễn phí còn lại;
	 *   betinfo: [[tổ hợp 1..3, "a,b,c", số lượt], ...] của kỳ đang hiện; lastrewardkey: "a,b,c" kỳ đã mở gần nhất;
	 *   winusers: [{uid, name, rank}] (tối đa 3) của kỳ đó. 'err' khi HĐ đóng.
	 */
	public function getInitInfo();

	/**
	 * @param int $assemId	tổ hợp 1..3
	 * @param array $cards	3 thẻ (1..10), khác nhau
	 * @param int $num		số lượt đặt thêm
	 * @param bool $isBet	tổ hợp đã đặt trước đó (thêm lượt) hay mới
	 * @return string|bool 'ok' hoặc false
	 */
	public function bet($assemId, $cards, $num, $isBet = false);

	/** @return array|string cardkey: "a,b,c" kỳ vừa mở; rank: {tổ hợp: hạng} của người chơi. */
	public function getWinCards();

	/** @return array [{uid, name, rank}] của kỳ vừa mở. */
	public function getWinUsers();

	/** Tin đẩy server → client (cardguess.sendPrizeOver), không gọi trực tiếp. */
	public function sendPrizeOver();
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
