<?php
/**
 * Rừng Tinh Linh (elvessystem.*). Logic ở ElvesSystemLogic; xem docs/elves-system/README.md.
 * Bản gốc (stub) chỉ có getUserElvesInfo/getCollectionInfo trả mảng rỗng.
 */
class ElvesSystem implements IElvesSystem
{
	private $uid;

	public function __construct()
	{
		$this->uid = RPCContext::getInstance()->getUid();
	}

	/** Client lấy dữ liệu tinh linh ngay khi công tắc 16 mở, nên hàm đọc trả mảng rỗng khi 63 còn khoá. */
	private function isOpen()
	{
		return EnSwitch::isOpen(SwitchDef::ELVES_SYSTEM);
	}

	private function check()
	{
		if (!$this->isOpen())
		{
			Logger::warning('elvessystem: switch %d not open', SwitchDef::ELVES_SYSTEM);
			throw new Exception('fake');
		}
	}

	public function getUserElvesInfo()
	{
		if (!$this->isOpen())
		{
			return array();
		}
		return ElvesSystemLogic::getUserElvesInfo($this->uid);
	}

	public function getCollectionInfo()
	{
		if (!$this->isOpen())
		{
			return array('ids' => array());
		}
		return ElvesSystemLogic::getCollectionInfo($this->uid);
	}

	public function getCurElvesInfo($elveid = 0)
	{
		$this->check();
		return ElvesSystemLogic::getCurElvesInfo($this->uid, intval($elveid));
	}

	public function equip($elveid, $hid = 0)
	{
		$this->check();
		return ElvesSystemLogic::equip($this->uid, intval($elveid), intval($hid));
	}

	public function unequip($elveid)
	{
		$this->check();
		return ElvesSystemLogic::unequip($this->uid, intval($elveid));
	}

	public function elvesRelease($elveid)
	{
		$this->check();
		return ElvesSystemLogic::release($this->uid, intval($elveid));
	}

	public function useNormalToAddExp($elveid, $times = 1, $needExp = 0, $addExp = 0)
	{
		$this->check();
		return ElvesSystemLogic::feed($this->uid, intval($elveid), 'normal', intval($times));
	}

	public function useGoldToAddExp($elveid, $times = 1, $needGold = 0, $addExp = 0)
	{
		$this->check();
		return ElvesSystemLogic::feed($this->uid, intval($elveid), 'gold', intval($times));
	}

	public function useItemToAddExp($elveid, $itemTid, $num, $addExp = 0)
	{
		$this->check();
		return ElvesSystemLogic::useItemToAddExp($this->uid, intval($elveid), intval($itemTid), intval($num));
	}

	public function heritageExp($src, $des, $cost)
	{
		$this->check();
		return ElvesSystemLogic::heritageExp($this->uid, intval($src), intval($des), intval($cost));
	}

	public function openForestSlots()
	{
		$this->check();
		return ElvesSystemLogic::openSlot($this->uid, 'forest');
	}

	public function openCaveSlots()
	{
		$this->check();
		return ElvesSystemLogic::openSlot($this->uid, 'cave');
	}

	public function putElvesToForest($elveid)
	{
		$this->check();
		return ElvesSystemLogic::move($this->uid, intval($elveid), false);
	}

	public function putElvesToCave($elveid)
	{
		$this->check();
		return ElvesSystemLogic::move($this->uid, intval($elveid), true);
	}

	public function sendRewardToUser()
	{
		$this->check();
		return ElvesSystemLogic::sendReward($this->uid);
	}
}
