<?php
/**
 * VHT: pet chính và pet phụ (copet) đi theo nhân vật trong thành phố.
 * Bản gốc không có file này; viết thêm cho bản offline (xem docs/avatar-layering/README.md).
 *
 * - Cờ "Theo / Không theo" (pet.setFollow, copet.setFollow) lưu ở bảng t_pet_follow
 *   (docs/avatar-layering/t_pet_follow.sql). Không có dòng = cả hai đều theo.
 * - Pet phụ được gửi cho lcserver như một sub player với pid = 100000 + id pet phụ: client
 *   (TownModule TownProxy) coi pid > 100000 là pet phụ và cho nó đi sau pet chính một bậc.
 *   lcserver giữ mảng arrPid cho mỗi người chơi, nên một người có thể có cả hai pet trong thành phố.
 */
class PetFollow
{
	const TBL = 't_pet_follow';

	const COPET_PID_OFFSET = 100000;

	private static $cache = array();

	private static function load($uid)
	{
		if (!array_key_exists($uid, self::$cache))
		{
			$data = new CData();
			$ret = $data->select(array('uid', 'is_show_pet', 'is_show_copet'))->from(self::TBL)
				->where('uid', '=', $uid)->query();
			self::$cache[$uid] = empty($ret) ? false : $ret[0];
		}
		return self::$cache[$uid];
	}

	public static function get($uid = 0)
	{
		if (empty($uid))
		{
			$uid = RPCContext::getInstance()->getUid();
		}
		$row = self::load($uid);
		return array(
			'is_show_pet' => $row === false ? 1 : intval($row['is_show_pet']),
			'is_show_copet' => $row === false ? 1 : intval($row['is_show_copet']),
		);
	}

	public static function isShowPet($uid = 0)
	{
		$f = self::get($uid);
		return $f['is_show_pet'] == 1;
	}

	public static function isShowCoPet($uid = 0)
	{
		$f = self::get($uid);
		return $f['is_show_copet'] == 1;
	}

	private static function set($field, $value)
	{
		$uid = RPCContext::getInstance()->getUid();
		$cur = self::get($uid);
		$cur[$field] = $value ? 1 : 0;
		$data = new CData();
		if (self::load($uid) === false)
		{
			$data->insertInto(self::TBL)->values(array('uid' => $uid) + $cur)->query();
		}
		else
		{
			$data->update(self::TBL)->set($cur)->where('uid', '=', $uid)->query();
		}
		self::$cache[$uid] = array('uid' => $uid) + $cur;
	}

	/** pet.setFollow: bật/tắt pet chính đi theo, cập nhật luôn thành phố. */
	public static function setPetFollow($isFollow)
	{
		$was = self::isShowPet();
		self::set('is_show_pet', $isFollow);
		if ($was == (bool)$isFollow)
		{
			return; // không đổi: lcserver đã đúng (tránh log "subPlayer already exists")
		}
		$pet = EnPet::getUserCurPet(RPCContext::getInstance()->getUid());
		if ($pet === false || empty($pet['id']))
		{
			return;
		}
		if ($isFollow)
		{
			self::addMainPet($pet);
		}
		else
		{
			RPCContext::getInstance()->delPet(intval($pet['id']));
		}
	}

	/** copet.setFollow: bật/tắt pet phụ đi theo, cập nhật luôn thành phố. */
	public static function setCoPetFollow($isFollow)
	{
		$was = self::isShowCoPet();
		self::set('is_show_copet', $isFollow);
		if ($was == (bool)$isFollow)
		{
			return;
		}
		if ($isFollow)
		{
			self::addCoPetToTown();
		}
		else
		{
			$cur = EnCoPet::getUserCurPetID(RPCContext::getInstance()->getUid());
			if (!empty($cur))
			{
				RPCContext::getInstance()->delPet(self::COPET_PID_OFFSET + intval($cur));
			}
		}
	}

	/**
	 * Gửi pet phụ đang trang bị cho lcserver. Gọi sau RPCContext::enterTown (khi vào thành phố)
	 * hoặc khi bật lại cờ theo. lcserver bỏ qua nếu người chơi không ở trong thành phố.
	 */
	public static function addCoPetToTown()
	{
		try
		{
			if (!self::isShowCoPet())
			{
				return;
			}
			$pet = EnCoPet::getUserCurPet(RPCContext::getInstance()->getUid());
			if ($pet === false || empty($pet['id']) || empty($pet['tid']))
			{
				return;
			}
			$tid = PetRoom::townTid(true, $pet['tid']);
			RPCContext::getInstance()->addPet(self::COPET_PID_OFFSET + intval($pet['id']), $tid, self::petName($tid));
		}
		catch (Exception $e)
		{
			Logger::warning('addCoPetToTown failed: %s', $e->getMessage());
		}
	}

	/**
	 * Pet phụ đang trang bị đổi từ $oldID sang $newID (MyCoPet::changeCurPet): bỏ con cũ khỏi thành phố,
	 * thêm con mới nếu đang bật cờ theo.
	 */
	public static function onCoPetChanged($oldID, $newID, $newTID)
	{
		$oldID = intval($oldID);
		$newID = intval($newID);
		if ($oldID == $newID)
		{
			return;
		}
		if ($oldID > 0)
		{
			RPCContext::getInstance()->delPet(self::COPET_PID_OFFSET + $oldID);
		}
		if ($newID > 0 && !empty($newTID) && self::isShowCoPet())
		{
			$tid = PetRoom::townTid(true, $newTID);
			RPCContext::getInstance()->addPet(self::COPET_PID_OFFSET + $newID, $tid, self::petName($tid));
		}
	}

	private static function petName($tid)
	{
		return isset(btstore_get()->PET[$tid]) ? btstore_get()->PET[$tid]['name'] : '';
	}

	/** Gửi pet chính đang trang bị ($pet từ EnPet::getUserCurPet) cho lcserver, theo hình tượng đã chọn. */
	public static function addMainPet($pet)
	{
		$tid = PetRoom::townTid(false, $pet['tid']);
		RPCContext::getInstance()->addPet(intval($pet['id']), $tid, self::petName($tid));
	}

	/** tid và tên pet chính đi theo cho City::userInfoForEnterTown. */
	public static function mainPetTownInfo($pet, $uid)
	{
		$tid = PetRoom::townTid(false, $pet['tid'], $uid);
		return array('tid' => $tid, 'name' => self::petName($tid));
	}

	/**
	 * Đổi hình tượng ở phòng pet (PetRoom::setShow): gửi lại pet đang đi theo với hình dạng mới.
	 * lcserver không có lệnh đổi tid, nên bỏ rồi thêm lại cùng pid.
	 */
	public static function refreshTownPet($isCopet)
	{
		$uid = RPCContext::getInstance()->getUid();
		if ($isCopet)
		{
			$pet = EnCoPet::getUserCurPet($uid);
			if ($pet === false || empty($pet['id']) || !self::isShowCoPet())
			{
				return;
			}
			RPCContext::getInstance()->delPet(self::COPET_PID_OFFSET + intval($pet['id']));
			self::addCoPetToTown();
		}
		else
		{
			$pet = EnPet::getUserCurPet($uid);
			if ($pet === false || empty($pet['id']) || !self::isShowPet())
			{
				return;
			}
			RPCContext::getInstance()->delPet(intval($pet['id']));
			self::addMainPet($pet);
		}
	}
}
