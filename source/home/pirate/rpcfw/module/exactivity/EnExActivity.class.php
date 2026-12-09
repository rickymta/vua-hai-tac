<?php
/**
 * Hook của exactivity vào module khác. Lỗi ở đây chỉ ghi log, không làm hỏng thao tác gốc.
 *  - Chat::sendBroadCast   -> onBroadcast (Chúc Noel)
 *  - CopyLogic::dropItems  -> copyDrop (Tất/Xe Noel, phiếu pháo hoa, chìa khoá gỗ, đơn quà)
 */
class EnExActivity
{
	public static function onBroadcast($uid, $msg)
	{
		try
		{
			ExActivityLogic::onBroadcast($uid, $msg);
		}
		catch (Exception $e)
		{
			Logger::warning('exactivity onBroadcast err:%s', $e->getMessage());
		}
	}

	/** @return array(item_template_id => num) vật phẩm HĐ rơi thêm khi thắng trận phó bản */
	public static function copyDrop()
	{
		try
		{
			return ExActivityLogic::copyDrop();
		}
		catch (Exception $e)
		{
			Logger::warning('exactivity copyDrop err:%s', $e->getMessage());
			return array();
		}
	}
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
