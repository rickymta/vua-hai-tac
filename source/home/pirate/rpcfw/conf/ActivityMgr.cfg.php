<?php
/**
 * Lịch và cấu hình mặc định của các hoạt động sự kiện do activitymgr quản lý.
 *
 * Mỗi mục khớp với file XML tương ứng của client (xmls.txt), vì client tự tính
 * thời gian HĐ/ngày từ XML của nó: đổi thời gian ở đây thì phải đổi cả XML client.
 * Trang quản trị ghi đè các giá trị này bằng data/activitymgr/activities.json.
 *
 * Thời gian dạng 'YmdHis' theo giờ máy chủ (Asia/Shanghai), giống XML client.
 */
class ActivityMgrConf
{
	/** File ghi đè (tương đối với ROOT), do trang quản trị ghi. */
	const OVERRIDE_FILE = '/data/activitymgr/activities.json';

	public static $DEFAULTS = array(

		// Thẻ tuần siêu lớn: week_rewards.xml id=1
		'weekcard' => array(
			'enabled' => true,
			'start' => '20170418100000',
			'end' => '20990420235959',
			'need_gold' => 300,		// tổng vàng nạp trong thời gian HĐ để được mua
			'cost_gold' => 300,		// giá mua
			'days' => 7,			// số ngày được lĩnh
			'day_reward' => array(70712 => 1, 70806 => 2, 71006 => 5, 73006 => 2, 120009 => 1),
		),

		// Đại tác chiến NV: task_activity.xml id=5 + task_activity_info.xml
		'taskfight' => array(
			'enabled' => true,
			'start' => '20200409000001',
			'end' => '20990510235959',
			'tasks' => array(1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30),
			'tasks_times' => array(60,20,40,30,100,60,100,60,40,200,60,16,12,20,400,60,20,30,40,600,60,40,150,60,800,60,20,30,60,100),
		),

		// Bảng Wanted Hải Tặc: bounty.xml id=1 + bounty_operation.xml + bounty_reward.xml
		'bounty' => array(
			'enabled' => true,
			'start' => '20180908100000',
			'end' => '20990918220000',
			'effectaction' => array(1,2,3,4,5,7,9,10,11,12,13,15),
			'exchange_cost' => 500,	// số điểm đổi 1 vật phẩm
			'exchange_item' => 60114,
		),

		// Thương nhân hải tặc: discount_activity.xml + discount_goods.xml
		'outlet' => array(
			'enabled' => true,
			'start' => '20261207100000',	// = OutletConf::START
			'end' => '20991231235959',		// lịch client sinh cuốn chiếu (ActivityXml::outletSchedule)
		),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
