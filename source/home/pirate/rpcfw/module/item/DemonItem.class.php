<?php

/**
 * Trứng tinh linh (itemClass 20 ở client, type 21 ở server), use_info: use_demon_template_id = tid trong genius.xml.
 * VHT: thêm useInfo/useReqInfo để Bag::useItem dùng được (xem docs/elves-system/README.md).
 * Bỏ yêu cầu cấp 111 (use_req_user_level): Rừng Tinh Linh đã khoá bằng công tắc 63.
 */
class DemonItem extends Item
{
	public function useReqInfo()
	{
		$info = ItemAttr::getItemAttr($this->m_item_template_id, ItemDef::ITEM_ATTR_NAME_USE_INFO);
		$ret = array();
		foreach ($info as $k => $v)
		{
			if ($k != ItemDef::ITEM_ATTR_NAME_USE_REQ_USER_LEVEL && $k != ItemDef::ITEM_ATTR_NAME_USE_DEMON_TEMPLATE_ID)
			{
				$ret[$k] = $v;
			}
		}
		return $ret;
	}

	public function useInfo()
	{
		$info = ItemAttr::getItemAttr($this->m_item_template_id, ItemDef::ITEM_ATTR_NAME_USE_INFO);
		$ret = array();
		foreach ($info as $k => $v)
		{
			if ($k != ItemDef::ITEM_ATTR_NAME_USE_REQ_USER_LEVEL)
			{
				$ret[$k] = $v;
			}
		}
		return $ret;
	}
}
