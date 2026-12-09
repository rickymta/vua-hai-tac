<?php

interface IBlood
{
	public function getInfo();

	public function create($enemyID, $isAutoStart, $joinLimit);

	public function join($teamId);

	public function autoReceiveScore();

	public function buyReceiveCount($num = 1);

	public function ready($hids);

	public function cancelReady();

	public function formation($hids);

	public function changeFormation($hids);

	public function change();

	public function enter();

	public function leave();

	public function getEnterInfo($teamId = 0);

	public function serverRank($page = 0);

	public function start($level, $hardlv = 1);

	public function notify($arg = null);

	public function enhanceAttr($index);

	public function enhanceAttrAll();

	public function buyFailCount();

	public function reChallenge();

	public function endBlood($star = 0);

	public function receiveScore();
}
