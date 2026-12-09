<?php
/**
 * VHT: phòng pet trên thuyền (ảnh sưu tầm pet chính / pet phụ). Bản gốc chỉ có hàm rỗng
 * (pet/copet.getUserPetCollectionInfo, setShowPetID, setShowCoPetID); viết thêm cho bản offline
 * (xem docs/avatar-layering/README.md).
 *
 * - Bộ sưu tập: tid mọi pet người chơi từng có. Lưu ở t_pet_room.va_room
 *   (docs/avatar-layering/t_pet_room.sql), gộp thêm pet đang có mỗi lần đọc. Pet đã bán / nuốt / đổi trứng
 *   trước khi có bảng này thì không còn dấu vết nên không được tính.
 * - "Hiển thị hình tượng" (nút ở mỗi ô trong phòng pet): chọn một tid trong bộ sưu tập làm hình dạng
 *   của pet đi theo trong thành phố, thay cho tid của pet đang trang bị; 0 = bỏ chọn.
 *   Client (PetRoomModule PetBtnUI / PetRoomProxy) coi tid > 30000 là pet phụ.
 */
class PetRoom
{
	const TBL = 't_pet_room';

	private static $cache = array();

	private static function load($uid)
	{
		if (!array_key_exists($uid, self::$cache))
		{
			$data = new CData();
			$ret = $data->select(array('uid', 'cur_show_pet', 'cur_show_copet', 'va_room'))->from(self::TBL)
				->where('uid', '=', $uid)->query();
			if (empty($ret))
			{
				self::$cache[$uid] = false;
			}
			else
			{
				$row = $ret[0];
				$row['cur_show_pet'] = intval($row['cur_show_pet']);
				$row['cur_show_copet'] = intval($row['cur_show_copet']);
				if (!is_array($row['va_room']))
				{
					$row['va_room'] = array();
				}
				$row['va_room'] += array('pet' => array(), 'copet' => array());
				self::$cache[$uid] = $row;
			}
		}
		return self::$cache[$uid];
	}

	private static function get($uid)
	{
		$row = self::load($uid);
		if ($row === false)
		{
			$row = array('uid' => $uid, 'cur_show_pet' => 0, 'cur_show_copet' => 0,
				'va_room' => array('pet' => array(), 'copet' => array()));
		}
		return $row;
	}

	private static function save($uid, $row)
	{
		$data = new CData();
		$values = array('cur_show_pet' => $row['cur_show_pet'], 'cur_show_copet' => $row['cur_show_copet'],
			'va_room' => $row['va_room']);
		if (self::load($uid) === false)
		{
			$data->insertInto(self::TBL)->values(array('uid' => $uid) + $values)->query();
		}
		else
		{
			$data->update(self::TBL)->set($values)->where('uid', '=', $uid)->query();
		}
		self::$cache[$uid] = array('uid' => $uid) + $values;
	}

	/** tid các pet đang có (cả trong kho). */
	private static function ownedTids($uid, $isCopet)
	{
		$self = RPCContext::getInstance()->getUid() == $uid;
		if ($isCopet)
		{
			$info = $self ? MyCoPet::getInstance()->getUserPetInfo() : CoPetDao::getPetInfo($uid);
		}
		else
		{
			$info = $self ? MyPet::getInstance()->getUserPetInfo() : PetDao::getPetInfo($uid);
		}
		$tids = array();
		if (!empty($info['va_pet_info']) && is_array($info['va_pet_info']))
		{
			foreach ($info['va_pet_info'] as $pet)
			{
				if (!empty($pet['tid']))
				{
					$tids[] = intval($pet['tid']);
				}
			}
		}
		return $tids;
	}

	/** pet/copet.getUserPetCollectionInfo: array('ids' => tid đã sưu tầm, 'prized' => mốc thưởng đã lĩnh). */
	public static function getCollection($isCopet)
	{
		$uid = RPCContext::getInstance()->getUid();
		$key = $isCopet ? 'copet' : 'pet';
		$row = self::get($uid);
		$ids = array_map('intval', $row['va_room'][$key]);
		$all = array_values(array_unique(array_merge($ids, self::ownedTids($uid, $isCopet))));
		sort($all);
		sort($ids);
		if ($all != $ids || self::load($uid) === false)
		{
			$row['va_room'][$key] = $all;
			self::save($uid, $row);
		}
		// Thưởng sưu tầm (getPrize) chưa làm: chưa mốc nào đã lĩnh.
		return array('ids' => $all, 'prized' => array());
	}

	/** tid pet đang dùng làm hình tượng (0 = không chọn). */
	public static function getShowTid($isCopet, $uid = 0)
	{
		if (empty($uid))
		{
			$uid = RPCContext::getInstance()->getUid();
		}
		$row = self::get($uid);
		return $isCopet ? $row['cur_show_copet'] : $row['cur_show_pet'];
	}

	/** tid gửi cho lcserver cho pet đi theo trong thành phố: hình tượng đã chọn, nếu có. */
	public static function townTid($isCopet, $realTid, $uid = 0)
	{
		try
		{
			$show = self::getShowTid($isCopet, $uid);
			return $show > 0 ? $show : intval($realTid);
		}
		catch (Exception $e)
		{
			Logger::warning('PetRoom::townTid failed: %s', $e->getMessage());
			return intval($realTid);
		}
	}

	/** pet.setShowPetID / copet.setShowCoPetID. */
	public static function setShow($isCopet, $tid)
	{
		$uid = RPCContext::getInstance()->getUid();
		$tid = intval($tid);
		if ($tid != 0)
		{
			$col = self::getCollection($isCopet);
			if (!in_array($tid, $col['ids']) || ($tid > 30000) != (bool)$isCopet)
			{
				Logger::fatal('setShow: tid %d not in collection (copet=%d)', $tid, $isCopet ? 1 : 0);
				throw new Exception('fake');
			}
		}
		$row = self::get($uid);
		$field = $isCopet ? 'cur_show_copet' : 'cur_show_pet';
		if ($row[$field] == $tid && self::load($uid) !== false)
		{
			return 'ok';
		}
		$row[$field] = $tid;
		self::save($uid, $row);
		PetFollow::refreshTownPet($isCopet);
		return 'ok';
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
