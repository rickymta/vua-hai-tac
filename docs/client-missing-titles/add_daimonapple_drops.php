<?php
/**
 * Add the drop tables that the devil-fruit bags (Túi Trái ác quỷ / Kho báu ác ma / Túi trái N sao) point to.
 *
 * Why: ITEMS 60043-60054, 60062, 60077, 60099, 60100, 60105, 60115, 60121-60123, 60132, 60142 use
 * use_drop_template_id 290001-290012/290016/290017/290022, but btstore DROPITEM has none of them, so
 * bag.useItem threw "invalid drop id!" (Drop.class.php) and the bag could not be opened.
 *
 * The item texts say what each bag gives: "Sử dụng nhận 1 trái ác quỷ N sao". 290001-290007 = one random
 * fruit of 1-7 stars, the others reuse the 6- or 7-star pool. The pool for N stars is the regular fruit
 * series 82N01-82N99 (type 6, item_quality N); the 81xxx/83xxx fruits (named, fused, immune, exp fruits)
 * are left out, they come from their own bags. Equal weights. Tables already present are not touched.
 *
 * Usage (in vht-logic, as pirate): php add_daimonapple_drops.php /home/pirate/rpcfw/data/btstore
 * btstore keeps its parsed copy in data/btscache and rebuilds it when DROPITEM is newer, no reload needed.
 */
$dir = rtrim($argv[1], '/');
$items = unserialize(file_get_contents("$dir/ITEMS"));
$drops = unserialize(file_get_contents("$dir/DROPITEM"));
if (!is_array($items) || !is_array($drops)) { fwrite(STDERR, "cannot read btstore\n"); exit(1); }

$pool = array();
foreach ($items as $id => $row)
{
	$q = intval($row['item_quality']);
	if ($row['type'] == 6 && $id > 82000 + $q * 100 && $id < 82000 + $q * 100 + 100)
	{
		$pool[$q][] = $id;
	}
}

// drop id => stars
$tables = array(290001 => 1, 290002 => 2, 290003 => 3, 290004 => 4, 290005 => 5, 290006 => 6, 290007 => 7,
	290008 => 7, 290009 => 7, 290010 => 6, 290011 => 6, 290012 => 7, 290016 => 6, 290017 => 7, 290022 => 7);

$added = array();
foreach ($tables as $dropId => $stars)
{
	if (isset($drops[$dropId])) continue;
	if (empty($pool[$stars])) { fwrite(STDERR, "no $stars-star fruits\n"); exit(1); }
	sort($pool[$stars]);
	$list = array();
	foreach ($pool[$stars] as $id)
	{
		$list[] = array('item_template_id' => $id, 'weight' => 100, 'item_num' => 1);
	}
	$drops[$dropId] = array(
		'drop_id' => $dropId,
		'drop_list_type_num_list' => array(1 => array('drop_list_type_num' => 1, 'weight' => 10000)),
		'drop_list_num' => count($list),
		'drop_list' => $list,
	);
	$added[] = "$dropId ($stars sao, " . count($list) . " trái)";
}
if (empty($added)) { echo "nothing to add\n"; exit(0); }
ksort($drops);
$tmp = "$dir/DROPITEM.tmp";
file_put_contents($tmp, serialize($drops));
rename($tmp, "$dir/DROPITEM");
echo "added: " . implode(', ', $added) . "\n";
