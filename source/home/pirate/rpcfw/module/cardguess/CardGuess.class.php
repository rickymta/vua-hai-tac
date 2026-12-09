<?php
/**
 * Vui đoán thẻ bài. Trước đây thiếu cả module cardguess (client gọi nhưng server không có).
 * Lịch: ActivityMgr::window('cardguess', CardGuessConf::START, CardGuessConf::END), mỗi ngày một kỳ.
 */
class CardGuess implements ICardGuess
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	public function getInitInfo()
	{
		return CardGuessLogic::getInitInfo($this->uid);
	}

	public function bet($assemId, $cards, $num, $isBet = false)
	{
		return CardGuessLogic::bet($this->uid, intval($assemId), $cards, intval($num), !empty($isBet));
	}

	public function getWinCards()
	{
		return CardGuessLogic::getWinCards($this->uid);
	}

	public function getWinUsers()
	{
		return CardGuessLogic::getWinUsers($this->uid);
	}

	public function sendPrizeOver()
	{
		return 'ok';
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
