<?php
/**
 * Thu thập lời chúc (GatherWordActivity.swf, collection_words.xml + collection_rewards.xml).
 */
interface IGatherWeal
{
	/**
	 * Đổi bộ chữ lấy phần thưởng.
	 * @param int $id	id trong collection_rewards.xml
	 * @param int $all	0 = đổi 1 lần, 1 = đổi hết số bộ đang có
	 * @return array ret: ok | fail, num: số lần đã đổi, baginfo: các ô túi đã đổi
	 */
	public function exchange($id, $all = 0);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
