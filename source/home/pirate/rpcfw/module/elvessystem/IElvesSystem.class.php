<?php
/**
 * Rừng Tinh Linh (精灵系统, công tắc 63). Bản gốc chỉ có getUserElvesInfo/getCollectionInfo trả mảng rỗng.
 * $elveid là id tinh linh trong va_elvesinfo.elvesInfo của người chơi.
 */
interface IElvesSystem
{
	/** Toàn bộ thông tin: ô rừng/hang, lượt bồi dưỡng, va_elvesinfo.elvesInfo. */
	public function getUserElvesInfo();

	/** Bộ sưu tập: array('ids' => array(tid => 1)). */
	public function getCollectionInfo();

	/** Thông tin một tinh linh. */
	public function getCurElvesInfo($elveid = 0);

	/** Trang bị tinh linh cho tướng ($hid = 0: nhân vật chính). Trả toàn bộ thông tin. */
	public function equip($elveid, $hid = 0);

	public function unequip($elveid);

	/** Thả tinh linh, nhận release_Value. Trả array('baginfo' => ...). */
	public function elvesRelease($elveid);

	/** Bồi dưỡng thường (tốn duyệt lịch) / vàng / vật phẩm. */
	public function useNormalToAddExp($elveid, $times = 1, $needExp = 0, $addExp = 0);

	public function useGoldToAddExp($elveid, $times = 1, $needGold = 0, $addExp = 0);

	public function useItemToAddExp($elveid, $itemTid, $num, $addExp = 0);

	/** Truyền kinh nghiệm từ $src sang $des; $cost 1 = Ma trượng sinh mệnh, 0 = vàng. */
	public function heritageExp($src, $des, $cost);

	public function openForestSlots();

	public function openCaveSlots();

	public function putElvesToForest($elveid);

	public function putElvesToCave($elveid);

	/** Nhận phần thưởng tìm kiếm của các tinh linh trong rừng. */
	public function sendRewardToUser();
}
