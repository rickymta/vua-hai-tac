<?php
/**
 * Khiêu chiến cuối cùng (究极挑战): các hàm client PeakednessModule.swf / HireHeroModule.swf gọi.
 * Xem TwelveMountainLogic và docs/twelve-mountain/README.md.
 */
interface ITwelveMountain
{
	/** Thông tin chính: lần khiêu chiến/reset, sao, trận hình, 12 ải, rương sao, thưởng chờ nhận. */
	public function getTwelveMountainInfo();

	/** Ải $level (1..12): teamId, winType. */
	public function getCheckpointInfo($level);

	/** Đánh ải $level độ khó $difficult (1..4); $enemy là bố trí 9 ô quái do người chơi xếp. */
	public function doBattle($level, $difficult, $enemy = array());

	public function getCommonBattleReward($level);

	/** Nhận thưởng X2, tốn vàng goldlRewordCost. */
	public function getGoldBattleReward($level);

	/** Rương sao $type (1..4). */
	public function getStarReward($type);

	public function buyChallengeTimes();

	public function reset();

	public function getFormationInfo();

	/** Trận hình 9 ô (hid), tối đa 5 tướng, phải có nhân vật chính. */
	public function setFormation($formation);

	/* Thuê lính công hội: chưa làm, trả rỗng/false. */
	public function getUserUploadInfo();

	public function getGuildHeroInfo($page = 1);

	public function getHeroDetailInfo($hid = 0);

	public function rentHero($a = 0, $b = 0);

	public function replaceHero($a = 0, $b = 0);

	public function buyNewSlot($a = 0);

	public function getHeroReward();

	public function setMessage($a = 0, $b = '');

	public function resetHeroTime($a = 0);
}
