<?php
/**
 * H.tặc cào trúng thưởng (ScratchCardModule.swf, Scratch.xml, Scratch_reward.xml).
 */
interface IScratchCard
{
	/**
	 * @return array refreash_times: số lần cào còn lại hôm nay,
	 *               va_rewardlist: 3 nhóm x 5 ô [{rewardId (id Scratch_reward), status (0 chưa cào | 1 đã cào)}]
	 */
	public function getInfo();

	/**
	 * Cào nhóm $kindType (0 thường | 1 cao cấp | 2 cực phẩm).
	 * @param int $cType 1 = cào 1 ô, 2 = cào hết các ô còn lại
	 * @return array baginfo: lưới túi đã đổi, num: số lần cào còn lại,
	 *               refresh: {va_rewardlist} khi nhóm vừa cào hết và được làm mới (rỗng nếu không)
	 */
	public function roll($kindType, $cType);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
