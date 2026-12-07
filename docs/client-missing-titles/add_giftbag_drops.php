<?php
/**
 * Add the drop tables that the remaining gift bags (Túi ..., vật phẩm 600xx) point to.
 *
 * Why: these ITEMS use use_info.use_drop_template_id = a drop id that btstore DROPITEM does not have,
 * so bag.useItem threw "invalid drop id!" (module/item/drop/Drop.class.php) and the bag could not be
 * opened. The list is docs/client-missing-titles/missing_drops.txt; the Vietnamese item text in the
 * client (itemconfig.xml) is the spec of what each bag gives. The devil-fruit bags were done before
 * by add_daimonapple_drops.php. Tables that already exist are never touched, so this can be re-run.
 *
 * How the pools are built (all checked against ITEMS; with a client id list also against the client):
 *  - Báu vật (type 17): id 22 E Q S NN. equipType E 1/3/5 = thủy/phong/quang (bag "A"), 2/4/6 =
 *    hỏa/lôi/ám ("B") - taken from the existing choose bags 79111 (A) / 79112 (B). item_quality 5 = đỏ,
 *    6 = tím, 7 = cam (same as gems/arms). hero_level = cấp. Digit S = series: 0 = báu vật thường
 *    (not a set), 1 = Dial(130)/Akainu(140)/Shirahoshi(150), 2 = Râu Đen/Jinbe/Heavenly,
 *    3 = Shank (Tóc Đỏ)/Tiger/Caesar, 4 = Jozu.
 *  - Bảo thạch N sao = gem (type 2) item_quality N (cf. 60042 "6 sao" -> 40039..).
 *  - Pet phụ N sao = pet egg (type 11) with petEggType 0 (co-pet), item_quality N; the "Pet dự bị"
 *    placeholders (110121+) are left out.
 *  - Trang sức Pet cưỡi = the use_decoration items 77xxx of that set (HorseDecorationSuit.xml).
 *    "2 bộ không trùng lặp" = drop 2 distinct pieces (Drop picks without replacement).
 *  - Trái miễn dịch = the regular fruits whose text says 免疫石化/魅惑/冰冻/眩晕 (5: 82525-28,
 *    6: 82616-19, 7: 82715-18); M.dịch A = stone/charm/chaos, B = freeze/stun/burn/poison/heal-seal/
 *    silence/weakness. Bản vẽ trái = type 12 "Bản vẽ ..." of that quality (test blueprint left out).
 *  - Gold bags: a drop can only give items, so they give the existing gold items (type 9 use_gold):
 *    10/20/50/100/200 vàng = 70705/70701/70702/70703/70704, larger amounts = N x 70014 (2000 vàng,
 *    stack 20). The player then uses those items. No ITEMS change.
 *  - Bags whose text is vague (pháo hoa, Wanted, bánh chưng, hoa hồng, chocolate) get a modest
 *    festival pool of existing consumables (beri, đá nguyên tố/năng lượng, hải hồn, vàng...), kept
 *    close to whatever the text does name.
 *  - Items named in a text that the server ITEMS does not have (Túi bảo vật Lv140..., Túi trang bị
 *    cam/Ám Kim..., Túi bộ nguyên liệu Haki: client-only 50071-50095) are left out.
 *
 * Drop ids 500010/500011/500012/500024/500025/500026 are the client's dropID for 60161/60162/60163/
 * 60175/60176/60177. On the server those items share 260010-260012 with the mooncakes (gold). The tables
 * are added here; pointing the items at them is a separate ITEMS change (split_shared_bag_drops.php).
 *
 * Usage (in vht-logic, as pirate):
 *   php add_giftbag_drops.php /home/pirate/rpcfw/data/btstore [client_item_ids.json]
 * Without a client id list only ITEMS is checked. php-fpm reads btstore at start: reload it after.
 */
$dir = rtrim($argv[1], '/');
$items = unserialize(file_get_contents("$dir/ITEMS"));
$drops = unserialize(file_get_contents("$dir/DROPITEM"));
if (!is_array($items) || !is_array($drops)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }
$client = null;
if (isset($argv[2]))
{
	$client = array_flip(json_decode(file_get_contents($argv[2]), true));
	if (empty($client)) { fwrite(STDERR, "cannot read client ids\n"); exit(1); }
}

