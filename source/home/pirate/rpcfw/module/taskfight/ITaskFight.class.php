<?php
/**
 * Đại tác chiến NV.
 */
interface ITaskfight
{
	/** @return array curTaskDay, curTaskTimes, finished: {ngày: 0 chờ lĩnh | 1 đã lĩnh} */
	public function getInfo();

	/** Lĩnh thưởng nhiệm vụ ngày $day. @return array baginfo */
	public function reward($day);

	/** Trả vàng để xong ngay nhiệm vụ ngày $day (phải là nhiệm vụ đang làm). @return như getInfo */
	public function finishByGold($day);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
