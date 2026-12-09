<?php
/**
 * Thương nhân hải tặc (DiscountPromotionsModule, discount_activity.xml / discount_goods.xml).
 */
interface IOutlet
{
	/** Vào cửa hàng. @return 'ok' */
	public function enter();

	/** Rời cửa hàng. @return 'ok' */
	public function leave();

	/** @return array level: cấp người chơi, server: {id: còn lại} (không dùng), user: {id: đã mua hôm nay} */
	public function getStock();

	/** Mua $num lần mặt hàng $id bằng vàng. @return array lưới túi, hoặc chuỗi lỗi */
	public function buy($id, $num);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
