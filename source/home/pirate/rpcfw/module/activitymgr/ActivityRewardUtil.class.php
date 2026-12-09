<?php
/**
 * Trao thưởng dùng chung cho các hoạt động sự kiện.
 */
class ActivityRewardUtil
{
	/** array(id => num) | array(array(id, num)) | "id|num,id|num" -> array(id => num) */
	public static function normItems($items)
	{
		$ret = array();
		if (is_string($items))
		{
			foreach (explode(',', $items) as $p)
			{
				$a = explode('|', trim($p));
				if ($a[0] !== '')
				{
					$ret[intval($a[0])] = isset($a[1]) ? intval($a[1]) : 1;
				}
			}
			return $ret;
		}
		if (is_object($items) && method_exists($items, 'toArray'))
		{
			$items = $items->toArray();
		}
		foreach ((array)$items as $k => $v)
		{
			if (is_array($v))
			{
				$ret[intval($v[0])] = (isset($ret[intval($v[0])]) ? $ret[intval($v[0])] : 0) + intval($v[1]);
			}
			else
			{
				$ret[intval($k)] = intval($v);
			}
		}
		return $ret;
	}

	/**
	 * Cho vật phẩm vào túi người chơi hiện tại.
	 * @return array|false lưới túi đã đổi (baginfo cho client), false nếu túi đầy
	 */
	public static function giveItems($items)
	{
		$items = self::normItems($items);
		foreach ($items as $id => $num)
		{
			if ($num <= 0)
			{
				unset($items[$id]);
			}
		}
		if (empty($items))
		{
			return array();
		}
		$arrItemId = ItemManager::getInstance()->addItems($items);
		$bag = BagManager::getInstance()->getBag();
		if (!$bag->addItems($arrItemId))
		{
			Logger::warning('activitymgr: bag full, items:%s', $items);
			return false;
		}
		return $bag->update();
	}

	/**
	 * Gửi thư hệ thống kèm vật phẩm (thưởng xếp hạng cuối kỳ, người chơi có thể không online).
	 */
	public static function mailItems($uid, $title, $content, $items)
	{
		$items = self::normItems($items);
		$arrItemId = array();
		foreach ($items as $id => $num)
		{
			if ($num > 0)
			{
				$arrItemId = array_merge($arrItemId, ItemManager::getInstance()->addItem($id, $num));
			}
		}
		ItemManager::getInstance()->update();
		// mỗi thư tối đa MailConf::MAX_ITEMS vật phẩm (cách làm giống admin/lib/MailSender.php)
		foreach (array_chunk($arrItemId, MailConf::MAX_ITEMS) as $chunk)
		{
			MailLogic::sendSysItemMail($uid, MailConf::DEFAULT_TEMPLATE_ID, $title, $content, $chunk);
		}
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