$A = array(1, 3, 5); // thủy, phong, quang
$B = array(2, 4, 6); // hỏa, lôi, ám
$ALL = array(1, 2, 3, 4, 5, 6);

/** báu vật: quality, level, series digit, equipTypes */
function jewel($q, $lv, $series, $eqs)
{
	global $items, $client;
	$out = array();
	foreach ($items as $id => $r)
	{
		$s = strval($id);
		if ($r['type'] != 17 || strlen($s) != 7) continue;
		if ($r['item_quality'] != $q || $r['hero_level'] != $lv || $s[4] != strval($series)) continue;
		if (!in_array($r['equipType'], $eqs)) continue;
		if ($client !== null && !isset($client[$id])) continue;
		$out[] = $id;
	}
	sort($out);
	return $out;
}

/** pet phụ (co-pet egg) of a quality */
function copet($q)
{
	global $items;
	$out = array();
	foreach ($items as $id => $r)
	{
		if ($r['type'] == 11 && isset($r['petEggType']) && $r['petEggType'] == 0 && $r['item_quality'] == $q && $id < 110121)
		{
			$out[] = $id;
		}
	}
	sort($out);
	return $out;
}

/** ids of a type/quality inside an id range */
function byRange($type, $from, $to, $q = null, $extra = null)
{
	global $items;
	$out = array();
	foreach ($items as $id => $r)
	{
		if ($id < $from || $id > $to || $r['type'] != $type) continue;
		if ($q !== null && !in_array($r['item_quality'], (array)$q)) continue;
		if ($extra !== null && !$extra($r)) continue;
		$out[] = $id;
	}
	sort($out);
	return $out;
}

/** equal-weight list: id => num */
function eq($ids, $num = 1, $w = 100)
{
	$l = array();
	foreach ($ids as $id) $l[] = array($id, $num, $w);
	return $l;
}


// festival pool for the vague bags: [id, num, weight]
$gift = array(
	array(70302, 1, 1500), // 50 vạn beri
	array(70733, 1, 1500), // 1000 đá nguyên tố
	array(70723, 1, 1500), // 500 đá năng lượng
	array(73009, 1, 1200), // 500 Đá Hải Hồn
	array(70703, 1, 1200), // 100 vàng
	array(76012, 1, 1000), // 1000 Danh vọng
	array(70738, 1, 1000), // 100 tử hồn
	array(120012, 1, 600), // Thủy tinh chuyển phong ấn
	array(81123, 1, 500),  // Trái Kinh nghiệm cực đại
);

// tháng 5-12: đá tẩy luyện báu vật 1-7 sao, thủy tinh chuyển phong ấn, báu vật 5/6 sao cấp 80/90/100
$month = array();
foreach (array(121501 => 2000, 121502 => 1600, 121503 => 1200, 121504 => 900, 121505 => 600, 121506 => 400, 121507 => 200) as $id => $w)
	$month[] = array($id, 1, $w);
$month[] = array(120012, 1, 500);
foreach (array(5, 6) as $q) foreach (array(80, 90, 100) as $lv) foreach (jewel($q, $lv, 0, $ALL) as $id)
	$month[] = array($id, 1, 30);
$month6 = $month;
foreach (array(70122, 70123, 70124, 70125, 70126) as $id) $month6[] = array($id, 1, 100); // danh hiệu khu vui chơi

// gold: [[id, num, weight]...]
$gold10 = array(array(70705, 1, 4000), array(70701, 1, 3000), array(70702, 1, 2000), array(70703, 1, 1000));
$gold20 = array(array(70701, 1, 4000), array(70702, 1, 3000), array(70703, 1, 2000), array(70704, 1, 1000));
$gold50 = array(array(70702, 1, 5000), array(70703, 1, 3500), array(70704, 1, 1500));
$lixi = function ($a, $b, $c) { return array(array(70014, $a / 2000, 5000), array(70014, $b / 2000, 3500), array(70014, $c / 2000, 1500)); };

