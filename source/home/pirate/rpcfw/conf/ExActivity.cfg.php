<?php
/**
 * 4 hoạt động dùng chung module exactivity, khớp với chrismasWelfare.xml của client
 * (docs/activities-events/b3-exactivity.md):
 *
 *   type 1, 2  Hoạt động ngày lễ (Giáng sinh)  Christmas2013Module.swf    exactivity_xmas
 *   type 3     Pháo hoa vui vẻ                  ModuleHorseFire.swf        exactivity_fireworks
 *   type 4     Năm mới đại cát (hộp ngẫu nhiên) RondomBoxModule.swf        exactivity_randombox
 *   type 5     Quà sinh nhật (đơn quà)          ValentinesDay2014Module.swf exactivity_gift
 *
 * Client tự tính giá (vàng bù), số vật phẩm cần... từ các thuộc tính item / costGold / exchangeItem /
 * exchangeGetItem / frequency của dòng XML: đổi một giá trị ở đây thì phải đổi cả XML client, và
 * ngược lại. Thời gian lấy từ ActivityMgr::window(<tên>, START, END) nên trang quản trị ghi đè được.
 *
 * Các bảng thưởng (POOLS) ghi đè được bằng khoá 'rewards' của hoạt động trong ActivityMgr
 * (array(<tên pool> => array(item_template_id => trọng số))). 'copy_drop' cũng ghi đè được.
 */
class ExActivityConf
{
	/** type trong XML => tên hoạt động trong ActivityMgr */
	public static $NAMES = array(
		1 => 'exactivity_xmas',
		2 => 'exactivity_xmas',
		3 => 'exactivity_fireworks',
		4 => 'exactivity_randombox',
		5 => 'exactivity_gift',
	);

	/** Mốc mặc định = opentime / endtime của dòng XML (YmdHis, giờ máy chủ). */
	public static $WINDOWS = array(
		'exactivity_xmas' => array('20231021100000', '20991229235959'),
		'exactivity_fireworks' => array('20230108100000', '20990115235959'),
		'exactivity_randombox' => array('20230701100000', '20990707235959'),
		'exactivity_gift' => array('20230801100000', '20990807235959'),
	);

	/**
	 * Tham số từng type, chép từ XML.
	 *  items:     vật phẩm tiêu hao
	 *  frequency: số lần mỗi ngày game (0 = không giới hạn)
	 */
	public static $TYPES = array(
		// Quà Noel: item="120026|1,120027|1" (Tất Noel, Xe Noel), mỗi lần đổi 1 cái lấy 1 món
		1 => array(
			'items' => array(1 => array(120026, 1), 2 => array(120027, 1)),
			'pools' => array(1 => 'sock', 2 => 'sleigh'),
			'frequency' => 0,
		),
		// Chúc Noel: gửi loa (chat.sendBroadCast) trong thời gian HĐ được 1 món, tối đa frequency lần/ngày
		2 => array(
			'frequency' => 200,
			'pool' => 'blessing',
			'history' => 50,		// số lời chúc trả về trong exHistory
		),
		// Pháo hoa: item="2500001|10|10,2500001|15|15,2500001|20|20" (phiếu|số phiếu|vàng mỗi pháo hoa),
		// exchangeGetItem="60136|60137|60138", costGold="1" (vàng bù cho mỗi phiếu lẻ còn thiếu)
		3 => array(
			'items' => array(1 => array(2500001, 10, 10), 2 => array(2500001, 15, 15), 3 => array(2500001, 20, 20)),
			'get' => array(1 => 60136, 2 => 60137, 3 => 60138),
			'cost_gold' => 1,
			'frequency' => 999,
		),
		// Hộp ngẫu nhiên: item="2500002|1|5,2500003|1|10,2500004|1|20" (chìa khoá gỗ/bạc/vàng),
		// exchangeItem="2|2" (2 chìa thấp = 1 chìa cao hơn), costGold="5" (giá 1 chìa gỗ);
		// giá chìa cấp k = costGold * tích exchangeItem[0..k-1] (giống RondomBoxProxy.keyPrice)
		4 => array(
			'keys' => array(1 => 2500002, 2 => 2500003, 3 => 2500004),
			'exchange' => array(2, 2),
			'cost_gold' => 5,
			'pools' => array(1 => 'box1', 2 => 'box2', 3 => 'box3'),
			'max_count' => 100,		// client giới hạn 100 mỗi lần
			'frequency' => 0,
		),
		// Đơn quà: item="120028|1|20" (Hóa đơn quà tặng | số cần | vàng bù mỗi đơn thiếu)
		5 => array(
			'item' => array(120028, 1, 20),
			'pool' => 'gift',
			'max_count' => 100,
			'frequency' => 999999,
		),
	);

