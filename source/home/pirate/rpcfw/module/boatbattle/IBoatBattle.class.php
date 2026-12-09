<?php
/**
 * Tiến công hải quân (boatbattle.*). Xem docs/boat-battle/README.md.
 */
interface IBoatbattle
{
	/** {bestPassed, bestScore, totalPoint, leftScore, leftTimes, buyTimes} */
	public function boatBattleUserInfo();
	public function buyRecivePointTimes($num = 1);
	/** tạo đội ở lcserver (copyID 500002) */
	public function create($enemyID, $isAutoStart, $joinLimit);
	public function join($teamId);
	/** {passed, passedScore}: luôn 0 */
	public function jumpRound($arrUid = array());
	public function chooseRound($type = 2);
	/** {team: {1..5: [9 htid]}} */
	public function formationInfo();
	public function saveFormation($arr);
	public function changeFormation($arr);
	public function recruitHero($htid);
	/** {count, data: [{rank, uname, week_score}], myData: {rank, point}} */
	public function weekRank($offset = 0, $limit = 10);
	public function getEnterInfo($battleId);
	/** outTime (số) hoặc mã lỗi */
	public function joinBattle($battleId, $transferId, $boatId);
	public function secKill($battleId, $type, $id = 0);
	public function nextRound($battleId);
	public function reload($battleId);
	public function recivePoint($battleId = 0);
	public function quit($type = 2);
}