$firework1 = array(array(70301, 1, 2500), array(70730, 1, 2500), array(70727, 1, 2500), array(70701, 1, 2500));
$firework2 = array(array(70302, 1, 2000), array(70735, 1, 2000), array(70725, 1, 2000), array(70702, 1, 2000), array(73006, 1, 2000));
$firework3 = array(array(70303, 1, 2000), array(70733, 1, 2000), array(70723, 1, 2000), array(70703, 1, 2000), array(73009, 1, 2000));

$banhchungDe = array_merge(eq(range(77007, 77012), 1, 150), eq(range(77001, 77006), 1, 300),
	array(array(71012, 1, 800), array(71006, 1, 800), array(73006, 1, 1500), array(70703, 1, 1500)));

// drop id => [num picked, list [id, num, weight], note]
$tables = array(
	2 => array(1, eq(byRange(1, 11000, 11399, array(1, 2, 3, 4), function ($r) { return $r['arm_type'] == 1; })), 'Túi vũ khí random: 1 vũ khí thường q1-4'),
	3 => array(1, array_merge(eq(range(40011, 40017), 1, 400), eq(range(40018, 40024), 1, 300), eq(range(40025, 40031), 1, 200), eq(range(40032, 40038), 1, 100)), 'Túi b.thạch random: 1 bảo thạch 2-5 sao'),
	260010 => array(1, $gold10, 'Bánh trung thu/Đồng xu (tiểu): 10/20/50/100 vàng'),
	260011 => array(1, $gold20, 'Bánh trung thu/Đồng xu (trung): 20/50/100/200 vàng'),
	260012 => array(1, $gold50, 'Bánh trung thu/Hộp bánh/Đồng xu (đại): 50/100/200 vàng'),
	290026 => array(1, $lixi(170000, 200000, 250000), 'Lì xì vàng trung'),
	790006 => array(1, $lixi(30000, 40000, 50000), 'Lì xì vàng tiểu'),
	790008 => array(1, $lixi(350000, 400000, 500000), 'Lì xì vàng đại'),

	280001 => array(1, $month, 'Túi hoạt động tháng 5'),
	280002 => array(1, $month6, 'Túi hoạt động tháng 6 (+ danh hiệu KVC)'),
	280003 => array(1, $month, 'tháng 7'), 280004 => array(1, $month, 'tháng 8'), 280005 => array(1, $month, 'tháng 9'),
	280006 => array(1, $month, 'tháng 10'), 280007 => array(1, $month, 'tháng 11'), 280008 => array(1, $month, 'tháng 12'),

	290013 => array(1, eq(range(82525, 82528)), 'Trái miễn dịch 5 sao'),
	290014 => array(1, eq(range(82616, 82619)), 'Trái miễn dịch 6 sao'),
	290015 => array(1, eq(range(82715, 82718)), 'Trái miễn dịch 7 sao'),
	290023 => array(1, eq(array(82715, 82716, 82724)), 'M.dịch A: hóa đá, mê hoặc, hỗn loạn'),
	290024 => array(1, eq(array(82717, 82718, 82721, 82723, 82722, 82720, 82725)), 'M.dịch B: đóng băng, choáng, đốt, độc, phong ấn trị liệu, trầm mặc, mất sức'),
	290020 => array(1, eq(array_merge(array_diff(range(120066, 120084), array(120076, 120080)), array(128000))), 'Bản vẽ trái 6 sao'),
	290021 => array(1, eq(array_merge(range(120049, 120065), array(120100))), 'Bản vẽ trái 7 sao'),
	290025 => array(1, eq(array(82702, 82704, 82705, 82713, 82712, 82714)), 'Trái SN 3 tuổi'),

	290101 => array(1, eq(jewel(6, 80, 0, $B)), 'tím 80 B'),
	290102 => array(1, eq(jewel(6, 90, 0, $B)), 'tím 90 B'),
	290103 => array(1, eq(jewel(6, 100, 0, $B)), 'tím 100 B'),
	290104 => array(1, eq(jewel(7, 90, 0, $A)), 'cam 90 A'),
	290105 => array(1, eq(jewel(7, 90, 0, $B)), 'cam 90 B'),
	290109 => array(1, eq(jewel(7, 100, 0, $A)), 'cam 100 A'),
	290110 => array(1, eq(jewel(7, 100, 0, $B)), 'cam 100 B'),
	290111 => array(1, eq(jewel(6, 110, 0, $A)), 'tím 110 A'),
	290112 => array(1, eq(jewel(6, 110, 0, $B)), 'tím 110 B'),
	290113 => array(1, eq(jewel(7, 110, 0, $A)), 'cam 110 A'),
	290114 => array(1, eq(jewel(7, 110, 0, $B)), 'cam 110 B'),
	290115 => array(1, eq(jewel(7, 120, 0, $A)), 'cam 120 A'),
	290116 => array(1, eq(jewel(7, 120, 0, $B)), 'cam 120 B'),
	290117 => array(1, eq(jewel(7, 130, 0, $A)), 'cam 130 A'),
	290118 => array(1, eq(jewel(7, 130, 0, $B)), 'cam 130 B'),
	290119 => array(1, eq(jewel(6, 120, 0, $A)), 'tím 120 A'),
	290120 => array(1, eq(jewel(6, 120, 0, $B)), 'tím 120 B'),
	290121 => array(1, eq(jewel(7, 130, 1, $A)), 'bộ đồ cam 130 (Dial) A'),
	290122 => array(1, eq(jewel(7, 130, 1, $B)), 'bộ đồ cam 130 (Dial) B'),
	290123 => array(1, eq(jewel(5, 80, 0, $A)), 'đỏ 80 A'),
	290124 => array(1, eq(jewel(5, 80, 0, $B)), 'đỏ 80 B'),
	290125 => array(1, eq(jewel(7, 140, 0, $A)), 'cam 140 A'),
	290126 => array(1, eq(jewel(7, 140, 0, $B)), 'cam 140 B'),
	290127 => array(1, eq(jewel(6, 130, 0, $A)), 'tím 130 A'),
	290128 => array(1, eq(jewel(6, 130, 0, $B)), 'tím 130 B'),
	290129 => array(1, eq(jewel(7, 140, 2, $ALL)), 'bộ Râu Đen 140 (6 món)'),
	290130 => array(1, eq(jewel(7, 140, 3, $ALL)), 'bộ Tóc Đỏ 140 (6 món)'),
	290131 => array(1, eq(jewel(7, 140, 1, $A)), 'Akainu 140 A'),
	290132 => array(1, eq(jewel(7, 140, 1, $B)), 'Akainu 140 B'),
	290133 => array(1, eq(jewel(7, 140, 3, $A)), 'Tóc Đỏ 140 A'),
	290134 => array(1, eq(jewel(7, 140, 3, $B)), 'Tóc Đỏ 140 B'),
	290135 => array(1, eq(jewel(7, 140, 2, $A)), 'Râu Đen 140 A'),
	290136 => array(1, eq(jewel(7, 140, 2, $B)), 'Râu Đen 140 B'),
	290142 => array(1, eq(jewel(7, 140, 4, $A)), 'Jozu 140 A'),
	290143 => array(1, eq(jewel(7, 140, 4, $B)), 'Jozu 140 B'),
	290144 => array(1, eq(jewel(7, 140, 0, $A)), '140 A (không bộ)'),
	290145 => array(1, eq(jewel(7, 140, 0, $B)), '140 B (không bộ)'),
	290150 => array(1, eq(jewel(7, 150, 2, $A)), 'Jinbe 150 A'),
	290151 => array(1, eq(jewel(7, 150, 2, $B)), 'Jinbe 150 B'),
	290152 => array(1, eq(jewel(7, 150, 3, $A)), 'Tiger 150 A'),
	290153 => array(1, eq(jewel(7, 150, 3, $B)), 'Tiger 150 B'),
	290154 => array(1, eq(jewel(7, 150, 2, $ALL)), 'Jinbe 150'),
	760026 => array(1, eq(jewel(7, 160, 3, $B)), 'Caesar 160 B'),
	790009 => array(1, eq(jewel(7, 150, 1, $A)), 'Shirahoshi 150 A'),
	790011 => array(1, eq(jewel(7, 150, 1, $B)), 'Shirahoshi 150 B'),
	790012 => array(1, eq(jewel(7, 160, 2, $A)), 'Heavenly 160 A'),
	790014 => array(1, eq(jewel(7, 160, 3, $A)), 'Caesar 160 A'),
	790015 => array(1, eq(jewel(7, 160, 2, $B)), 'Heavenly 160 B'),
	790017 => array(1, eq(jewel(7, 150, 1, $ALL)), 'Shirahoshi 150'),
	790018 => array(1, eq(jewel(7, 140, 2, $ALL)), 'Râu Đen 140'),
	790021 => array(1, eq(jewel(7, 160, 2, $ALL)), 'Heavenly 160'),
	800064 => array(1, eq(jewel(7, 150, 3, $ALL)), 'Tiger 150'),

	290137 => array(1, eq(range(77007, 77012)), 'Trang sức Lưu Ly 4 sao'),
	290138 => array(1, eq(range(77013, 77018)), 'Trang sức Tượng 5 sao'),
	290139 => array(2, eq(range(77043, 77048)), 'Thánh Bôi 6 sao, 2 món khác nhau'),
	290141 => array(1, eq(range(77043, 77048)), 'Thánh Bôi 6 sao'),
	290146 => array(2, eq(range(77061, 77066)), 'Tinh Văn 7 sao, 2 món khác nhau'),
	290149 => array(1, eq(range(77025, 77030)), 'Chuông Thú 5 sao'),

	400020 => array(1, eq(range(40025, 40031)), 'Bảo thạch 4 sao'),
	500010 => array(1, eq(range(40061, 40067)), 'Bảo thạch 7 sao (60161)'),
	500011 => array(1, eq(range(40071, 40077)), 'Bảo thạch 8 sao (60162)'),

	780001 => array(1, eq(copet(6)), 'Pet phụ 6 sao'),
	780002 => array(1, eq(copet(5)), 'Pet phụ 5 sao'),
	780003 => array(1, eq(copet(4)), 'Pet phụ 4 sao'),
	780004 => array(1, eq(copet(3)), 'Pet phụ 3 sao'),

	800001 => array(1, array(array(121101, 10, 100), array(121201, 8, 100), array(121301, 6, 100), array(121401, 4, 100)), 'Khoáng thạch cấp thấp (như 260006)'),
	800002 => array(1, eq(array(120101, 120201, 120301, 120401, 120501)), 'NL cam cấp thấp (như 260004)'),
	800003 => array(1, array(array(129300, 1, 4000), array(129301, 1, 4000), array(129302, 1, 2000)), 'Linh Thạch'),
	800004 => array(1, array(array(121102, 10, 100), array(121202, 8, 100), array(121302, 6, 100), array(121402, 4, 100)), 'Khoáng thạch thường'),
	800005 => array(1, eq(byRange(16, 2100001, 2100186, 6)), 'Thời trang ngẫu nhiên (q6)'),
	800006 => array(1, eq(byRange(18, 2400001, 2400032, 6)), 'Thú cưỡi ngẫu nhiên (q6)'),

	// Event Hoàng Kim: the items of the text that exist on both sides; "Túi 2000 Vàng" = 70014.
	500012 => array(1, array(
		array(60163, 2, 2500), array(60164, 1, 800),
		array(82701, 1, 150), array(82702, 1, 150), array(82705, 1, 150), array(82706, 1, 150), array(82707, 1, 150), array(82709, 1, 150),
		array(76012, 500, 1500), array(81123, 10, 1500), array(70738, 400, 1500), array(70014, 100, 600), array(73003, 8, 1000),
		array(70616, 1, 50)), 'Event Hoàng Kim 1 sao (60163)'),
	790003 => array(1, array(
		array(60164, 2, 2500), array(60165, 1, 800),
		array(82701, 1, 150), array(83085, 1, 80), array(83090, 1, 80), array(82705, 1, 150), array(82702, 1, 150), array(82704, 1, 150),
		array(76012, 500, 1500), array(81123, 14, 1500), array(70014, 150, 600), array(73003, 12, 1000),
		array(70622, 1, 50)), 'Event Hoàng Kim 2 sao'),
	790004 => array(1, array(
		array(60165, 2, 2500),
		array(83095, 1, 80), array(83085, 1, 80), array(83090, 1, 80), array(82701, 1, 150), array(82702, 1, 150), array(82704, 1, 150),
		array(76012, 1000, 1500), array(81123, 20, 1500), array(70014, 200, 600), array(73003, 16, 1000),
		array(70625, 1, 50)), 'Event Hoàng Kim 3 sao'),

	500024 => array(1, eq(jewel(7, 110, 0, $ALL)), 'Báu vật cam 110 (60175)'),
	500025 => array(1, eq(jewel(7, 120, 0, $ALL)), 'Báu vật cam 120 (60176; no Caesar 120 exists)'),
	500026 => array(1, eq(jewel(7, 130, 1, $ALL)), 'Báu vật Dial 130 (60177)'),

	760005 => array(1, array(array(70702, 1, 2500), array(70735, 1, 2500), array(70725, 1, 2500), array(120010, 1, 2500)), 'Quà lễ tết: vàng, đá N.tố, đá N.lượng, Mũi tên TY'),
	760018 => array(1, array_merge(eq(range(77001, 77006), 1, 300), eq(range(77007, 77012), 1, 150),
		array(array(70301, 1, 1500), array(70202, 5, 1500), array(70735, 1, 1500), array(70725, 1, 1500))), 'Bánh chưng: Lam Mộc, Lưu Ly, beri, bánh mì, đá N.tố, đá N.lượng'),
	760023 => array(1, $banhchungDe, 'Bánh chưng năm Dê: Lưu Ly, Lam Mộc, Shura, Bá Vương, hải hồn, vàng'),
	790020 => array(1, $banhchungDe, 'Bánh chưng ngày tết (cùng lời với năm Dê)'),
	770013 => array(1, $firework1, 'Pháo hoa thường'), 770016 => array(1, $firework1, 'Pháo hoa thường'),
	770014 => array(1, $firework2, 'Pháo hoa cao cấp'), 770017 => array(1, $firework2, 'Pháo hoa cao cấp'),
	770015 => array(1, $firework3, 'Pháo hoa hào hoa'), 770018 => array(1, $firework3, 'Pháo hoa hào hoa'),
	290140 => array(1, $gift, 'Túi Wanted'),
	800008 => array(1, $gift, 'Chocolate tình nhân'),
	800009 => array(1, array_merge($gift, array(array(75134, 1, 200))), 'Hoa hồng lãng mạn (+ danh hiệu Thất tịch ngọt ngào)'),
	790023 => array(1, $gift, 'Hoa hồng xanh'),
	800065 => array(1, $gift, 'Hoa hồng đỏ'),
);