	/**
	 * Bảng thưởng: item_template_id => trọng số, mỗi lượt rút 1 món x1.
	 * box1..3 và gift lấy đúng danh sách dropitems của XML (client hiện danh sách này), trọng số theo
	 * phẩm chất (1:100, 2:80, 3:60, 4:40, 5:20, 6:6, 7:1). sock / sleigh / blessing tự chọn vì XML không có.
	 */
	public static $POOLS = array(
		// Tất Noel: tài nguyên thường
		'sock' => array(70301 => 100, 70305 => 50, 81119 => 100, 81120 => 100, 70510 => 60, 120101 => 60,
			120201 => 60, 120301 => 60, 120401 => 60, 120501 => 60, 120031 => 30, 120032 => 30, 120033 => 30,
			121503 => 20, 60029 => 10),
		// Xe Noel: tốt hơn
		'sleigh' => array(70302 => 60, 70305 => 60, 70523 => 40, 60014 => 20, 120019 => 15, 120013 => 10,
			50014 => 30, 121504 => 30, 121505 => 15, 120031 => 40, 120032 => 40, 120033 => 40, 60029 => 30),
		// Chúc Noel: quà nhỏ
		'blessing' => array(70301 => 40, 81119 => 100, 81120 => 100, 70200 => 100, 70510 => 60, 120101 => 50,
			120201 => 50, 120301 => 50, 120401 => 50, 120501 => 50),
		// Rương gỗ / bạc / vàng (dropitems của type 4)
		'box1' => array(60014 => 6, 42001 => 100, 81119 => 100, 120101 => 100, 120201 => 100, 120301 => 100,
			120401 => 100, 120501 => 100, 70301 => 40),
		'box2' => array(77007 => 40, 77008 => 40, 77009 => 40, 77010 => 40, 77011 => 40, 77012 => 40,
			81119 => 100, 120010 => 6, 50017 => 6, 50015 => 80, 120031 => 40, 120032 => 40, 120033 => 40,
			120101 => 100, 120201 => 100, 120301 => 100, 120401 => 100, 120501 => 100, 121101 => 100,
			121201 => 100, 121301 => 100, 121401 => 100, 70305 => 40, 70523 => 20, 120019 => 6, 70200 => 100,
			120014 => 6, 81120 => 100),
		'box3' => array(110060 => 1, 75009 => 6, 70748 => 6, 77025 => 20, 77026 => 20, 77027 => 20,
			77028 => 20, 77029 => 20, 77030 => 20, 120031 => 40, 120032 => 40, 120033 => 40, 120101 => 100,
			120201 => 100, 120301 => 100, 120401 => 100, 120501 => 100, 121101 => 100, 121201 => 100,
			121301 => 100, 121401 => 100, 70302 => 20, 120019 => 6, 60029 => 40, 70200 => 100, 120014 => 6,
			81120 => 100, 120013 => 6, 81119 => 100, 50016 => 6, 50014 => 40),
		// Đơn quà (dropitems của type 5)
		'gift' => array(110060 => 1, 70748 => 6, 75018 => 6, 77031 => 20, 77032 => 20, 77033 => 20,
			77034 => 20, 77035 => 20, 77036 => 20, 120031 => 40, 120032 => 40, 120033 => 40, 120101 => 100,
			120201 => 100, 120301 => 100, 120401 => 100, 120501 => 100, 121101 => 100, 121201 => 100,
			121301 => 100, 121401 => 100, 120019 => 6, 120039 => 40, 81120 => 100, 120013 => 6, 50016 => 6,
			120015 => 40, 121501 => 100, 121502 => 80, 121503 => 60, 121504 => 40, 121505 => 20, 121506 => 6,
			121507 => 1, 121508 => 1),
	);

	/**
	 * Rơi vật phẩm HĐ khi thắng một trận phó bản (CopyLogic::dropItems). Mỗi dòng:
	 * array(item_template_id, tỉ lệ phần vạn, số lượng tối thiểu, tối đa). XML client gọi là itemdrop.
	 */
	public static $COPY_DROP = array(
		'exactivity_xmas' => array(array(120026, 3000, 1, 1), array(120027, 800, 1, 1)),
		'exactivity_fireworks' => array(array(2500001, 5000, 1, 3)),
		'exactivity_randombox' => array(array(2500002, 3000, 1, 2)),
		'exactivity_gift' => array(array(120028, 3000, 1, 1)),
	);
}
/* vim: set ts=4 sw=4 sts=4 tw=100 noet: */