$added = array();
$errors = array();
foreach ($tables as $dropId => $t)
{
	list($num, $rows, $note) = $t;
	if (isset($drops[$dropId])) continue;
	if (count($rows) < max($num, 1)) { $errors[] = "$dropId ($note): pool too small (" . count($rows) . ")"; continue; }
	$list = array();
	foreach ($rows as $row)
	{
		list($id, $n, $w) = $row;
		if (!isset($items[$id])) { $errors[] = "$dropId ($note): item $id not in ITEMS"; continue; }
		if ($client !== null && !isset($client[$id])) { $errors[] = "$dropId ($note): item $id not in client"; continue; }
		if ($n != intval($n) || $n < 1) { $errors[] = "$dropId ($note): bad num $n for $id"; continue; }
		$list[] = array('item_template_id' => $id, 'weight' => $w, 'item_num' => intval($n));
	}
	$drops[$dropId] = array(
		'drop_id' => $dropId,
		'drop_list_type_num_list' => array(1 => array('drop_list_type_num' => $num, 'weight' => 10000)),
		'drop_list_num' => count($list),
		'drop_list' => $list,
	);
	$added[] = "$dropId ($note, " . count($list) . " món)";
}
if (!empty($errors)) { fwrite(STDERR, "nothing written:\n  " . implode("\n  ", $errors) . "\n"); exit(1); }
if (empty($added)) { echo "nothing to add\n"; exit(0); }
ksort($drops);
$tmp = "$dir/DROPITEM.tmp";
file_put_contents($tmp, serialize($drops));
rename($tmp, "$dir/DROPITEM");
echo "added " . count($added) . ":\n  " . implode("\n  ", $added) . "\n";
